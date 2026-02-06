-- ============================================================================
-- EasyTravel Database -  Data Insertion Script
-- File: 2_Insertion.sql
-- ============================================================================

-- ============================================================================
-- ROLES (3 rows)
-- ============================================================================
INSERT INTO roles (role_name) VALUES
('Admin'),
('TravelAgent'),
('Customer');

-- ============================================================================
-- USERS
-- role_id: 1=Admin, 2=TravelAgent, 3=Customer
-- ============================================================================
INSERT INTO users (username, email, password_hash, role_id) VALUES
('admin_sarah', 'sarah.admin@easytravel.com', 'hash_admin_1', 1),
('agent_john',  'john.agent@easytravel.com',  'hash_agent_1', 2),
('agent_maria', 'maria.agent@easytravel.com', 'hash_agent_2', 2),
('agent_david', 'david.agent@easytravel.com', 'hash_agent_3', 2),

('cust_01', 'cust01@email.com', 'hash_cust_01', 3),
('cust_02', 'cust02@email.com', 'hash_cust_02', 3),
('cust_03', 'cust03@email.com', 'hash_cust_03', 3),
('cust_04', 'cust04@email.com', 'hash_cust_04', 3),
('cust_05', 'cust05@email.com', 'hash_cust_05', 3),
('cust_06', 'cust06@email.com', 'hash_cust_06', 3),
('cust_07', 'cust07@email.com', 'hash_cust_07', 3),
('cust_08', 'cust08@email.com', 'hash_cust_08', 3),
('cust_09', 'cust09@email.com', 'hash_cust_09', 3),
('cust_10', 'cust10@email.com', 'hash_cust_10', 3),
('cust_11', 'cust11@email.com', 'hash_cust_11', 3),
('cust_12', 'cust12@email.com', 'hash_cust_12', 3),
('cust_13', 'cust13@email.com', 'hash_cust_13', 3),
('cust_14', 'cust14@email.com', 'hash_cust_14', 3),
('cust_15', 'cust15@email.com', 'hash_cust_15', 3),
('cust_16', 'cust16@email.com', 'hash_cust_16', 3),
('cust_17', 'cust17@email.com', 'hash_cust_17', 3),
('cust_18', 'cust18@email.com', 'hash_cust_18', 3),
('cust_19', 'cust19@email.com', 'hash_cust_19', 3),
('cust_20', 'cust20@email.com', 'hash_cust_20', 3),
('cust_21', 'cust21@email.com', 'hash_cust_21', 3),
('cust_22', 'cust22@email.com', 'hash_cust_22', 3),
('cust_23', 'cust23@email.com', 'hash_cust_23', 3),
('cust_24', 'cust24@email.com', 'hash_cust_24', 3),
('cust_25', 'cust25@email.com', 'hash_cust_25', 3),
('cust_26', 'cust26@email.com', 'hash_cust_26', 3);

-- ============================================================================
-- CUSTOMERS
-- ============================================================================
INSERT INTO customers (user_id, first_name, last_name, phone, country) VALUES
(1, 'Sarah', 'Admin', '+44-20-1000', 'United Kingdom'),
(2, 'John', 'Agent', '+44-20-1001', 'United Kingdom'),
(3, 'Maria', 'Agent', '+34-91-2000', 'Spain'),
(4, 'David', 'Agent', '+1-212-3000', 'USA'),

