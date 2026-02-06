-- ============================================================================
-- EasyTravel Database - Queries 
-- File: 3_queries.sql
-- Purpose: Demonstrate SQLL queries, TCL commands, DCL, and RLS
-- ============================================================================

-- ============================================================================
-- SECTION 1: SELECT STATEMENTS
-- Used for the retrieval of data from my table, can be one or multple tables
-- ============================================================================

-- SELECT Statement 1: Get all customers with their user email and role
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    u.email,
    r.role_name,
    c.country
FROM customers c
JOIN users u ON c.user_id = u.user_id
JOIN roles r ON u.role_id = r.role_id
ORDER BY c.customer_id;

-- SELECT Statement 2: Get booking summary with customer,, package , destination andd payment info
SELECT
    b.booking_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    hp.package_name,
    d.destination_name,
    b.travel_start_date,
    b.travel_end_date,
    b.booking_status,
    p.payment_status,
    p.payment_method,
    p.amount_paid
FROM bookings b
JOIN customers c ON b.customer_id = c.customer_id
JOIN holiday_packages hp ON b.package_id = hp.package_id
JOIN destinations d ON hp.destination_id = d.destination_id
LEFT JOIN payments p ON b.booking_id = p.booking_id
WHERE b.booking_status IN ('Confirmed', 'Completed')
ORDER BY b.travel_start_date DESC;

-- ============================================================================
-- SECTION 2: JOIN DEMONSTRATIONS
-- Used to combine tables
-- ============================================================================

-- INNER JOIN: Used to retrieve data that matches on L/R tables and removes the rest
--Get all confirmed bookings with flight and accommodation details
SELECT
    b.booking_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    hp.package_name,
    d.destination_name,
    f.flight_number,
    f.departure_airport,
    f.arrival_airport,
    a.accommodation_name,
    a.accommodation_type,
    pay.amount_paid
FROM bookings b
JOIN customers c ON b.customer_id = c.customer_id
JOIN holiday_packages hp ON b.package_id = hp.package_id
JOIN destinations d ON hp.destination_id = d.destination_id

JOIN booking_services bs_flight
  ON b.booking_id = bs_flight.booking_id
 AND bs_flight.service_type = 'flight'
JOIN flights f
  ON bs_flight.flight_id = f.flight_id

JOIN booking_services bs_acc
  ON b.booking_id = bs_acc.booking_id
 AND bs_acc.service_type = 'accommodation'
JOIN accommodations a
  ON bs_acc.accommodation_id = a.accommodation_id

LEFT JOIN payments pay
  ON pay.booking_id = b.booking_id

WHERE b.booking_status = 'Confirmed'
ORDER BY b.booking_id;

-- LEFT JOIN: Used to compare the left table to matcing right table rows
--Get all customers including those without bookings
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.country AS customer_country,
    COUNT(b.booking_id) AS total_bookings,
    MAX(b.travel_end_date) AS last_trip_date
FROM customers c
LEFT JOIN bookings b ON c.customer_id = b.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.country
ORDER BY total_bookings DESC, c.customer_id;

-- RIGHT JOIN: Used to compare the right table to matching left table row
--Get all destinations including those without bookings
SELECT
    d.destination_id,
    d.destination_name,
    d.country,
    COUNT(b.booking_id) AS booking_count,
    COALESCE(SUM(pay.amount_paid), 0) AS revenue_generated
FROM bookings b
RIGHT JOIN holiday_packages hp ON b.package_id = hp.package_id
RIGHT JOIN destinations d ON hp.destination_id = d.destination_id
LEFT JOIN payments pay
  ON pay.booking_id = b.booking_id
 AND pay.payment_status = 'Completed'
GROUP BY d.destination_id, d.destination_name, d.country
ORDER BY revenue_generated DESC;

-- FULL OUTER JOIN: Used to compare L/R tables even with rows that dont match
--Get all airlines and their flights even if no flights existing
SELECT
    al.airline_name,
    al.airline_code,
    al.country,
    COUNT(f.flight_id) AS total_flights
