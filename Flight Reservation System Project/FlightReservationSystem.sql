

create database FlightReservationSystem
use FlightReservationSystem

CREATE TABLE Airports (
    airport_id INT PRIMARY KEY,
    airport_code VARCHAR(3) NOT NULL,
    airport_name VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL
);

CREATE TABLE Flights (
    flight_id INT PRIMARY KEY,
    flight_number VARCHAR(10) NOT NULL,
    departure_airport_id INT,
    arrival_airport_id INT,
    departure_time DATETIME NOT NULL,
    arrival_time DATETIME NOT NULL,
    available_seats INT NOT NULL,
    FOREIGN KEY (departure_airport_id) REFERENCES Airports(airport_id),
    FOREIGN KEY (arrival_airport_id) REFERENCES Airports(airport_id)
);

CREATE TABLE Passengers (
    passenger_id INT PRIMARY KEY IDENTITY(1,1),
    name VARCHAR(100) NOT NULL,
    contact_info VARCHAR(100) NOT NULL
);

CREATE TABLE Reservations (
    reservation_id INT PRIMARY KEY IDENTITY(1,1),
    passenger_id INT,
    flight_id INT,
    reservation_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    reservation_status VARCHAR(20) DEFAULT 'Confirmed',
    FOREIGN KEY (passenger_id) REFERENCES Passengers(passenger_id),
    FOREIGN KEY (flight_id) REFERENCES Flights(flight_id)
);

CREATE TABLE Seats (
    seat_id INT PRIMARY KEY IDENTITY(1,1),
    flight_id INT,
    seat_number VARCHAR(10) NOT NULL,
    is_available BIT NOT NULL DEFAULT 1,
    FOREIGN KEY (flight_id) REFERENCES Flights(flight_id)
);

CREATE TABLE Tickets (
    ticket_id INT PRIMARY KEY IDENTITY(1,1),
    reservation_id INT,
    seat_id INT,
    ticket_price DECIMAL(10, 2) NOT NULL,
    ticket_status VARCHAR(20) DEFAULT 'Active',
    FOREIGN KEY (reservation_id) REFERENCES Reservations(reservation_id),
    FOREIGN KEY (seat_id) REFERENCES Seats(seat_id)
);

INSERT INTO Airports (airport_id, airport_code, airport_name, city, country)
VALUES
    (1, 'JFK', 'John F. Kennedy International Airport', 'New York City', 'USA'),
    (2, 'LAX', 'Los Angeles International Airport', 'Los Angeles', 'USA'),
    (3, 'LHR', 'London Heathrow Airport', 'London', 'UK'),
    (4, 'DXB', 'Dubai International Airport', 'Dubai', 'UAE'),
    (5, 'IST', 'Istanbul Airport', 'Istanbul', 'Turkey'),
    (6, 'CAI', 'Cairo International Airport', 'Cairo', 'Egypt'),
    (7, 'RUH', 'King Khalid International Airport', 'Riyadh', 'Saudi Arabia'),
    (8, 'JED', 'King Abdulaziz International Airport', 'Jeddah', 'Saudi Arabia'),
    (9, 'DOH', 'Hamad International Airport', 'Doha', 'Qatar'),
    (10, 'KHI', 'Jinnah International Airport', 'Karachi', 'Pakistan'),
    (11, 'DEL', 'Indira Gandhi International Airport', 'Delhi', 'India'),
    (12, 'BOM', 'Chhatrapati Shivaji Maharaj International Airport', 'Mumbai', 'India'),
    (13, 'ISB', 'Islamabad International Airport', 'Islamabad', 'Pakistan'),
    (14, 'THR', 'Tehran Imam Khomeini International Airport', 'Tehran', 'Iran'),
    (15, 'AMM', 'Queen Alia International Airport', 'Amman', 'Jordan');


