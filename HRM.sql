-- SQL script to create HRM database and Departments table
IF DB_ID('HRM') IS NULL
BEGIN
    CREATE DATABASE HRM;
END
GO
USE HRM;
GO
IF OBJECT_ID('Departments', 'U') IS NOT NULL
    DROP TABLE Departments;
CREATE TABLE Departments (
    Id VARCHAR(20) PRIMARY KEY,
    Name NVARCHAR(50),
    Description NVARCHAR(100)
);
-- sample data
INSERT INTO Departments (Id, Name, Description) VALUES ('D01', N'Kế Toán', N'Phòng kế toán tổng hợp');
INSERT INTO Departments (Id, Name, Description) VALUES ('D02', N'Nhân Sự', N'Phòng nhân sự công ty');
GO