FROM airlines al
FULL OUTER JOIN flights f ON al.airline_id = f.airline_id
GROUP BY al.airline_id, al.airline_name, al.airline_code, al.country
ORDER BY total_flights DESC NULLS LAST;

-- ============================================================================
-- SECTION 3: CASE STATEMENT
--Used to filer rows based on set conditons
-- ============================================================================

-- CASE: Categorize customers by booking count and payment status
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(DISTINCT b.booking_id) AS total_bookings,
    COALESCE(SUM(CASE WHEN p.payment_status = 'Completed' THEN p.amount_paid ELSE 0 END), 0) AS total_paid,
    CASE
        WHEN COUNT(DISTINCT b.booking_id) = 0 THEN 'No Bookings Yet'
        WHEN COUNT(DISTINCT b.booking_id) >= 3 THEN 'Frequent Booker'
        WHEN COUNT(DISTINCT b.booking_id) = 2 THEN 'Returning Customer'
        ELSE 'New Booker'
    END AS booking_category,
    CASE
        WHEN SUM(CASE WHEN p.payment_status = 'Pending' THEN 1 ELSE 0 END) > 0 THEN 'Has Pending Payments'
        ELSE 'All Payments Settled'
    END AS payment_flag
FROM customers c
LEFT JOIN bookings b ON c.customer_id = b.customer_id
LEFT JOIN payments p ON b.booking_id = p.booking_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_paid DESC;

-- ============================================================================
-- SECTION 4: AGGREGATE FUNCTIONS (MIN, MAX, AVG)
-- ============================================================================

-- MIN/MAX/AVG: Package pricing summary by package type
SELECT
    package_type,
    MIN(base_price) AS cheapest_package_price,
    MAX(base_price) AS most_expensive_package_price,
    ROUND(AVG(base_price), 2) AS average_package_price,
    COUNT(*) AS total_packages
FROM holiday_packages
GROUP BY package_type
ORDER BY average_package_price DESC;

-- MAX/MIN: Highest and lowest completed payment by destination
SELECT
    d.destination_name,
    d.country,
    MAX(p.amount_paid) AS highest_completed_payment,
    MIN(p.amount_paid) AS lowest_completed_payment
FROM destinations d
JOIN holiday_packages hp ON d.destination_id = hp.destination_id
JOIN bookings b ON hp.package_id = b.package_id
JOIN payments p ON b.booking_id = p.booking_id
WHERE p.payment_status = 'Completed'
GROUP BY d.destination_name, d.country
ORDER BY highest_completed_payment DESC;

-- AVG: Average feedback rating per destination (where feedback exists)
SELECT
    d.destination_name,
    COUNT(fb.feedback_id) AS total_reviews,
    ROUND(AVG(fb.rating), 2) AS avg_rating,
    ROUND(
      (SUM(CASE WHEN fb.would_recommend THEN 1 ELSE 0 END)::DECIMAL / COUNT(*)) * 100
    , 2) AS recommendation_percentage
FROM destinations d
JOIN holiday_packages hp ON d.destination_id = hp.destination_id
JOIN bookings b ON hp.package_id = b.package_id
JOIN feedback fb ON b.booking_id = fb.booking_id
GROUP BY d.destination_name
HAVING COUNT(fb.feedback_id) >= 1
ORDER BY avg_rating DESC, recommendation_percentage DESC;

-- ============================================================================
-- SECTION 5: TRANSACTION CONTROL LANGUAGE (TCL) - ACID DEMONSTRATION
-- ============================================================================

-- TCL Example 1: ATOMICITY (all-or-nothing)
-- Insert a booking, then force a payment FK failure so BOTH are rolled back

BEGIN;

-- Step 1: create a booking (valid)
INSERT INTO bookings (customer_id, package_id, travel_start_date, travel_end_date, booking_status)
VALUES (5, 4, '2026-09-15', '2026-09-19', 'Pending');

-- Step 2: force an error (invalid booking_id causes FK fail)
INSERT INTO payments (booking_id, payment_method, amount_paid, payment_status)
VALUES (-999, 'credit_card', 1500.00, 'Completed');