(5, 'Emma', 'Wilson', '+44-20-3001', 'United Kingdom'),
(6, 'James', 'Brown', '+1-212-3002', 'USA'),
(7, 'Olivia', 'Davis', '+61-2-3003', 'Australia'),
(8, 'William', 'Miller', '+49-30-3004', 'Germany'),
(9, 'Sophia', 'Garcia', '+34-91-3005', 'Spain'),
(10, 'Liam', 'Rodriguez', '+1-310-3006', 'USA'),
(11, 'Ava', 'Martinez', '+33-1-3007', 'France'),
(12, 'Noah', 'Hernandez', '+39-06-3008', 'Italy'),
(13, 'Isabella', 'Lopez', '+52-55-3009', 'Mexico'),
(14, 'Ethan', 'Gonzalez', '+1-416-3010', 'Canada'),
(15, 'Mia', 'Taylor', '+65-3000-3011', 'Singapore'),
(16, 'Mason', 'Anderson', '+81-3-3012', 'Japan'),
(17, 'Charlotte', 'Thomas', '+27-21-3013', 'South Africa'),
(18, 'Lucas', 'Jackson', '+61-3-3014', 'Australia'),
(19, 'Amelia', 'Moore', '+44-161-3015', 'United Kingdom'),
(20, 'Oliver', 'Martin', '+1-305-3016', 'USA'),
(21, 'Harper', 'Lee', '+353-1-3017', 'Ireland'),
(22, 'Elijah', 'Perez', '+82-2-3018', 'South Korea'),
(23, 'Evelyn', 'White', '+55-11-3019', 'Brazil'),
(24, 'Logan', 'Harris', '+971-4-3020', 'UAE'),
(25, 'Abigail', 'Clark', '+46-8-3021', 'Sweden'),
(26, 'Aiden', 'Lewis', '+41-44-3022', 'Switzerland'),
(27, 'Emily', 'Robinson', '+31-20-3023', 'Netherlands'),
(28, 'Jackson', 'Walker', '+43-1-3024', 'Austria'),
(29, 'Avery', 'Young', '+45-33-3025', 'Denmark'),
(30, 'Henry', 'King', '+47-22-3026', 'Norway');

-- ============================================================================
-- DESTINATIONS
-- ============================================================================
INSERT INTO destinations (destination_name, country, region, climate, is_active) VALUES
('Maldives', 'Maldives', 'South Asia', 'Tropical', TRUE),
('Santorini', 'Greece', 'Europe', 'Mediterranean', TRUE),
('Bali', 'Indonesia', 'Southeast Asia', 'Tropical', TRUE),
('Paris', 'France', 'Europe', 'Temperate', TRUE),
('Dubai', 'UAE', 'Middle East', 'Desert', TRUE),
('Tokyo', 'Japan', 'East Asia', 'Temperate', TRUE),
('New York', 'USA', 'North America', 'Continental', TRUE),
('Barcelona', 'Spain', 'Europe', 'Mediterranean', TRUE),
('Swiss Alps', 'Switzerland', 'Europe', 'Alpine', TRUE),
('Amalfi Coast', 'Italy', 'Europe', 'Mediterranean', TRUE),
('Phuket', 'Thailand', 'Southeast Asia', 'Tropical', TRUE),
('Reykjavik', 'Iceland', 'Europe', 'Subarctic', TRUE),
('Cape Town', 'South Africa', 'Africa', 'Mediterranean', TRUE),
('Sydney', 'Australia', 'Oceania', 'Temperate', TRUE),
('Prague', 'Czech Republic', 'Europe', 'Continental', TRUE),
('Cancun', 'Mexico', 'North America', 'Tropical', TRUE),
('Amsterdam', 'Netherlands', 'Europe', 'Temperate', TRUE),
('Machu Picchu', 'Peru', 'South America', 'Highland', TRUE),
('Queenstown', 'New Zealand', 'Oceania', 'Temperate', TRUE),
('Rome', 'Italy', 'Europe', 'Mediterranean', TRUE),
('Singapore', 'Singapore', 'Southeast Asia', 'Tropical', TRUE),
('Vienna', 'Austria', 'Europe', 'Continental', TRUE),
('Marrakech', 'Morocco', 'Africa', 'Desert', TRUE),
('Banff', 'Canada', 'North America', 'Alpine', TRUE),
('Seychelles', 'Seychelles', 'Africa', 'Tropical', TRUE),
('Edinburgh', 'United Kingdom', 'Europe', 'Oceanic', TRUE),
('Fiji', 'Fiji', 'Oceania', 'Tropical', TRUE),
('Budapest', 'Hungary', 'Europe', 'Continental', TRUE),
('Rio de Janeiro', 'Brazil', 'South America', 'Tropical', TRUE),
('Kyoto', 'Japan', 'East Asia', 'Temperate', TRUE);

