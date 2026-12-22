
-- Event Management System:
-- JUST TO MAKE SURE THAT THERE ARE NO DATABASE OF THE SAME NAME AND IF THERE IS THEN THIS WILL REMOVE IT

DROP DATABASE IF EXISTS event_management;

-- CREATING DATABASE event_management
create database event_management;

use event_management;

 -- Creating table venue first as we are making tables with no foreign key first

CREATE TABLE Venues (
    venue_id     INT PRIMARY KEY ,
    venue_name   VARCHAR(100) NOT NULL,
    location     VARCHAR(100) NOT NULL,
    capacity     INT NOT NULL CHECK (capacity > 0)
);
 
CREATE TABLE Organizers (
    organizer_id    INT PRIMARY KEY,
    organizer_name  VARCHAR(100) NOT NULL,
    contact_email   VARCHAR(100),
    phone_number    VARCHAR(20)
);
 
CREATE TABLE Attendees (
    attendee_id   INT PRIMARY KEY,
    name          VARCHAR(100) NOT NULL,
    email         VARCHAR(100),
    phone_number  VARCHAR(20)
);
 
CREATE TABLE Events (
    event_id         INT PRIMARY KEY,
    event_name       VARCHAR(100) NOT NULL,
    event_date       DATE NOT NULL,
    venue_id         INT NOT NULL,
    organizer_id     INT NOT NULL,
    ticket_price     DECIMAL(10,2) NOT NULL CHECK (ticket_price >= 0),
    total_seats      INT NOT NULL CHECK (total_seats > 0),
    available_seats  INT NOT NULL,
    CHECK (available_seats BETWEEN 0 AND total_seats),
    FOREIGN KEY (venue_id) REFERENCES Venues(venue_id),
    FOREIGN KEY (organizer_id) REFERENCES Organizers(organizer_id)
);
 
CREATE TABLE Tickets (
    ticket_id     INT PRIMARY KEY,
    event_id      INT NOT NULL,
    attendee_id   INT NOT NULL,
    booking_date  DATE NOT NULL,
    status        VARCHAR(10) NOT NULL DEFAULT 'Pending'
                  CHECK (status IN ('Confirmed', 'Cancelled', 'Pending')),
    UNIQUE (event_id, attendee_id),  -- one booking per attendee per event
    FOREIGN KEY (event_id) REFERENCES Events(event_id),
    FOREIGN KEY (attendee_id) REFERENCES Attendees(attendee_id)
);
 
CREATE TABLE Payments (
    payment_id      INT PRIMARY KEY,
    ticket_id       INT NOT NULL,
    amount_paid     DECIMAL(10,2) NOT NULL CHECK (amount_paid >= 0),
    payment_status  VARCHAR(10) NOT NULL DEFAULT 'Pending'
                    CHECK (payment_status IN ('Success', 'Failed', 'Pending')),
    payment_date    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ticket_id) REFERENCES Tickets(ticket_id)
);
-- ========== SAMPLE DATA ==========
INSERT INTO Venues (venue_id, venue_name, location, capacity) VALUES
(1, 'Grand Palace', 'Mumbai', 1000),
(2, 'Royal Convention Hall', 'Ahmedabad', 800),
(3, 'City Auditorium', 'Surat', 500),
(4, 'Green Garden Resort', 'Vadodara', 600),
(5, 'Sunshine Banquet', 'Rajkot', 400),
(6, 'Galaxy Event Center', 'Jamnagar', 700),
(7, 'Ocean View Hall', 'Goa', 900),
(8, 'Dreamland Arena', 'Pune', 1200),
(9, 'Lotus Convention Center', 'Delhi', 1500),
(10, 'Silver Star Hall', 'Jaipur', 650);

INSERT INTO Organizers (organizer_id, organizer_name, contact_email, phone_number) VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', '9876543210'),
(2, 'Priya Patel', 'priya@gmail.com', '9876543211'),
(3, 'Amit Verma', 'amit@gmail.com', '9876543212'),
(4, 'Neha Shah', 'neha@gmail.com', '9876543213'),
(5, 'Karan Mehta', 'karan@gmail.com', '9876543214'),
(6, 'Sneha Joshi', 'sneha@gmail.com', '9876543215'),
(7, 'Rohit Desai', 'rohit@gmail.com', '9876543216'),
(8, 'Pooja Singh', 'pooja@gmail.com', '9876543217'),
(9, 'Vikas Gupta', 'vikas@gmail.com', '9876543218'),
(10, 'Anjali Rao', 'anjali@gmail.com', '9876543219');

