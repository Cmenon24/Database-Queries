-- ============================================================================
-- EasyTravel Database - Table Creation Script
-- File: 1_Creation.sql
-- PUrpose: Identifys my entiteis, relationships and constraints
-- ============================================================================

-- ============================================================================
-- CORE TABLES
-- ============================================================================

-- Roles (2 attributes + PK)
CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(30) UNIQUE NOT NULL
);

-- Users 
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(80) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role_id INTEGER NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_users_role
        FOREIGN KEY (role_id) REFERENCES roles(role_id) ON DELETE RESTRICT
);

-- Customers 
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    phone VARCHAR(25),
    country VARCHAR(80),
    CONSTRAINT fk_customers_user
        FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- Destinations 
CREATE TABLE destinations (
    destination_id SERIAL PRIMARY KEY,
    destination_name VARCHAR(100) NOT NULL,
    country VARCHAR(80) NOT NULL,
    region VARCHAR(80),
    climate VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    CONSTRAINT uq_destination UNIQUE (destination_name, country)
);

-- Holiday Packages 
CREATE TABLE holiday_packages (
    package_id SERIAL PRIMARY KEY,
    package_name VARCHAR(150) NOT NULL,
    destination_id INTEGER NOT NULL,
    package_type VARCHAR(30) NOT NULL,
    duration_days INTEGER NOT NULL CHECK (duration_days > 0),
    base_price DECIMAL(10,2) NOT NULL CHECK (base_price >= 0),
    CONSTRAINT chk_package_type
        CHECK (package_type IN ('beach','city_break','mountains','adventure','cultural','mixed')),
    CONSTRAINT fk_packages_destination
        FOREIGN KEY (destination_id) REFERENCES destinations(destination_id) ON DELETE RESTRICT
);

-- Airlines 
CREATE TABLE airlines (
    airline_id SERIAL PRIMARY KEY,
    airline_name VARCHAR(120) NOT NULL,
    airline_code VARCHAR(10) UNIQUE NOT NULL,
    country VARCHAR(80),
    is_active BOOLEAN DEFAULT TRUE,
    contact_email VARCHAR(255)
);

-- Flights 
CREATE TABLE flights (
    flight_id SERIAL PRIMARY KEY,
    airline_id INTEGER NOT NULL,
    flight_number VARCHAR(20) NOT NULL,
    departure_airport VARCHAR(100) NOT NULL,
    arrival_airport VARCHAR(100) NOT NULL,
    departure_time TIMESTAMP NOT NULL,
    CONSTRAINT uq_flight UNIQUE (airline_id, flight_number, departure_time),
    CONSTRAINT fk_flights_airline
        FOREIGN KEY (airline_id) REFERENCES airlines(airline_id) ON DELETE RESTRICT
);

-- Accommodations
CREATE TABLE accommodations (
    accommodation_id SERIAL PRIMARY KEY,
    destination_id INTEGER NOT NULL,
    accommodation_name VARCHAR(150) NOT NULL,
    accommodation_type VARCHAR(30) NOT NULL,
    price_per_night DECIMAL(10,2) NOT NULL CHECK (price_per_night >= 0),
    rating INTEGER CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT chk_accommodation_type
        CHECK (accommodation_type IN ('hotel','resort','apartment','villa','hostel')),
    CONSTRAINT fk_accommodations_destination
        FOREIGN KEY (destination_id) REFERENCES destinations(destination_id) ON DELETE RESTRICT
);

-- Taxi Transfers 
CREATE TABLE taxi_transfers (
    transfer_id SERIAL PRIMARY KEY,
    destination_id INTEGER NOT NULL,
    transfer_type VARCHAR(10) NOT NULL,
    vehicle_type VARCHAR(50),
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    capacity INTEGER CHECK (capacity > 0),
    CONSTRAINT chk_transfer_type
        CHECK (transfer_type IN ('shared','private')),
    CONSTRAINT fk_transfers_destination
        FOREIGN KEY (destination_id) REFERENCES destinations(destination_id) ON DELETE RESTRICT
);