COMMIT; -- will never be reached so I wont commit at the moment
ROLLBACK; --this undoes the booking insert above including payment

-- Verify rollback: (should return empty rows)
SELECT * FROM bookings
WHERE customer_id = 5 AND package_id = 4 AND travel_start_date = '2026-09-15';

SELECT * FROM payments
WHERE booking_id = -999;
--If I run step 1 I can verify the booking went through with the first select statement, then
--move to Step 2 to show the error for payment, then the ROLLBACK and redo the select statements and it will clear

--Confirms my origianl data
SELECT COUNT(*) FROM bookings;
SELECT COUNT(*) FROM payments;

-- ============================================================================

-- TCL Example 2: CONSISTENCY
-- Shows a constraint being enforced like payments that cannot be negative
-- This transaction will fail and be rolled back

BEGIN;

SAVEPOINT before_invalid_payment;

-- Try to insert invalid payment (amount_paid < 0 violates CHECK constraint)
INSERT INTO payments (booking_id, payment_method, amount_paid, payment_status)
VALUES (1, 'credit_card', -10.00, 'Completed');

-- If error occurs, rollback to savepoint and keep DB consistent
ROLLBACK TO SAVEPOINT before_invalid_payment;

COMMIT;

-- ============================================================================

-- TCL Example 3: ISOLATION 
-- Demonstrate updated behavior for bookings done at teh same time

-- SESSION A
BEGIN;
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
SELECT pg_backend_pid() AS session_a_pid;
SELECT booking_id, booking_status FROM bookings WHERE booking_id = 7;
--(leave session open and I dont not close-this showed me pending)

-- SESSION B (Run in a seseparate tab)
BEGIN;
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
SELECT pg_backend_pid() AS session_b_pid;
UPDATE bookings SET booking_status = 'Confirmed' WHERE booking_id = 7;
--COMMIT; SESSION B Tthen come back to session A

--Back to SESSION A: Status now show confirmed
SELECT booking_id, booking_status FROM bookings WHERE booking_id = 7;
-- COMMIT;

-- ============================================================================

-- TCL Example 4: DURABILITY 
--Refund-like scenario using cancelled  and refunded to show if successful changes will be
--saved even if the system crashes

-- 1. Check Before
SELECT booking_id, booking_status FROM bookings WHERE booking_id = 7; --payment is confirmed
SELECT booking_id, payment_status FROM payments WHERE booking_id = 7; --payment is pending

--2.
BEGIN;

--3
SAVEPOINT before_refund;

--4 Refund updates
UPDATE bookings --I cancel the first confimed booking so it should be refunded
SET booking_status = 'Cancelled'
WHERE booking_id = 7;

UPDATE payments
SET payment_status = 'Refunded' --I canceled payment so it should be refunded
WHERE booking_id = 7;

COMMIT; -- I commited the updates

--5 I check the After
SELECT booking_id, booking_status FROM bookings WHERE booking_id = 7;
SELECT booking_id, payment_status FROM payments WHERE booking_id = 7;

-- ============================================================================
-- SECTION 6: DATA CONTROL LANGUAGE (DCL) - ACCESS CONTROL
-- NOTEs: These commands require superuser or proper privileges
-- ============================================================================

--I first verify I am a super user
SELECT current_user, usesuper
FROM pg_user
WHERE usename = current_user;

--Do the roles exist? I verify
SELECT rolname, rolcanlogin
FROM pg_roles
WHERE rolname IN ('admin_user', 'travel_agent_user', 'customer_user');

-- ROLE 1: ADMIN USER
ALTER ROLE admin_user WITH PASSWORD 'admin_secure_pass_2026!'; --I reset any password safly
ALTER ROLE admin_user BYPASSRLS;
ALTER ROLE travel_agent_user BYPASSRLS;

GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE, DELETE
ON ALL TABLES IN SCHEMA public
TO admin_user;

GRANT USAGE, SELECT
ON ALL SEQUENCES IN SCHEMA public
TO admin_user;


