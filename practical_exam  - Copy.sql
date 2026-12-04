CREATE DATABASE EventManagement;
USE EventManagement;

CREATE TABLE Venue (
    venue_id INT PRIMARY KEY AUTO_INCREMENT,
    venue_name VARCHAR(50),
    location VARCHAR(50),
    capacity INT
);


CREATE TABLE Organizer (
    organizer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    email VARCHAR(50)
);

CREATE TABLE Attendee (
    attendee_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    email VARCHAR(50)
);

CREATE TABLE Events (
    event_id INT PRIMARY KEY AUTO_INCREMENT,
    event_name VARCHAR(50),
    event_date DATE,
    venue_id INT,
    organizer_id INT,
    price INT,
    FOREIGN KEY (venue_id) REFERENCES Venue(venue_id),
    FOREIGN KEY (organizer_id) REFERENCES Organizer(organizer_id)
);

CREATE TABLE Ticket (
    ticket_id INT PRIMARY KEY AUTO_INCREMENT,
    event_id INT,
    attendee_id INT,
    status VARCHAR(20),
    FOREIGN KEY (event_id) REFERENCES Events(event_id),
    FOREIGN KEY (attendee_id) REFERENCES Attendee(attendee_id)
);

CREATE TABLE Payment (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    ticket_id INT,
    amount INT,
    status VARCHAR(20),
    FOREIGN KEY (ticket_id) REFERENCES Ticket(ticket_id)
);


((((((((((======= INSERT DATA ======= ))))))))))

INSERT INTO Venue VALUES
(1, 'City Hall', 'Ahmedabad', 500),
(2, 'College Hall', 'Surat', 300);

INSERT INTO Organizer VALUES
(1, 'Rahul', 'rahul@gmail.com'),
(2, 'Amit', 'amit@gmail.com');

INSERT INTO Attendee VALUES
(11, 'Riya', 'riya@gmail.com'),
(12, 'Neha', 'neha@gmail.com');

INSERT INTO Events VALUES
(1, 'Music Show', '2026-12-15', 1, 1, 500),
(2, 'Tech Event', '2026-12-20', 2, 2, 300);

INSERT INTO Ticket VALUES
(1, 1, 1, 'Confirmed'),
(2, 2, 2, 'Pending');

INSERT INTO Payment VALUES
(1, 1, 500, 'Success'),
(2, 2, 300, 'Pending');


-- (((((((((( ========== Task ========== ))))))))))

SELECT * FROM Events;
SELECT * FROM Organizer;
SELECT * FROM Attendee;
SELECT * FROM Events;
SELECT * FROM Ticket;
SELECT * FROM Payment;


------(1) CRUD Operations  
 
 -------------(Update)------------
UPDATE Venue
SET capacity = 600
WHERE venue_id = 1;

SELECT * from Venue;

UPDATE Organizer
SET name = 'Rohit'
WHERE organizer_id = 1;

SELECT * from Organizer;

UPDATE Attendee
SET name = 'Riya Patel'
WHERE attendee_id = 11;

SELECT * from Attendee;

UPDATE Events
SET price = 700
WHERE event_id = 1;

SELECT * from Events;

UPDATE Ticket
SET status = 'Confirmed'
WHERE ticket_id = 2;

SELECT * from Ticket;

UPDATE Payment
SET status = 'Success'
WHERE payment_id = 2;

SELECT * from Payment;

--------------(Delete)--------------
DELETE FROM Payment
WHERE payment_id = 2;

SELECT * from Payment;

DELETE FROM Ticket
WHERE ticket_id = 2;

SELECT * from Ticket;

DELETE FROM Events
WHERE event_id = 2;

SELECT * from Events;

DELETE FROM Attendee
WHERE attendee_id = 12;

SELECT * from Attendee;

DELETE FROM Organizer
WHERE organizer_id = 2;

SELECT * from Organizer;

DELETE FROM Venue
WHERE venue_id = 2;

SELECT * from Venue;

---- (2)Get upcoming events happening in a specific city.
SELECT E.event_name, E.event_date, V.location
FROM Events E
INNER JOIN Venue V
ON E.venue_id = V.venue_id
WHERE V.location = 'Ahmedabad'
AND E.event_date >= CURDATE();


--- find attendees who booked tickets in the last 7 days.

SELECT A.attendee_id, A.name, T.booking_date
FROM Attendee A
JOIN Ticket T
ON A.attendee_id = T.attendee_id
WHERE T.booking_date >= CURDATE() - INTERVAL 7 DAY
AND T.booking_date <= CURDATE();

--------(4) Sort events by date in ascending order.----------
SELECT *
FROM Events
ORDER BY event_date ASC;

--------(5) Compute the average Ticket price across all events.---------
SELECT AVG (price) AS average_ticket_price
FROM Events;