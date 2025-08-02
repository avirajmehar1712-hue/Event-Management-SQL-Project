-- Get all events with ticket price and availability
SELECT E.Name, T.Price, T.Availability
FROM Events E
JOIN Tickets T ON E.EventID = T.EventID;

-- Get all payments made by an attendee
SELECT A.Name, P.Amount, P.Method, P.PaymentTime
FROM Payments P
JOIN Attendees A ON P.AttendeeID = A.AttendeeID;

-- Total revenue for each event
SELECT E.Name, SUM(P.Amount) AS TotalRevenue
FROM Payments P
JOIN Tickets T ON P.TicketID = T.TicketID
JOIN Events E ON T.EventID = E.EventID
GROUP BY E.Name;
