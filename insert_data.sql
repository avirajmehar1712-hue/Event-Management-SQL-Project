-- Insert Events
INSERT INTO Events (Name, EventDate, Venue, Description)
VALUES 
('Tech Fest', '2025-08-10', 'Auditorium', 'Annual technical event'),
('Music Concert', '2025-08-20', 'Main Ground', 'Live band performance');

-- Insert Tickets
INSERT INTO Tickets (EventID, Price, Availability)
VALUES 
(1, 100.00, 200),
(2, 250.00, 100);

-- Insert Attendees
INSERT INTO Attendees (Name, Email, Phone)
VALUES 
('Aviraj Mehar', 'aviraj@example.com', '9999999999'),
('Riya Sharma', 'riya@example.com', '8888888888');

-- Insert Payments
INSERT INTO Payments (AttendeeID, TicketID, Amount, Method)
VALUES 
(1, 1, 100.00, 'UPI'),
(2, 2, 250.00, 'Credit Card');
