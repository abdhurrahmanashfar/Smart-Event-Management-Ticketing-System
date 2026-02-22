-- SEMTS Seed Data Script
-- Populates the system with realistic initial data for testing and demonstration

-- 1. Categories
INSERT INTO Categories (Name, Description) VALUES ('Music', 'Live concerts, festivals, and recitals');
INSERT INTO Categories (Name, Description) VALUES ('Theatre', 'Plays, musicals, and dramatic performances');
INSERT INTO Categories (Name, Description) VALUES ('Sports', 'Local matches, tournaments, and athletic events');
INSERT INTO Categories (Name, Description) VALUES ('Exhibition', 'Art galleries, museum tours, and craft fairs');

-- 2. Venues
INSERT INTO Venues (Name, Address, Capacity) VALUES ('Metropolitan Hall', '123 Culture Way, City Center', 500);
INSERT INTO Venues (Name, Address, Capacity) VALUES ('Riverside Theater', '45 Bank Side, North District', 300);
INSERT INTO Venues (Name, Address, Capacity) VALUES ('Community Stadium', '10 Sports Blvd, East Side', 2000);
INSERT INTO Venues (Name, Address, Capacity) VALUES ('Skyline Gallery', '77 Horizon St, West Hill', 150);

-- 3. Seat Types
INSERT INTO Seat_Types (SeatTypeID, Name, Multiplier) VALUES (1, 'Standard', 1.00);
INSERT INTO Seat_Types (SeatTypeID, Name, Multiplier) VALUES (2, 'VIP', 2.00);
INSERT INTO Seat_Types (SeatTypeID, Name, Multiplier) VALUES (3, 'Balcony', 0.80);

-- 4. Events (10+ events)
INSERT INTO Events (CategoryID, VenueID, Title, Description, EventDate, BasePrice, Status) 
VALUES (1, 1, 'Summer Jazz Night', 'An evening of classic jazz with the City Big Band.', '2025-07-15 19:30:00', 25.00, 'Available');

INSERT INTO Events (CategoryID, VenueID, Title, Description, EventDate, BasePrice, Status) 
VALUES (2, 2, 'Hamlet - Modern Twist', 'Shakespeares classic tragedy set in contemporary times.', '2025-08-05 20:00:00', 35.00, 'Available');

INSERT INTO Events (CategoryID, VenueID, Title, Description, EventDate, BasePrice, Status) 
VALUES (3, 3, 'City Charity Football Match', 'Local legends vs. upcoming stars for a good cause.', '2025-06-20 15:00:00', 10.00, 'Available');

INSERT INTO Events (CategoryID, VenueID, Title, Description, EventDate, BasePrice, Status) 
VALUES (4, 4, 'Tech through the Ages', 'A retrospective of consumer electronics 1950-2020.', '2025-09-10 10:00:00', 15.00, 'Available');

INSERT INTO Events (CategoryID, VenueID, Title, Description, EventDate, BasePrice, Status) 
VALUES (1, 1, 'Pop Stars Live', 'Top 40 hits performed by local talent.', '2025-07-22 18:00:00', 45.00, 'Available');

INSERT INTO Events (CategoryID, VenueID, Title, Description, EventDate, BasePrice, Status) 
VALUES (2, 2, 'The Lion King Musical', 'A spectacular stage production of the Disney classic.', '2025-08-12 14:00:00', 55.00, 'Available');

INSERT INTO Events (CategoryID, VenueID, Title, Description, EventDate, BasePrice, Status) 
VALUES (3, 3, 'Inter-School Athletics', 'Annual athletics meet for schools in the metropolitan area.', '2025-06-25 09:00:00', 5.00, 'Available');

INSERT INTO Events (CategoryID, VenueID, Title, Description, EventDate, BasePrice, Status) 
VALUES (4, 4, 'Wildlife Photography', 'Award-winning photos from around the globe.', '2025-10-05 11:30:00', 12.00, 'Available');

INSERT INTO Events (CategoryID, VenueID, Title, Description, EventDate, BasePrice, Status) 
VALUES (1, 2, 'Classical Evening', 'Violin and piano recitals by award-winning musicians.', '2025-07-30 19:00:00', 40.00, 'Available');

INSERT INTO Events (CategoryID, VenueID, Title, Description, EventDate, BasePrice, Status) 
VALUES (2, 1, 'Stand-up Comedy Gala', 'A night of laughter with five top comedians.', '2025-08-20 20:00:00', 30.00, 'Available');

-- 5. Members
-- Password 'Password123' (simplified for coursework)
INSERT INTO Members (FirstName, LastName, Email, Password, Phone, JoinDate)
VALUES ('John', 'Doe', 'john.doe@email.com', 'AQAAAAEAACcQAAAAEP...', '0712345678', '2025-01-01');

INSERT INTO Members (FirstName, LastName, Email, Password, Phone, JoinDate)
VALUES ('Jane', 'Smith', 'jane.smith@email.com', 'AQAAAAEAACcQAAAAEP...', '0798765432', '2025-01-02');

-- 6. Member Preferences
INSERT INTO Member_Preferences (MemberID, CategoryID) VALUES (1, 1); -- John likes Music
INSERT INTO Member_Preferences (MemberID, CategoryID) VALUES (1, 2); -- John likes Theatre
INSERT INTO Member_Preferences (MemberID, CategoryID) VALUES (2, 3); -- Jane likes Sports

-- 7. Inquiries
INSERT INTO Inquiries (GuestName, GuestEmail, Subject, Message, InquiryDate)
VALUES ('Guest User', 'guest@random.com', 'Ticket Availability', 'How early should I book for the Comedy Gala?', '2025-02-10 14:22:00');

-- 8. Bookings & Reviews (Example)
-- Booking for John
INSERT INTO Bookings (MemberID, BookingDate, TotalAmount) VALUES (1, '2025-02-15 10:00:00', 50.00);
INSERT INTO Booking_Lines (BookingID, EventID, SeatTypeID, Quantity, LineTotal)
VALUES (1, 1, 1, 2, 50.00); 

-- Review (Post-event date simulation)
INSERT INTO Reviews (MemberID, EventID, Rating, Comment, ReviewDate)
VALUES (1, 1, 5, 'Absolutely fantastic performance!', '2025-07-16 10:00:00');
