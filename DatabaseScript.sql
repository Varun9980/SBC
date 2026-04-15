CREATE DATABASE StudentBusComplaintDB;
GO

USE StudentBusComplaintDB;
GO

IF OBJECT_ID('Complaints', 'U') IS NOT NULL DROP TABLE Complaints;
IF OBJECT_ID('BusTimings', 'U') IS NOT NULL DROP TABLE BusTimings;
IF OBJECT_ID('ContactMessages', 'U') IS NOT NULL DROP TABLE ContactMessages;
IF OBJECT_ID('Admins', 'U') IS NOT NULL DROP TABLE Admins;
IF OBJECT_ID('Students', 'U') IS NOT NULL DROP TABLE Students;
GO

CREATE TABLE Students
(
    StudentId INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    RegisterNumber NVARCHAR(20) NOT NULL UNIQUE,
    Department NVARCHAR(100) NOT NULL,
    Year NVARCHAR(20) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    PhoneNumber NVARCHAR(15) NOT NULL,
    Password NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE Admins
(
    AdminId INT IDENTITY(1,1) PRIMARY KEY,
    Username NVARCHAR(50) NOT NULL UNIQUE,
    Password NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE Complaints
(
    ComplaintId INT IDENTITY(1,1) PRIMARY KEY,
    StudentId INT NOT NULL,
    StudentName NVARCHAR(100) NOT NULL,
    RegisterNumber NVARCHAR(20) NOT NULL,
    Department NVARCHAR(100) NOT NULL,
    BusNumber NVARCHAR(20) NOT NULL,
    Route NVARCHAR(100) NOT NULL,
    ComplaintType NVARCHAR(50) NOT NULL,
    Description NVARCHAR(500) NOT NULL,
    ComplaintDate DATETIME NOT NULL DEFAULT GETDATE(),
    Status NVARCHAR(20) NOT NULL DEFAULT 'Pending',
    AdminRemarks NVARCHAR(500) NULL,
    CONSTRAINT FK_Complaints_Students FOREIGN KEY (StudentId)
        REFERENCES Students(StudentId)
        ON DELETE CASCADE
);
GO

CREATE TABLE BusTimings
(
    BusTimingId INT IDENTITY(1,1) PRIMARY KEY,
    BusNumber NVARCHAR(20) NOT NULL,
    Route NVARCHAR(100) NOT NULL,
    ArrivalTime NVARCHAR(50) NOT NULL,
    DepartureTime NVARCHAR(50) NOT NULL,
    Remarks NVARCHAR(200) NULL
);
GO

CREATE TABLE ContactMessages
(
    ContactMessageId INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL,
    Message NVARCHAR(1000) NOT NULL,
    SentDate DATETIME NOT NULL DEFAULT GETDATE()
);
GO

INSERT INTO Admins (Username, Password)
VALUES
('admin', 'admin123');
GO

INSERT INTO Students (FullName, RegisterNumber, Department, Year, Email, PhoneNumber, Password)
VALUES
('Arun Kumar', 'REG1001', 'Computer Science', '2nd Year', 'arun@example.com', '9876543210', 'student123'),
('Divya Sri', 'REG1002', 'Information Technology', '3rd Year', 'divya@example.com', '9876501234', 'student123'),
('Karthik Raj', 'REG1003', 'Electronics and Communication', '1st Year', 'karthik@example.com', '9876512345', 'student123');
GO

INSERT INTO BusTimings (BusNumber, Route, ArrivalTime, DepartureTime, Remarks)
VALUES
('BUS-01', 'Town to Campus', '08:00 AM', '08:10 AM', 'Morning service'),
('BUS-02', 'North Route to Campus', '08:20 AM', '08:30 AM', 'Covers main junction'),
('BUS-03', 'South Route to Campus', '08:40 AM', '08:50 AM', 'Limited stops'),
('BUS-04', 'Campus to Town', '04:30 PM', '04:40 PM', 'Evening return service');
GO

INSERT INTO Complaints
(
    StudentId, StudentName, RegisterNumber, Department, BusNumber, Route,
    ComplaintType, Description, ComplaintDate, Status, AdminRemarks
)
VALUES
(1, 'Arun Kumar', 'REG1001', 'Computer Science', 'BUS-01', 'Town to Campus',
 'Late Arrival', 'The bus arrived 25 minutes late for the past two days.',
 '2026-04-10', 'Pending', NULL),

(2, 'Divya Sri', 'REG1002', 'Information Technology', 'BUS-02', 'North Route to Campus',
 'Overcrowding', 'The bus is overcrowded during the morning trip and many students stand.',
 '2026-04-11', 'In Progress', 'Reviewing seat allocation and alternate service.'),

(3, 'Karthik Raj', 'REG1003', 'Electronics and Communication', 'BUS-03', 'South Route to Campus',
 'Driver Behavior', 'The driver was rude to students during boarding.',
 '2026-04-12', 'Resolved', 'Warning issued to the driver and monitored by transport office.');
GO

INSERT INTO ContactMessages (Name, Email, Message, SentDate)
VALUES
('Test User', 'testuser@example.com', 'Please improve the bus punctuality for morning routes.', GETDATE());
GO
