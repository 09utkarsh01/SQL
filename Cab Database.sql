DROP Database CabBookingDB;


CREATE DATABASE CabBookingDB;
USE CabBookingDB;
-- customers---------------------------------------------------------------
CREATE TABLE Customers(
CustomerID INT  PRIMARY KEY,
CustomerName VARCHAR(100) NOT NULL,
PhoneNumber VARCHAR(15),
SignupDate DATE NOT NULL
); 
-- Drivers -----------------------------------------------------------------------
CREATE TABLE Drivers (
DriverID INT PRIMARY KEY,
DriverName VARCHAR(100) NOT NULL,
PhoneNumber VARCHAR(15),
JoiningDate DATE NOT NULL
);
-- Cabs ---------------------------------------------------------------------------
CREATE TABLE Cabs (
CabID INT PRIMARY KEY,
CabType VARCHAR(20) CHECK (Cabtype IN ('Sedan','SUV')),
CabNumber VARCHAR(20) UNIQUE
); 
-- Bookings---------------------------------------------------------------------------------
CREATE TABLE Bookings(
BookingID INT PRIMARY KEY,
CustomerID INT NOT NULL,
DriverID INT NULL,
CabID INT NULL,
BookingDate DATE NOT NULL,  
BookingStatus VARCHAR(100)
CHECK (BookingStatus IN ('Completed','Cancelled')),
PickupLocation VARCHAR(100),
DropoffLocation VARCHAR(100),

CONSTRAINT Fk_Bookings_Customers
FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),

CONSTRAINT Fk_Booking_Drivers
FOREIGN KEY (DriverID) REFERENCES Drivers(DriverID),

CONSTRAINT Fk_Boooking_cabs
FOREIGN KEY (CabID) REFERENCES Cabs(CabID)
);


-- TripDetails ---------------------------------------------------------------------------------
CREATE TABLE TripDetails(
TripsID INT PRIMARY KEY,
BookingID INT UNIQUE NOT NULL,
TripStartTime DATETIME,
TripEndTime DATETIME,
DistanceKM DECIMAL(6,2),
Fare DECIMAL(10,2),

CONSTRAINT FK_TripDetails_Bookings
FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID)
); 
-- feedback-----------------------------------------------------------------------------
CREATE TABLE Feedback(
FeedbackID INT PRIMARY KEY,
BookingID INT UNIQUE NOT NULL,
Rating DECIMAL(2,1) CHECK (Rating BETWEEN 1 AND 5),
CancellationReason VARCHAR(200),

CONSTRAINT FK_Feedback_Bookings
FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID)
);
-- PERFORMANCE - GRADE INDEXES----------------------------------------------------
CREATE INDEX IX_Bookings_BookingDate
ON Bookings(BookingDate);

CREATE INDEX IX_Bookings_Status
ON Bookings(BookingStatus);

CREATE INDEX IX_TripDetails_Fare
ON TripDetails(Fare);

CREATE INDEX IX_Feedback_Rating
ON Feedback (Rating);


-- quick check --------------------------------------------------------------------
SELECT * FROM Customers;
SELECT * FROM Bookings;
SELECT * FROM TripDetails;
SELECT * FROM Feedback;
SELECT * FROM Drivers;
SELECT * FROM Cabs;