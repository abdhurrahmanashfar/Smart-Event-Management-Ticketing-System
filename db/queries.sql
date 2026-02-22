-- SEMTS SELECT Queries for Reports and Application logic

-- 1. Upcoming Events List (Home Page / Browsing)
-- Shows all events from today onwards
SELECT E.Title, C.Name AS Category, V.Name AS Venue, E.EventDate, E.BasePrice, E.Status
FROM Events E
JOIN Categories C ON E.CategoryID = C.CategoryID
JOIN Venues V ON E.VenueID = V.VenueID
WHERE E.EventDate >= GETDATE()
ORDER BY E.EventDate ASC;

-- 2. Search by Category and Price Range
-- Example: Music category, price between 20 and 50
SELECT E.Title, V.Name AS Venue, E.EventDate, E.BasePrice
FROM Events E
JOIN Categories C ON E.CategoryID = C.CategoryID
JOIN Venues V ON E.VenueID = V.VenueID
WHERE C.Name = 'Music' 
  AND E.BasePrice BETWEEN 20 AND 50
ORDER BY E.BasePrice ASC;

-- 3. Booked Tickets per Member
-- Example for MemberID 1 (John Doe)
SELECT B.BookingID, E.Title, S.Name AS SeatType, BL.Quantity, BL.LineTotal, B.BookingDate
FROM Bookings B
JOIN Booking_Lines BL ON B.BookingID = BL.BookingID
JOIN Events E ON BL.EventID = E.EventID
JOIN Seat_Types S ON BL.SeatTypeID = S.SeatTypeID
WHERE B.MemberID = 1;

-- 4. Event Availability Calculation (Available/Full)
-- Summarizes total tickets sold vs venue capacity
SELECT E.Title, V.Capacity, SUM(BL.Quantity) AS TicketsSold, 
       CASE 
          WHEN SUM(BL.Quantity) >= V.Capacity THEN 'Full'
          ELSE 'Available'
       END AS CalculatedStatus
FROM Events E
JOIN Venues V ON E.VenueID = V.VenueID
LEFT JOIN Booking_Lines BL ON E.EventID = BL.EventID
GROUP BY E.Title, V.Capacity;

-- 5. Review Search (Event + Rating + Recent)
-- Shows reviews for a specific event ordered by date
SELECT M.FirstName, R.Rating, R.Comment, R.ReviewDate
FROM Reviews R
JOIN Members M ON R.MemberID = M.MemberID
WHERE R.EventID = 1
ORDER BY R.ReviewDate DESC;