INSERT INTO Attendees (attendee_id, name, email, phone_number) VALUES
(1, 'Arjun Kumar', 'arjun@gmail.com', '9123456780'),
(2, 'Meera Patel', 'meera@gmail.com', '9123456781'),
(3, 'Ravi Shah', 'ravi@gmail.com', '9123456782'),
(4, 'Kavya Joshi', 'kavya@gmail.com', '9123456783'),
(5, 'Dev Mehta', 'dev@gmail.com', '9123456784'),
(6, 'Riya Desai', 'riya@gmail.com', '9123456785'),
(7, 'Aakash Verma', 'aakash@gmail.com', '9123456786'),
(8, 'Simran Singh', 'simran@gmail.com', '9123456787'),
(9, 'Nikhil Gupta', 'nikhil@gmail.com', '9123456788'),
(10, 'Isha Rao', 'isha@gmail.com', '9123456789');

INSERT INTO Events (event_id, event_name, event_date, venue_id, organizer_id,
                    ticket_price, total_seats, available_seats) VALUES
(1, 'Music Concert', '2026-12-25', 1, 1, 1500.00, 1000, 900),
(2, 'Tech Conference', '2027-02-10', 2, 2, 2000.00, 800, 700),
(3, 'Food Festival', '2027-03-05', 3, 3, 500.00, 500, 450),
(4, 'Wedding Expo', '2027-04-12', 4, 4, 800.00, 600, 550),
(5, 'Dance Competition', '2027-05-20', 5, 5, 300.00, 400, 350),
(6, 'Business Seminar', '2027-06-15', 6, 6, 1000.00, 700, 650),
(7, 'Beach Festival', '2027-07-25', 7, 7, 1200.00, 900, 800),
(8, 'Sports Championship', '2027-08-18', 8, 8, 750.00, 1200, 1100),
(9, 'Cultural Festival', '2027-09-10', 9, 9, 600.00, 1500, 1400),
(10, 'Fashion Show', '2027-10-05', 10, 10, 1800.00, 650, 600);

INSERT INTO Tickets (ticket_id, event_id, attendee_id, booking_date, status) VALUES
(1, 1, 1, '2026-12-01', 'Confirmed'),
(2, 2, 2, '2026-12-02', 'Confirmed'),
(3, 3, 3, '2026-12-03', 'Pending'),
(4, 4, 4, '2026-12-04', 'Confirmed'),
(5, 5, 5, '2026-12-05', 'Cancelled'),
(6, 6, 6, '2026-12-06', 'Confirmed'),
(7, 7, 7, '2026-12-07', 'Pending'),
(8, 8, 8, '2026-12-08', 'Confirmed'),
(9, 9, 9, '2026-12-15', 'Confirmed'),
(10, 10, 10, '2026-12-10', 'Pending');

INSERT INTO Payments (payment_id, ticket_id, amount_paid, payment_status, payment_date) VALUES
(1, 1, 1500.00, 'Success', '2026-12-01 10:30:00'),
(2, 2, 2000.00, 'Success', '2026-12-02 11:00:00'),
(3, 3, 0.00, 'Pending', '2026-12-03 12:15:00'),
(4, 4, 800.00, 'Success', '2026-12-04 13:00:00'),
(5, 5, 0.00, 'Failed', '2026-12-05 14:20:00'),
(6, 6, 1000.00, 'Success', '2026-12-06 15:30:00'),
(7, 7, 0.00, 'Pending', '2026-12-07 16:00:00'),
(8, 8, 750.00, 'Success', '2026-12-08 17:10:00'),
(9, 9, 600.00, 'Success', '2026-12-09 18:00:00'),
(10, 10, 0.00, 'Pending', '2026-12-10 19:30:00');