-- ============================================================================
-- HOLIDAY PACKAGE
-- ============================================================================
INSERT INTO holiday_packages (package_name, destination_id, package_type, duration_days, base_price) VALUES
('Maldives Escape', 1, 'beach', 7, 3500.00),
('Santorini Romance', 2, 'beach', 5, 1800.00),
('Bali Culture', 3, 'cultural', 10, 2200.00),
('Paris Weekend', 4, 'city_break', 4, 1500.00),
('Dubai Adventure', 5, 'adventure', 6, 2800.00),
('Tokyo Tradition', 6, 'cultural', 8, 2600.00),
('New York Highlights', 7, 'city_break', 5, 2000.00),
('Barcelona City & Sea', 8, 'city_break', 6, 1700.00),
('Swiss Alps Peaks', 9, 'mountains', 7, 3200.00),
('Amalfi Coast Dreams', 10, 'beach', 7, 2400.00),
('Phuket Paradise', 11, 'beach', 8, 1600.00),
('Iceland Lights', 12, 'adventure', 6, 2800.00),
('Cape Town Explorer', 13, 'adventure', 9, 2900.00),
('Sydney Harbour Stay', 14, 'city_break', 6, 2300.00),
('Prague History', 15, 'cultural', 5, 1400.00),
('Cancun Family Sun', 16, 'beach', 7, 1900.00),
('Amsterdam Canals', 17, 'city_break', 4, 1300.00),
('Machu Picchu Trek', 18, 'adventure', 10, 3400.00),
('Queenstown Thrills', 19, 'adventure', 7, 2700.00),
('Rome Ancient Tour', 20, 'cultural', 6, 1800.00),
('Singapore City Fun', 21, 'city_break', 5, 1700.00),
('Vienna Classics', 22, 'cultural', 5, 1600.00),
('Marrakech Souks', 23, 'cultural', 6, 1500.00),
('Banff Mountain Air', 24, 'mountains', 6, 2400.00),
('Seychelles Luxury', 25, 'beach', 9, 3800.00),
('Edinburgh Heritage', 26, 'cultural', 5, 1500.00),
('Fiji Island Time', 27, 'beach', 8, 2600.00),
('Budapest Baths', 28, 'city_break', 5, 1200.00),
('Rio Carnival', 29, 'cultural', 7, 2500.00),
('Kyoto Zen', 30, 'cultural', 7, 2300.00);

-- ============================================================================
-- AIRLINES 
-- ============================================================================
INSERT INTO airlines (airline_name, airline_code, country, is_active, contact_email) VALUES
('British Airways', 'BA', 'United Kingdom', TRUE, 'contact@ba.com'),
('Emirates', 'EK', 'UAE', TRUE, 'contact@emirates.com'),
('Lufthansa', 'LH', 'Germany', TRUE, 'contact@lufthansa.com'),
('Air France', 'AF', 'France', TRUE, 'contact@airfrance.com'),
('Qantas', 'QF', 'Australia', TRUE, 'contact@qantas.com'),
('United Airlines', 'UA', 'USA', TRUE, 'contact@united.com');