-------Verify privileges
SELECT grantee, privilege_type
FROM information_schema.role_table_grants
WHERE table_schema = 'public'
  AND table_name = 'bookings'
  AND grantee = 'admin_user'
ORDER BY privilege_type;
------Verify sequences
SELECT grantee, privilege_type
FROM information_schema.role_usage_grants
WHERE object_type = 'SEQUENCE'
  AND grantee = 'admin_user';

-- ============================================================================

-- ROLE 2: TRAVEL AGENT USER
ALTER ROLE travel_agent_user WITH PASSWORD 'agent_secure_pass_2026!';

GRANT USAGE ON SCHEMA public TO travel_agent_user;

-- Agents can manage bookings and payments
GRANT SELECT, INSERT, UPDATE ON bookings TO travel_agent_user;
GRANT SELECT, INSERT, UPDATE ON payments TO travel_agent_user;
GRANT SELECT, INSERT, UPDATE ON booking_services TO travel_agent_user;

-- Agents can view customers and catalogs with update for customers allowed
GRANT SELECT, UPDATE ON customers TO travel_agent_user;
GRANT SELECT ON users TO travel_agent_user;
GRANT SELECT ON destinations TO travel_agent_user;
GRANT SELECT ON holiday_packages TO travel_agent_user;
GRANT SELECT ON flights TO travel_agent_user;
GRANT SELECT ON accommodations TO travel_agent_user;
GRANT SELECT ON taxi_transfers TO travel_agent_user;
GRANT SELECT ON promotional_campaigns TO travel_agent_user;
GRANT SELECT ON airlines TO travel_agent_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO travel_agent_user;

-- Restrict feedback modification (view only)
GRANT SELECT ON feedback TO travel_agent_user;
REVOKE INSERT, UPDATE, DELETE ON feedback FROM travel_agent_user;

--Verify privileges
SELECT privilege_type
FROM information_schema.role_table_grants
WHERE table_schema = 'public'
  AND table_name = 'bookings'
  AND grantee = 'travel_agent_user'
ORDER BY privilege_type;

SELECT privilege_type
FROM information_schema.role_table_grants
WHERE table_schema = 'public'
  AND table_name = 'feedback'
  AND grantee = 'travel_agent_user'
ORDER BY privilege_type;


-- ============================================================================

-- ROLE 3: CUSTOMER USER 
ALTER ROLE customer_user WITH PASSWORD 'customer_secure_pass_2026!';


GRANT USAGE ON SCHEMA public TO customer_user;

--Only can view and update there own data
GRANT SELECT, UPDATE ON customers TO customer_user;
GRANT SELECT ON users TO customer_user;

--Can read there bookings and paymentss
GRANT SELECT ON bookings TO customer_user;
GRANT SELECT ON booking_services TO customer_user;
GRANT SELECT ON payments TO customer_user;
GRANT SELECT ON feedback TO customer_user;

--Can only read the travel catalog only
GRANT SELECT ON destinations TO customer_user;
GRANT SELECT ON holiday_packages TO customer_user;
GRANT SELECT ON flights TO customer_user;
GRANT SELECT ON accommodations TO customer_user;
GRANT SELECT ON taxi_transfers TO customer_user;
GRANT SELECT ON promotional_campaigns TO customer_user;

--Check there booking permissions
SELECT privilege_type
FROM information_schema.role_table_grants
WHERE table_schema = 'public'
  AND table_name = 'bookings'
  AND grantee = 'customer_user'
ORDER BY privilege_type;

--Check customer profile permiison
SELECT privilege_type
FROM information_schema.role_table_grants
WHERE table_schema = 'public'
  AND table_name = 'customers'
  AND grantee = 'customer_user'
ORDER BY privilege_type;


-- ============================================================================
-- SECTION 7: ROW-LEVEL SECURITY (RLS) IMPLEMENTATION
-- To enforce waht rows a user can see not just tables
-- ============================================================================
-- Enable RLS on sensitive tables
ALTER TABLE customers ENABLE ROW LEVEL SECURITY;
ALTER TABLE bookings ENABLE ROW LEVEL SECURITY;
ALTER TABLE payments ENABLE ROW LEVEL SECURITY;
ALTER TABLE feedback ENABLE ROW LEVEL SECURITY;