-- ========== 1. CREATE (parent tables first) ==========
INSERT INTO Venues VALUES (11, 'Lake View Hall', 'Udaipur', 750);
INSERT INTO Organizers VALUES (11, 'Manish Jain', 'manish@gmail.com', '9876543220');
INSERT INTO Attendees VALUES (11, 'Tara Nair', 'tara@gmail.com', '9123456790');
INSERT INTO Events VALUES (11, 'Art Exhibition', '2027-11-20', 11, 11, 400.00, 750, 750);
INSERT INTO Tickets VALUES (11, 11, 11, CURDATE(), 'Pending');
INSERT INTO Payments VALUES (11, 11, 0.00, 'Pending', NOW());


-- ========== 2. READ ==========
SELECT * FROM Venues;
SELECT * FROM Organizers;
SELECT * FROM Attendees;
SELECT * FROM Events;
SELECT * FROM Tickets;
SELECT * FROM Payments;

-- Search
SELECT * FROM Events WHERE event_name LIKE '%Festival%';
SELECT * FROM Venues WHERE location = 'Jamnagar';
SELECT * FROM Organizers WHERE organizer_name LIKE 'R%';
SELECT * FROM Attendees WHERE email = 'meera@gmail.com';
SELECT * FROM Tickets WHERE status = 'Pending';


-- All tables joined
SELECT t.ticket_id, a.name, e.event_name, v.venue_name, o.organizer_name,
       t.status, p.amount_paid
FROM Tickets t
JOIN Attendees a  ON t.attendee_id = a.attendee_id
JOIN Events e     ON t.event_id = e.event_id
JOIN Venues v     ON e.venue_id = v.venue_id
JOIN Organizers o ON e.organizer_id = o.organizer_id
JOIN Payments p   ON p.ticket_id = t.ticket_id
ORDER BY t.ticket_id;

-- ========== 3. UPDATE ==========
UPDATE Venues SET capacity = 800 WHERE venue_id = 11;
UPDATE Organizers SET phone_number = '9876500000' WHERE organizer_id = 11;
UPDATE Attendees SET email = 'tara.nair@gmail.com' WHERE attendee_id = 11;
UPDATE Events SET ticket_price = 450.00, available_seats = 749 WHERE event_id = 11;
UPDATE Tickets SET status = 'Confirmed' WHERE ticket_id = 11;
UPDATE Payments SET amount_paid = 450.00, payment_status = 'Success' WHERE payment_id = 11;

-- ========== 4. DELETE (child tables first) ==========

DELETE FROM Payments   WHERE payment_id = 11;
DELETE FROM Tickets    WHERE ticket_id = 11;
DELETE FROM Events     WHERE event_id = 11;
DELETE FROM Attendees  WHERE attendee_id = 11;
DELETE FROM Organizers WHERE organizer_id = 11;
DELETE FROM Venues     WHERE venue_id = 11;

-- Using Sql Clauses(WHERE,HAVING,LIMIT)
-- Upcoming event in the city AHEMDABAD
SELECT e.event_name
FROM Events e
JOIN Venues v ON e.venue_id = v.venue_id
WHERE v.location = 'Ahmedabad'
  AND e.event_date >= CURDATE();

-- Top 5 revenue-generating events
SELECT e.event_name, SUM(p.amount_paid) AS total_revenue
FROM Events e
JOIN Tickets t  ON e.event_id = t.event_id
JOIN Payments p ON t.ticket_id = p.ticket_id
WHERE p.payment_status = 'Success'
GROUP BY e.event_id, e.event_name
HAVING SUM(p.amount_paid) > 0
ORDER BY total_revenue DESC
LIMIT 5;

--  Attendees who booked in the last 7 days
SELECT a.name, t.booking_date
FROM Attendees a JOIN Tickets t ON a.attendee_id = t.attendee_id
WHERE t.booking_date BETWEEN DATE_SUB(CURDATE(), INTERVAL 7 DAY) AND CURDATE();

-- APPLYING (AND,OR,NOT)
SELECT event_date, event_name FROM Events
WHERE MONTH(event_date)=12 AND available_seats > total_seats*0.5;