INSERT INTO Flights (flight_id, flight_number, departure_airport_id, arrival_airport_id, departure_time, arrival_time, available_seats)
VALUES
    (1, 'AA123', 1, 2, '2024-06-10 08:00:00', '2024-06-10 11:00:00', 100),
    (2, 'BA456', 2, 1, '2024-06-15 10:00:00', '2024-06-15 13:00:00', 120),
    (3, 'EK789', 4, 5, '2024-07-20 14:00:00', '2024-07-20 17:00:00', 150),
    (4, 'QR101', 9, 10, '2024-08-25 09:00:00', '2024-08-25 12:00:00', 90),
    (5, 'PK202', 10, 13, '2024-09-30 20:00:00', '2024-09-30 23:00:00', 80),
    (6, 'IR303', 14, 15, '2024-10-05 06:00:00', '2024-10-05 09:00:00', 95),
    (7, 'SV404', 7, 8, '2024-11-10 07:00:00', '2024-11-10 10:00:00', 85),
    (8, 'EY505', 5, 6, '2024-12-15 05:00:00', '2024-12-15 08:00:00', 100),
    (9, 'GF606', 11, 12, '2024-01-20 16:00:00', '2024-01-20 19:00:00', 70),
    (10, 'KU707', 12, 11, '2024-02-25 13:00:00', '2024-02-25 16:00:00', 90),
    (11, 'LH808', 3, 2, '2024-03-30 15:00:00', '2024-03-30 18:00:00', 120),
    (12, 'AF909', 8, 9, '2024-04-10 22:00:00', '2024-04-11 01:00:00', 100),
    (13, 'SU101', 13, 14, '2024-05-15 11:00:00', '2024-05-15 14:00:00', 110),
    (14, 'AZ202', 6, 7, '2024-06-20 04:00:00', '2024-06-20 07:00:00', 95),
    (15, 'TK303', 7, 4, '2024-07-25 12:00:00', '2024-07-25 15:00:00', 120);

INSERT INTO Passengers (name, contact_info)
VALUES
    ('Ali Ahmed', 'ali.ahmed@example.com'),
    ('Fatima Khan', 'fatima.khan@example.com'),
    ('Omar Farooq', 'omar.farooq@example.com'),
    ('Aisha Bibi', 'aisha.bibi@example.com'),
    ('Hassan Ali', 'hassan.ali@example.com'),
    ('Sara Siddiqui', 'sara.siddiqui@example.com'),
    ('Zainab Noor', 'zainab.noor@example.com'),
    ('Yusuf Tariq', 'yusuf.tariq@example.com'),
    ('Mariam Hasan', 'mariam.hasan@example.com'),
    ('Bilal Usman', 'bilal.usman@example.com'),
    ('Aminah Asad', 'aminah.asad@example.com'),
    ('Hamza Malik', 'hamza.malik@example.com'),
    ('Nadia Zafar', 'nadia.zafar@example.com'),
    ('Ibrahim Qureshi', 'ibrahim.qureshi@example.com'),
    ('Layla Karim', 'layla.karim@example.com');

-- Corrected insert statements for Seats table

INSERT INTO Seats (flight_id, seat_number, is_available)
VALUES
    (1, '1A', 1),
    (1, '1B', 1),
    (1, '1C', 1),
    (1, '1D', 1),
    (2, '2A', 1),
    (2, '2B', 1),
    (2, '2C', 1),
    (2, '2D', 1),
    (3, '3A', 1),
    (3, '3B', 1),
    (3, '3C', 1),
    (3, '3D', 1),
    (4, '4A', 1),
    (4, '4B', 1),
    (4, '4C', 1);

-- Corrected insert statements for Reservations table

INSERT INTO Reservations (passenger_id, flight_id, reservation_date, reservation_status)
VALUES
    (1, 1, '2024-06-01 10:00:00', 'Confirmed'),
    (2, 2, '2024-06-05 11:00:00', 'Confirmed'),
    (3, 3, '2024-07-10 12:00:00', 'Confirmed'),
    (4, 4, '2024-08-15 13:00:00', 'Confirmed'),
    (5, 5, '2024-09-20 14:00:00', 'Confirmed'),
    (6, 6, '2024-10-25 15:00:00', 'Confirmed'),
    (7, 7, '2024-11-30 16:00:00', 'Confirmed'),
    (8, 8, '2024-12-05 17:00:00', 'Confirmed'),
    (9, 9, '2024-01-10 18:00:00', 'Confirmed'),
    (10, 10, '2024-02-15 19:00:00', 'Confirmed'),
    (11, 11, '2024-03-20 20:00:00', 'Confirmed'),
    (12, 12, '2024-04-25 21:00:00', 'Confirmed'),
    (13, 13, '2024-05-30 22:00:00', 'Confirmed'),
    (14, 14, '2024-06-10 23:00:00', 'Confirmed'),
    (15, 15, '2024-07-15 08:00:00', 'Confirmed');


