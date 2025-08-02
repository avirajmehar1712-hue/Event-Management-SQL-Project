CREATE DATABASE EventManagement;
USE EventManagement;

-- Events Table
CREATE TABLE Events (
    EventID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    EventDate DATE,
    Venue VARCHAR(100),
    Description TEXT
);

-- Tickets Table
CREATE TABLE Tickets (
    TicketID INT PRIMARY KEY AUTO_INCREMENT,
    EventID INT,
    Price DECIMAL(10,2),
    Availability INT,
    FOREIGN KEY (EventID) REFERENCES Events(EventID)
);

-- Attendees Table
CREATE TABLE Attendees (
    AttendeeID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15)
);

-- Payments Table
CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY AUTO_INCREMENT,
    AttendeeID INT,
    TicketID INT,
    Amount DECIMAL(10,2),
    Method VARCHAR(50),
    PaymentTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (AttendeeID) REFERENCES Attendees(AttendeeID),
    FOREIGN KEY (TicketID) REFERENCES Tickets(TicketID)
);