-- ============================================================================
-- FLIGHTS
-- ============================================================================
INSERT INTO flights (airline_id, flight_number, departure_airport, arrival_airport, departure_time) VALUES
(1, 'BA101', 'London (LHR)', 'Male (MLE)', '2026-03-10 08:00:00'),
(2, 'EK202', 'Dubai (DXB)', 'Santorini (JTR)', '2026-03-11 14:00:00'),
(3, 'LH303', 'Frankfurt (FRA)', 'Bali (DPS)', '2026-03-12 10:30:00'),
(4, 'AF404', 'Paris (CDG)', 'London (LHR)', '2026-03-13 07:00:00'),
(2, 'EK505', 'Dubai (DXB)', 'Dubai (DXB)', '2026-03-14 09:00:00'), -- sample
(5, 'QF606', 'Sydney (SYD)', 'Tokyo (NRT)', '2026-03-15 11:00:00'),
(6, 'UA707', 'New York (JFK)', 'Boston (BOS)', '2026-03-16 06:00:00'),
(4, 'AF808', 'Paris (CDG)', 'Barcelona (BCN)', '2026-03-17 08:30:00'),
(3, 'LH909', 'Munich (MUC)', 'Zurich (ZRH)', '2026-03-18 07:00:00'),
(4, 'AF1010', 'Paris (CDG)', 'Naples (NAP)', '2026-03-19 10:00:00'),
(2, 'EK1111', 'Dubai (DXB)', 'Phuket (HKT)', '2026-03-20 03:00:00'),
(1, 'BA1212', 'London (LHR)', 'Reykjavik (KEF)', '2026-03-21 09:00:00'),
(2, 'EK1313', 'Dubai (DXB)', 'Cape Town (CPT)', '2026-03-22 02:30:00'),
(5, 'QF1414', 'Sydney (SYD)', 'Melbourne (MEL)', '2026-03-23 06:00:00'),
(4, 'AF1515', 'Paris (CDG)', 'Prague (PRG)', '2026-03-24 08:00:00'),
(6, 'UA1616', 'Miami (MIA)', 'Cancun (CUN)', '2026-03-25 10:30:00'),
(1, 'BA1717', 'London (LHR)', 'Amsterdam (AMS)', '2026-03-26 07:00:00'),
(6, 'UA1818', 'New York (JFK)', 'Lima (LIM)', '2026-03-27 20:00:00'),
(5, 'QF1919', 'Sydney (SYD)', 'Queenstown (ZQN)', '2026-03-28 09:00:00'),
(4, 'AF2020', 'Paris (CDG)', 'Rome (FCO)', '2026-03-29 09:30:00'),
(6, 'UA2121', 'San Francisco (SFO)', 'Singapore (SIN)', '2026-03-30 08:00:00'),
(3, 'LH2222', 'Frankfurt (FRA)', 'Vienna (VIE)', '2026-03-31 07:30:00'),
(4, 'AF2323', 'Paris (CDG)', 'Marrakech (RAK)', '2026-04-01 10:00:00'),
(6, 'UA2424', 'Toronto (YYZ)', 'Calgary (YYC)', '2026-04-02 08:00:00'),
(2, 'EK2525', 'Dubai (DXB)', 'Mahe (SEZ)', '2026-04-03 03:00:00'),
(1, 'BA2626', 'London (LHR)', 'Edinburgh (EDI)', '2026-04-04 07:00:00'),
(5, 'QF2727', 'Sydney (SYD)', 'Nadi (NAN)', '2026-04-05 10:00:00'),
(3, 'LH2828', 'Frankfurt (FRA)', 'Budapest (BUD)', '2026-04-06 08:30:00'),
(6, 'UA2929', 'New York (JFK)', 'Rio (GIG)', '2026-04-07 22:00:00'),
(3, 'LH3030', 'Osaka (KIX)', 'Kyoto (UKY)', '2026-04-08 09:00:00');

-- ============================================================================
-- ACCOMMODATIONS
-- ============================================================================
INSERT INTO accommodations (destination_id, accommodation_name, accommodation_type, price_per_night, rating) VALUES
(1, 'Maldives Lagoon Resort', 'resort', 650.00, 5),
(2, 'Santorini Sunset Hotel', 'hotel', 420.00, 5),
(3, 'Bali Ubud Villa', 'villa', 280.00, 5),
(4, 'Paris Central Hotel', 'hotel', 380.00, 5),
(5, 'Dubai Marina Hotel', 'hotel', 500.00, 5),
(6, 'Tokyo City Hotel', 'hotel', 320.00, 5),
(7, 'NY Midtown Hotel', 'hotel', 380.00, 4),
(8, 'Barcelona Beach Hotel', 'hotel', 260.00, 4),
(9, 'Alps Chalet Stay', 'villa', 580.00, 5),
(10, 'Amalfi Palace', 'hotel', 480.00, 5),
(11, 'Phuket Beach Resort', 'resort', 180.00, 4),
(12, 'Reykjavik Aurora Hotel', 'hotel', 280.00, 4),
(13, 'Cape Town Waterfront', 'hotel', 320.00, 5),
(14, 'Sydney Harbour Hotel', 'hotel', 350.00, 5),
(15, 'Prague Castle Hotel', 'hotel', 220.00, 4),
(16, 'Cancun All-Inclusive', 'resort', 240.00, 4),
(17, 'Amsterdam Canal Apartment', 'apartment', 280.00, 4),
(18, 'Machu Picchu Lodge', 'hotel', 180.00, 3),
(19, 'Queenstown Adventure Resort', 'resort', 290.00, 4),
(20, 'Rome Imperial Hotel', 'hotel', 340.00, 5),
(21, 'Singapore Marina Hotel', 'hotel', 380.00, 5),
(22, 'Vienna Palace Hotel', 'hotel', 290.00, 5),
(23, 'Marrakech Riad', 'villa', 190.00, 4),
(24, 'Banff Mountain Lodge', 'hotel', 280.00, 4),
(25, 'Seychelles Island Resort', 'resort', 720.00, 5),
(26, 'Edinburgh Old Town Hotel', 'hotel', 240.00, 4),
(27, 'Fiji Paradise Resort', 'resort', 380.00, 5),
(28, 'Budapest Danube Hotel', 'hotel', 180.00, 4),
(29, 'Rio Copacabana Hotel', 'hotel', 220.00, 4),
(30, 'Kyoto Traditional Inn', 'villa', 420.00, 5);