INSERT INTO Tickets (reservation_id, seat_id, ticket_price, ticket_status)
VALUES
    (1, 1, 200.00, 'Active'),
    (2, 2, 250.00, 'Active'),
    (3, 3, 300.00, 'Active'),
    (4, 4, 150.00, 'Active'),
    (5, 5, 220.00, 'Active'),
    (6, 6, 270.00, 'Active'),
    (7, 7, 320.00, 'Active'),
    (8, 8, 180.00, 'Active'),
    (9, 9, 230.00, 'Active'),
    (10, 10, 280.00, 'Active'),
    (11, 11, 330.00, 'Active'),
    (12, 12, 190.00, 'Active'),
    (13, 13, 240.00, 'Active'),
    (14, 14, 290.00, 'Active'),
    (15, 15, 340.00, 'Active');

--inner join b/w Reservations, Passengers, and Flights
SELECT 
    R.reservation_id,
    P.name AS passenger_name,
    F.flight_number,
    R.reservation_date,
    R.reservation_status
FROM 
    Reservations R
INNER JOIN 
    Passengers P ON R.passenger_id = P.passenger_id
INNER JOIN 
    Flights F ON R.flight_id = F.flight_id
WHERE 
    R.reservation_status = 'Confirmed';

--outter join full b/w flights and reservation
SELECT 
    F.flight_id,
    F.flight_number,
    R.reservation_id,
    R.reservation_status
FROM 
    Flights F
FULL OUTER JOIN 
    Reservations R ON F.flight_id = R.flight_id;

-- making 1 view
CREATE VIEW ReservationDetails AS
SELECT 
    R.reservation_id,
    P.passenger_id,
    P.name AS passenger_name,
    P.contact_info,
    F.flight_id,
    F.flight_number,
    F.departure_airport_id,
    F.arrival_airport_id,
    F.departure_time,
    F.arrival_time,
    F.available_seats,
    R.reservation_date,
    R.reservation_status,
    S.seat_id,
    S.seat_number,
    T.ticket_id,
    T.ticket_price,
    T.ticket_status
FROM 
    Reservations R
INNER JOIN 
    Passengers P ON R.passenger_id = P.passenger_id
INNER JOIN 
    Flights F ON R.flight_id = F.flight_id
INNER JOIN 
    Tickets T ON R.reservation_id = T.reservation_id
INNER JOIN 
    Seats S ON T.seat_id = S.seat_id;

select * from ReservationDetails

--- making procedures

CREATE PROCEDURE AddPassenger
    @name VARCHAR(100),
    @contact_info VARCHAR(100)
AS
BEGIN
    BEGIN TRY
        INSERT INTO Passengers (name, contact_info)
        VALUES (@name, @contact_info);
    END TRY
    BEGIN CATCH
        -- Handle the error
        PRINT 'Error adding passenger: ' + ERROR_MESSAGE();
    END CATCH;
END;

CREATE PROCEDURE MakeReservation
    @passenger_id INT,
    @flight_id INT
AS
BEGIN
    BEGIN TRY
        INSERT INTO Reservations (passenger_id, flight_id)
        VALUES (@passenger_id, @flight_id);
    END TRY
    BEGIN CATCH
        -- Handle the error
        PRINT 'Error making reservation: ' + ERROR_MESSAGE();
    END CATCH;
END;

CREATE PROCEDURE BookTicket
    @reservation_id INT,
    @seat_id INT,
    @ticket_price DECIMAL(10, 2)
AS
BEGIN
    BEGIN TRY
        INSERT INTO Tickets (reservation_id, seat_id, ticket_price)
        VALUES (@reservation_id, @seat_id, @ticket_price);
    END TRY
    BEGIN CATCH
        -- Handle the error
        PRINT 'Error booking ticket: ' + ERROR_MESSAGE();
    END CATCH;
END;