--Loyalty Members
CREATE TABLE public.loyalty_members (
	loyalty_id serial4 NOT NULL,
	customer_id int4 NOT NULL,
	membership_number varchar(50) NOT NULL,
	points_balance int4 DEFAULT 0 NULL,
	membership_tier varchar(20) DEFAULT 'Bronze'::character varying NULL,
	joined_date date DEFAULT CURRENT_DATE NULL,
	expiry_date date NULL,
	CONSTRAINT loyalty_customer_unique UNIQUE (customer_id),
	CONSTRAINT loyalty_members_customer_id_key UNIQUE (customer_id),
	CONSTRAINT loyalty_members_customer_unique UNIQUE (customer_id),
	CONSTRAINT loyalty_members_membership_number_key UNIQUE (membership_number),
	CONSTRAINT loyalty_members_membership_tier_check CHECK (((membership_tier)::text = ANY ((ARRAY['Bronze'::character varying, 'Silver'::character varying, 'Gold'::character varying, 'Platinum'::character varying])::text[]))),
	CONSTRAINT loyalty_members_pkey PRIMARY KEY (loyalty_id),
	CONSTRAINT loyalty_members_points_balance_check CHECK ((points_balance >= 0))
);


-- public.loyalty_members foreign keys

ALTER TABLE public.loyalty_members ADD CONSTRAINT loyalty_members_customer_fk FOREIGN KEY (customer_id) REFERENCES public.customers(customer_id) ON DELETE CASCADE;

-- Promotional Campaigns
CREATE TABLE public.promotional_campaigns (
	campaign_id serial4 NOT NULL,
	campaign_name varchar(150) NOT NULL,
	discount_percentage numeric(5, 2) NOT NULL,
	start_date date NOT NULL,
	end_date date NOT NULL,
	is_active bool DEFAULT true NULL,
	CONSTRAINT chk_campaign_dates CHECK ((end_date >= start_date)),
	CONSTRAINT promotional_campaigns_discount_percentage_check CHECK (((discount_percentage >= (0)::numeric) AND (discount_percentage <= (100)::numeric))),
	CONSTRAINT promotional_campaigns_pkey PRIMARY KEY (campaign_id)
);
-- Bookings 
CREATE TABLE bookings (
    booking_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    package_id INTEGER NOT NULL,
    travel_start_date DATE NOT NULL,
    travel_end_date DATE NOT NULL,
    booking_status VARCHAR(15) DEFAULT 'Pending',
    CONSTRAINT chk_booking_status
        CHECK (booking_status IN ('Pending','Confirmed','Cancelled','Completed')),
    CONSTRAINT chk_booking_dates CHECK (travel_end_date >= travel_start_date),
    CONSTRAINT fk_bookings_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE RESTRICT,
    CONSTRAINT fk_bookings_package
        FOREIGN KEY (package_id) REFERENCES holiday_packages(package_id) ON DELETE RESTRICT
);

-- Booking Services
-- Links bookings to exactly ONE of: flight/accommodation/transfer depending on service_type
CREATE TABLE booking_services (
    booking_service_id SERIAL PRIMARY KEY,
    booking_id INTEGER NOT NULL,
    service_type VARCHAR(20) NOT NULL,
    flight_id INTEGER,
    accommodation_id INTEGER,
    transfer_id INTEGER,
    CONSTRAINT chk_service_type
        CHECK (service_type IN ('flight','accommodation','transfer','extra')),
    CONSTRAINT fk_bs_booking
        FOREIGN KEY (booking_id) REFERENCES bookings(booking_id) ON DELETE CASCADE,
    CONSTRAINT fk_bs_flight
        FOREIGN KEY (flight_id) REFERENCES flights(flight_id) ON DELETE SET NULL,
    CONSTRAINT fk_bs_accommodation
        FOREIGN KEY (accommodation_id) REFERENCES accommodations(accommodation_id) ON DELETE SET NULL,
    CONSTRAINT fk_bs_transfer
        FOREIGN KEY (transfer_id) REFERENCES taxi_transfers(transfer_id) ON DELETE SET NULL,

    -- Enforce correct FK usage per service_type
    CONSTRAINT chk_service_fk_match CHECK (
        (service_type = 'flight' AND flight_id IS NOT NULL AND accommodation_id IS NULL AND transfer_id IS NULL)
        OR
        (service_type = 'accommodation' AND accommodation_id IS NOT NULL AND flight_id IS NULL AND transfer_id IS NULL)
        OR
        (service_type = 'transfer' AND transfer_id IS NOT NULL AND flight_id IS NULL AND accommodation_id IS NULL)
        OR
        (service_type = 'extra' AND flight_id IS NULL AND accommodation_id IS NULL AND transfer_id IS NULL)
    )
);