-- ============================================================================
-- TAXI TRANSFERS
-- ============================================================================
INSERT INTO taxi_transfers (destination_id, transfer_type, vehicle_type, price, capacity) VALUES
(1, 'private', 'Sedan', 80.00, 4),
(2, 'shared', 'Minibus', 25.00, 10),
(3, 'private', 'SUV', 45.00, 6),
(4, 'shared', 'Shuttle', 20.00, 12),
(5, 'private', 'Luxury SUV', 120.00, 6),
(6, 'private', 'Executive Car', 90.00, 4),
(7, 'private', 'City Taxi', 65.00, 4),
(8, 'shared', 'Van', 18.00, 8),
(10, 'private', 'Van', 110.00, 8),
(11, 'shared', 'Bus', 20.00, 20),
(13, 'private', 'Sedan', 70.00, 4),
(16, 'shared', 'Van', 18.00, 10),
(18, 'private', '4x4', 95.00, 6),
(21, 'private', 'Sedan', 75.00, 4),
(29, 'shared', 'Shuttle', 15.00, 12);

-- ============================================================================
-- PROMOTIONAL CAMPAIGNS
-- ============================================================================
INSERT INTO promotional_campaigns (campaign_name, discount_percentage, start_date, end_date, is_active) VALUES
('Summer Beach Deal', 20.00, '2026-06-01', '2026-08-31', TRUE),
('City Break Sale', 15.00, '2026-03-01', '2026-03-31', TRUE),
('Adventure Promo', 18.00, '2026-04-01', '2026-10-31', TRUE),
('Early Bird', 25.00, '2026-02-01', '2026-04-30', TRUE),
('Winter Mountains', 22.00, '2026-12-01', '2027-02-28', TRUE);

-- ============================================================================
-- BOOKINGS
-- ============================================================================
INSERT INTO bookings (customer_id, package_id, travel_start_date, travel_end_date, booking_status) VALUES
(5, 1,  '2026-03-15', '2026-03-22', 'Confirmed'),
(6, 7,  '2026-04-10', '2026-04-15', 'Completed'),
(7, 11, '2026-05-20', '2026-05-28', 'Confirmed'),
(8, 15, '2026-02-14', '2026-02-19', 'Completed'),
(9, 4,  '2026-06-01', '2026-06-05', 'Confirmed'),
(10, 19,'2026-07-15', '2026-07-22', 'Confirmed'),
(11, 8, '2026-04-05', '2026-04-11', 'Pending'),
(12, 22,'2026-05-10', '2026-05-15', 'Confirmed'),
(13, 16,'2026-08-01', '2026-08-08', 'Confirmed'),
(14, 18,'2026-06-20', '2026-06-30', 'Confirmed'),
(15, 6, '2026-04-15', '2026-04-23', 'Completed'),
(16, 12,'2026-02-10', '2026-02-16', 'Completed'),
(17, 29,'2026-07-20', '2026-07-27', 'Confirmed'),
(18, 24,'2026-06-25', '2026-07-01', 'Confirmed'),
(19, 2, '2026-05-05', '2026-05-10', 'Pending'),
(20, 20,'2026-04-20', '2026-04-26', 'Completed'),
(21, 10,'2026-08-10', '2026-08-17', 'Confirmed'),
(22, 14,'2026-05-15', '2026-05-21', 'Confirmed'),
(23, 3, '2026-06-10', '2026-06-20', 'Pending'),
(24, 27,'2026-09-01', '2026-09-09', 'Confirmed');