--  Attendees with a ticket OR a pending payment
SELECT DISTINCT a.name
FROM Attendees a
LEFT JOIN Tickets t  ON a.attendee_id = t.attendee_id
LEFT JOIN Payments p ON t.ticket_id = p.ticket_id
WHERE t.ticket_id IS NOT NULL OR p.payment_status = 'Pending';

--  Events NOT fully booked
SELECT event_name, available_seats FROM Events
WHERE NOT available_seats = 0;


-- SORTING AND GROUPING 
SELECT event_date,event_name 
FROM Events
ORDER BY EVENT_DATE;


-- 4b. Attendees per event (cancelled tickets excluded)
SELECT e.event_name, COUNT(t.attendee_id) AS attendees
FROM Events e
LEFT JOIN Tickets t ON e.event_id = t.event_id AND t.status <> 'Cancelled'
GROUP BY e.event_id, e.event_name;

-- 4c. Revenue per event
SELECT e.event_name, COALESCE(SUM(p.amount_paid), 0) AS total_revenue
FROM Events e
LEFT JOIN Tickets t  ON e.event_id = t.event_id
LEFT JOIN Payments p ON t.ticket_id = p.ticket_id AND p.payment_status = 'Success'
GROUP BY e.event_id, e.event_name;

-- ========== 5. AGGREGATE FUNCTIONS ==========
-- 5a. Total revenue
SELECT SUM(amount_paid) AS total_revenue FROM Payments
WHERE payment_status = 'Success';

-- 5b. Event(s) with the most attendees (shows ties)
SELECT e.event_name, COUNT(*) AS attendees
FROM Events e JOIN Tickets t ON e.event_id = t.event_id
WHERE t.status <> 'Cancelled'
GROUP BY e.event_id, e.event_name
HAVING COUNT(*) = (
    SELECT MAX(c) FROM (
        SELECT COUNT(*) AS c FROM Tickets
        WHERE status <> 'Cancelled' GROUP BY event_id
    ) AS x
);

-- 5c. Average, highest and lowest ticket price
SELECT AVG(ticket_price) AS avg_price, MAX(ticket_price) AS max_price,
       MIN(ticket_price) AS min_price
FROM Events;

-- ========== 6. KEYS AND RELATIONSHIPS ==========
-- 6a. One booking per attendee per event
-- Already done by UNIQUE (event_id, attendee_id) in CREATE TABLE Tickets

-- 6b. Payments.ticket_id is already a FOREIGN KEY to Tickets (see CREATE TABLE)

-- ========== 7. JOINS ==========
-- 7a. INNER JOIN: events with venue details
SELECT e.event_name, e.event_date, v.venue_name, v.location, v.capacity
FROM Events e INNER JOIN Venues v ON e.venue_id = v.venue_id;

-- 7b. LEFT JOIN: booked but payment not completed
SELECT a.name, t.ticket_id, p.payment_status
FROM Tickets t
JOIN Attendees a ON a.attendee_id = t.attendee_id
LEFT JOIN Payments p ON p.ticket_id = t.ticket_id AND p.payment_status = 'Success'
WHERE p.payment_id IS NULL AND t.status <> 'Cancelled';

-- 7c. RIGHT JOIN: events without attendees
SELECT e.event_name
FROM Tickets t
RIGHT JOIN Events e ON t.event_id = e.event_id AND t.status <> 'Cancelled'
WHERE t.ticket_id IS NULL;

-- 7d. FULL OUTER JOIN: attendees with no ticket
-- MySQL has no FULL OUTER JOIN, so combine LEFT and RIGHT with UNION
SELECT a.name FROM Attendees a
LEFT JOIN Tickets t ON a.attendee_id = t.attendee_id
WHERE t.ticket_id IS NULL
UNION
SELECT a.name FROM Tickets t
RIGHT JOIN Attendees a ON a.attendee_id = t.attendee_id
WHERE t.ticket_id IS NULL; 