-- ============================================================================
-- RLS Policies
-- ============================================================================
-- Customer can only see/update their own customer row
CREATE POLICY customer_own_profile ON customers
FOR ALL TO customer_user
USING (user_id = current_setting('app.user_id')::int)
WITH CHECK (user_id = current_setting('app.user_id')::int);

-- Customer can only see their own bookings
CREATE POLICY customer_own_bookings ON bookings
FOR SELECT TO customer_user
USING (
  customer_id = (
    SELECT c.customer_id
    FROM customers c
    WHERE c.user_id = current_setting('app.user_id')::int
  )
);

-- Customer can only see payments for their bookings
CREATE POLICY customer_own_payments ON payments
FOR SELECT TO customer_user
USING (
  booking_id IN (
    SELECT b.booking_id
    FROM bookings b
    WHERE b.customer_id = (
      SELECT c.customer_id
      FROM customers c
      WHERE c.user_id = current_setting('app.user_id')::int
    )
  )
);

-- Customer can only see feedback for their bookings
CREATE POLICY customer_own_feedback ON feedback
FOR SELECT TO customer_user
USING (
  booking_id IN (
    SELECT b.booking_id
    FROM bookings b
    WHERE b.customer_id = (
      SELECT c.customer_id
      FROM customers c
      WHERE c.user_id = current_setting('app.user_id')::int
    )
  )
);

--To verify I enaled RLS for customer successfully
SELECT relname, relrowsecurity
FROM pg_class
WHERE relname IN ('customers','bookings','payments','feedback');


-- ============================================================================
-- Testing Access Level Roles
-- ============================================================================
--ADMIN--
SET ROLE admin_user;

SELECT COUNT(*) FROM bookings; --rerun to check after update and delete

INSERT INTO bookings (customer_id, package_id, travel_start_date, travel_end_date, booking_status)
VALUES (1, 1, '2026-12-10', '2026-12-14', 'Pending');

UPDATE bookings
SET booking_status = 'Confirmed'
WHERE booking_id = (
  SELECT booking_id
  FROM bookings
  WHERE customer_id = 1
  ORDER BY booking_id DESC
  LIMIT 1
);


DELETE FROM bookings
WHERE booking_id = (
  SELECT booking_id
  FROM bookings
  WHERE customer_id = 1
  ORDER BY booking_id DESC
  LIMIT 1
);

RESET ROLE; --Rerun Select

--TRAVEL AGENT--
SET ROLE travel_agent_user;

SELECT booking_id, booking_status 
FROM bookings
LIMIT 5;

INSERT INTO bookings (customer_id, package_id, travel_start_date, travel_end_date, booking_status)
VALUES (2, 2, '2026-11-05', '2026-11-10', 'Pending');

--I update a booking
UPDATE bookings
SET booking_status = 'Confirmed'
WHERE booking_id = (
  SELECT booking_id
  FROM bookings
  WHERE customer_id = 2
  ORDER BY booking_id DESC
  LIMIT 1
);

--Test to delete and should fail
DELETE FROM bookings
WHERE booking_id = (
  SELECT booking_id
  FROM bookings
  WHERE customer_id = 2
  ORDER BY booking_id DESC
  LIMIT 1
);

---I switch to admin or super and will delete the test
RESET ROLE;

DELETE FROM bookings
WHERE booking_id = (
  SELECT booking_id
  FROM bookings
  WHERE customer_id = 2
  ORDER BY booking_id DESC
  LIMIT 1
);


--CUSTOMER--
--Should only view thier own data
--ROLLBACK;

RESET ROLE;
SET ROLE customer_user;

--I log in as a specific customer
SET app.user_id = '5';

SELECT customer_id, user_id, first_name, last_name, country --should only see self
FROM customers;

--I cannot see others as this customer
SELECT customer_id, user_id, first_name, last_name
FROM customers
WHERE user_id <> current_setting('app.user_id')::int;


-- ============================================================================
-- END OF SCRIPT
-- ============================================================================