-- ============================================================================
-- BOOKING SERVICES
-- ============================================================================
INSERT INTO booking_services (booking_id, service_type, flight_id, accommodation_id, transfer_id) VALUES
-- Booking 1: Maldives (flight 1, accommodation 1, transfer 1)
(1, 'flight', 1, NULL, NULL),
(1, 'accommodation', NULL, 1, NULL),
(1, 'transfer', NULL, NULL, 1),

-- Booking 2: New York (flight 7, accommodation 7, transfer 7)
(2, 'flight', 7, NULL, NULL),
(2, 'accommodation', NULL, 7, NULL),
(2, 'transfer', NULL, NULL, 7),

-- Booking 3: Phuket (flight 11, accommodation 11, transfer 11)
(3, 'flight', 11, NULL, NULL),
(3, 'accommodation', NULL, 11, NULL),
(3, 'transfer', NULL, NULL, 11),

-- Booking 4: Prague (flight 15, accommodation 15, transfer 4 shared shuttle as example)
(4, 'flight', 15, NULL, NULL),
(4, 'accommodation', NULL, 15, NULL),
(4, 'transfer', NULL, NULL, 4),

-- Booking 5: Paris (flight 4, accommodation 4)
(5, 'flight', 4, NULL, NULL),
(5, 'accommodation', NULL, 4, NULL),

-- Booking 6: Queenstown (flight 19, accommodation 19)
(6, 'flight', 19, NULL, NULL),
(6, 'accommodation', NULL, 19, NULL),

-- Extras (allowed, no FKs)
(6, 'extra', NULL, NULL, NULL);

-- ============================================================================
-- PAYMENTS 
-- ============================================================================
INSERT INTO payments (booking_id, payment_method, amount_paid, payment_status) VALUES
(1, 'credit_card', 3500.00, 'Completed'),
(2, 'credit_card', 2000.00, 'Completed'),
(3, 'bank_transfer', 1600.00, 'Completed'),
(4, 'paypal', 1400.00, 'Completed'),
(5, 'credit_card', 1500.00, 'Completed'),
(6, 'debit_card', 2700.00, 'Pending'),
(7, 'paypal', 1700.00, 'Pending'),
(8, 'credit_card', 1600.00, 'Completed'),
(9, 'bank_transfer', 1900.00, 'Completed'),
(10,'credit_card', 3400.00, 'Completed'),
(11,'credit_card', 2600.00, 'Completed'),
(12,'paypal', 2800.00, 'Completed'),
(13,'credit_card', 2500.00, 'Completed'),
(14,'debit_card', 2400.00, 'Completed'),
(15,'paypal', 1800.00, 'Pending'),
(16,'credit_card', 2800.00, 'Completed'),
(17,'bank_transfer', 2500.00, 'Completed'),
(18,'credit_card', 2300.00, 'Completed'),
(19,'paypal', 2200.00, 'Pending'),
(20,'credit_card', 2600.00, 'Completed');

-- ============================================================================
-- FEEDBACK 
-- ============================================================================
INSERT INTO feedback (booking_id, rating, comments, would_recommend) VALUES
(2, 5, 'New York was amazing. Great hotel location.', TRUE),
(4, 5, 'Prague is beautiful and very affordable.', TRUE),
(11, 5, 'Tokyo was incredible and the hotel was excellent.', TRUE),
(12, 5, 'Loved Iceland, saw the lights!', TRUE),
(16, 5, 'Rome exceeded expectations.', TRUE),
(15, 4, 'Good trip overall.', TRUE),
(18, 4, 'Sydney was great for a short break.', TRUE),
(20, 5, 'Fiji was paradise!', TRUE);

-- ============================================================================
-- END SCRIPT
-- ============================================================================
