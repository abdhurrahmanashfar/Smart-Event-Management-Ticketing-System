-- SEMTS Database Schema for T-SQL (SQL Server)
-- Developed for Cultural Council modern ticketing platform

-- 1. DROP TABLES (for clean execution)
IF OBJECT_ID('Member_Preferences', 'U') IS NOT NULL DROP TABLE Member_Preferences;
IF OBJECT_ID('Inquiries', 'U') IS NOT NULL DROP TABLE Inquiries;
IF OBJECT_ID('Reviews', 'U') IS NOT NULL DROP TABLE Reviews;
IF OBJECT_ID('Booking_Lines', 'U') IS NOT NULL DROP TABLE Booking_Lines;
IF OBJECT_ID('Seat_Types', 'U') IS NOT NULL DROP TABLE Seat_Types;
IF OBJECT_ID('Bookings', 'U') IS NOT NULL DROP TABLE Bookings;
IF OBJECT_ID('Members', 'U') IS NOT NULL DROP TABLE Members;
IF OBJECT_ID('Events', 'U') IS NOT NULL DROP TABLE Events;
IF OBJECT_ID('Venues', 'U') IS NOT NULL DROP TABLE Venues;
IF OBJECT_ID('Categories', 'U') IS NOT NULL DROP TABLE Categories;

-- 2. CREATE TABLES

CREATE TABLE Categories (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL UNIQUE,
    Description NVARCHAR(255)
);

CREATE TABLE Venues (
    VenueID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Address NVARCHAR(255) NOT NULL,
    Capacity INT NOT NULL CHECK (Capacity > 0)
);

CREATE TABLE Events (
    EventID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryID INT NOT NULL,
    VenueID INT NOT NULL,
    Title NVARCHAR(100) NOT NULL,
    Description NVARCHAR(MAX),
    EventDate DATETIME NOT NULL,
    BasePrice DECIMAL(10,2) NOT NULL CHECK (BasePrice >= 0),
    Status NVARCHAR(20) DEFAULT 'Available' NOT NULL,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID),
    FOREIGN KEY (VenueID) REFERENCES Venues(VenueID)
);

CREATE TABLE Members (
    MemberID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    Password NVARCHAR(255) NOT NULL,
    Phone NVARCHAR(20),
    JoinDate DATETIME DEFAULT GETDATE() NOT NULL
);

CREATE TABLE Bookings (
    BookingID INT IDENTITY(1,1) PRIMARY KEY,
    MemberID INT NOT NULL,
    BookingDate DATETIME DEFAULT GETDATE() NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
);

CREATE TABLE Seat_Types (
    SeatTypeID INT PRIMARY KEY,
    Name NVARCHAR(20) NOT NULL,
    Multiplier DECIMAL(5,2) NOT NULL
);

CREATE TABLE Booking_Lines (
    LineID INT IDENTITY(1,1) PRIMARY KEY,
    BookingID INT NOT NULL,
    EventID INT NOT NULL,
    SeatTypeID INT NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    LineTotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID),
    FOREIGN KEY (EventID) REFERENCES Events(EventID),
    FOREIGN KEY (SeatTypeID) REFERENCES Seat_Types(SeatTypeID)
);

CREATE TABLE Reviews (
    ReviewID INT IDENTITY(1,1) PRIMARY KEY,
    MemberID INT NOT NULL,
    EventID INT NOT NULL,
    Rating INT NOT NULL CHECK (Rating BETWEEN 1 AND 5),
    Comment NVARCHAR(MAX),
    ReviewDate DATETIME DEFAULT GETDATE() NOT NULL,
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID),
    FOREIGN KEY (EventID) REFERENCES Events(EventID)
);

CREATE TABLE Inquiries (
    InquiryID INT IDENTITY(1,1) PRIMARY KEY,
    GuestName NVARCHAR(100) NOT NULL,
    GuestEmail NVARCHAR(100) NOT NULL,
    Subject NVARCHAR(100) NOT NULL,
    Message NVARCHAR(MAX) NOT NULL,
    InquiryDate DATETIME DEFAULT GETDATE() NOT NULL
);

CREATE TABLE Member_Preferences (
    PreferenceID INT IDENTITY(1,1) PRIMARY KEY,
    MemberID INT NOT NULL,
    CategoryID INT NOT NULL,
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID),
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);