-- Payments
CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    booking_id INTEGER NOT NULL,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payment_method VARCHAR(20) NOT NULL,
    amount_paid DECIMAL(10,2) NOT NULL CHECK (amount_paid >= 0),
    payment_status VARCHAR(15) DEFAULT 'Pending',
    CONSTRAINT chk_payment_method
        CHECK (payment_method IN ('credit_card','bank_transfer','paypal','debit_card')),
    CONSTRAINT chk_payment_status
        CHECK (payment_status IN ('Pending','Completed','Failed','Refunded')),
    CONSTRAINT fk_payments_booking
        FOREIGN KEY (booking_id) REFERENCES bookings(booking_id) ON DELETE CASCADE
);

-- Feedback
CREATE TABLE feedback (
    feedback_id SERIAL PRIMARY KEY,
    booking_id INTEGER NOT NULL,
    rating INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comments TEXT,
    would_recommend BOOLEAN,
    submitted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_feedback_booking
        FOREIGN KEY (booking_id) REFERENCES bookings(booking_id) ON DELETE CASCADE
);

-- ============================================================================
-- VIEWS
-- ============================================================================
--1 view: Cusotmer booking and payment summary
CREATE VIEW v_customer_booking_summary AS
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    u.email,
    COUNT(DISTINCT b.booking_id) AS total_bookings,
    COALESCE(SUM(CASE WHEN p.payment_status = 'Completed' THEN p.amount_paid ELSE 0 END), 0) AS total_paid,
    MAX(b.travel_end_date) AS last_trip_end_date
FROM customers c
JOIN users u
  ON u.user_id = c.user_id
LEFT JOIN bookings b
  ON b.customer_id = c.customer_id
LEFT JOIN payments p
  ON p.booking_id = b.booking_id
GROUP BY
    c.customer_id, c.first_name, c.last_name, u.email;

--2 view destination revenue and booking report
CREATE VIEW v_destination_revenue_report AS
SELECT
    d.destination_id,
    d.destination_name,
    d.country,
    COUNT(DISTINCT b.booking_id) AS total_bookings,
    COUNT(DISTINCT CASE WHEN b.booking_status = 'Confirmed' THEN b.booking_id END) AS confirmed_bookings,
    COALESCE(SUM(CASE WHEN p.payment_status = 'Completed' THEN p.amount_paid ELSE 0 END), 0) AS total_revenue
FROM destinations d
LEFT JOIN holiday_packages hp
  ON hp.destination_id = d.destination_id
LEFT JOIN bookings b
  ON b.package_id = hp.package_id
LEFT JOIN payments p
  ON p.booking_id = b.booking_id
GROUP BY
    d.destination_id, d.destination_name, d.country;

-- ============================================================================
-- INDEXES 
-- Used for located roles quickly without having to scan the entire table
-- ============================================================================
CREATE INDEX idx_users_role ON users(role_id);
CREATE INDEX idx_packages_destination ON holiday_packages(destination_id);
CREATE INDEX idx_bookings_customer ON bookings(customer_id);
CREATE INDEX idx_bs_booking ON booking_services(booking_id);
CREATE INDEX idx_payments_booking ON payments(booking_id);