-- ========== 8. SUBQUERIES ==========
-- 8a. Events earning more than the average successful ticket sale
SELECT e.event_name, SUM(p.amount_paid) AS total_revenue
FROM Events e
JOIN Tickets t  ON e.event_id = t.event_id
JOIN Payments p ON t.ticket_id = p.ticket_id
WHERE p.payment_status = 'Success'
GROUP BY e.event_id, e.event_name
HAVING SUM(p.amount_paid) > (
    SELECT AVG(amount_paid) FROM Payments WHERE payment_status = 'Success'
);

-- 8b. Attendees who booked multiple events
SELECT name FROM Attendees
WHERE attendee_id IN (
    SELECT attendee_id FROM Tickets
    GROUP BY attendee_id
    HAVING COUNT(DISTINCT event_id) > 1
);

-- 8c. Organizers who managed more than 3 events
SELECT organizer_name FROM Organizers
WHERE organizer_id IN (
    SELECT organizer_id FROM Events
    GROUP BY organizer_id
    HAVING COUNT(*) > 3
);

-- ========== 9. DATE AND TIME FUNCTIONS ==========
-- 9a. Events per month
SELECT MONTH(event_date) AS month_no, MONTHNAME(event_date) AS month_name,
       COUNT(*) AS total_events
FROM Events
GROUP BY MONTH(event_date), MONTHNAME(event_date)
ORDER BY month_no;

-- 9b. Days remaining for upcoming events
SELECT event_name, event_date, DATEDIFF(event_date, CURDATE()) AS days_remaining
FROM Events
WHERE event_date >= CURDATE()
ORDER BY event_date;

-- 9c. Format payment_date as YYYY-MM-DD HH:MM:SS
SELECT payment_id, DATE_FORMAT(payment_date, '%Y-%m-%d %H:%i:%s') AS formatted_date
FROM Payments;

-- ========== 10. STRING FUNCTIONS ==========
-- 10a. Organizer names in uppercase
SELECT UPPER(organizer_name) AS organizer_name FROM Organizers;

-- 10b. Remove extra spaces around attendee names
SELECT attendee_id, TRIM(name) AS name FROM Attendees;

-- 10c. Show missing emails as 'Not Provided'
SELECT name, COALESCE(email, 'Not Provided') AS email FROM Attendees;

-- ========== 11. WINDOW FUNCTIONS (MySQL 8.0 or later) ==========
-- 11a. Rank events by total revenue
SELECT e.event_name,
       COALESCE(SUM(p.amount_paid), 0) AS total_revenue,
       RANK() OVER (ORDER BY COALESCE(SUM(p.amount_paid), 0) DESC) AS revenue_rank
FROM Events e
LEFT JOIN Tickets t  ON e.event_id = t.event_id
LEFT JOIN Payments p ON t.ticket_id = p.ticket_id AND p.payment_status = 'Success'
GROUP BY e.event_id, e.event_name
ORDER BY revenue_rank;

-- 11b. Cumulative ticket sales over time
SELECT payment_date, amount_paid,
       SUM(amount_paid) OVER (ORDER BY payment_date, payment_id) AS cumulative_sales
FROM Payments
WHERE payment_status = 'Success';

-- 11c. Running total of attendees per event
SELECT e.event_name, a.name, t.booking_date,
       COUNT(*) OVER (PARTITION BY e.event_id
                      ORDER BY t.booking_date, t.ticket_id) AS running_total
FROM Tickets t
JOIN Events e    ON t.event_id = e.event_id
JOIN Attendees a ON t.attendee_id = a.attendee_id
WHERE t.status <> 'Cancelled';



-- ========== 12. CASE EXPRESSIONS ==========
-- 12a. Event demand based on seats still available
SELECT event_name, total_seats, available_seats,
       CASE
           WHEN available_seats < total_seats * 0.20 THEN 'High Demand'
           WHEN available_seats BETWEEN total_seats * 0.20
                                    AND total_seats * 0.50 THEN 'Moderate Demand'
           ELSE 'Low Demand'
       END AS demand_category
FROM Events;

-- 12b. Payment status labels
SELECT payment_id, amount_paid,
       CASE
           WHEN payment_status = 'Success' THEN 'Successful'
           WHEN payment_status = 'Failed'  THEN 'Failed'
           ELSE 'Pending'
       END AS status_label
FROM Payments;