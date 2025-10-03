CREATE DATABASE HR_System;
GO

USE HR_System;
GO
-- Create Departments table
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(100)
);

-- Create Employees table
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(100),
    DeptName VARCHAR(100),  -- We'll store the department name directly
    Salary DECIMAL(10,2)
);

-- Create Attendance table
CREATE TABLE Attendance (
    AttID INT PRIMARY KEY,
    EmpName VARCHAR(100),   -- Employee name instead of ID
    AttDate DATE,
    Status VARCHAR(20)      -- Present / Absent / Late
);

-- Create Leaves table
CREATE TABLE Leaves (
    LeaveID INT PRIMARY KEY,
    EmpName VARCHAR(100),
    LeaveType VARCHAR(20),  -- Paid / Unpaid
    StartDate DATE,
    EndDate DATE,
    Status VARCHAR(20)      -- Pending / Approved / Rejected
);

-- Insert sample data
INSERT INTO Departments VALUES
(1, 'HR'),
(2, 'Sales'),
(3, 'IT');

INSERT INTO Employees VALUES
(101, 'Ahmed Ali', 'HR', 15000.00),
(102, 'Mona Sayed', 'Sales', 12000.00),
(103, 'Kareem Hassan', 'IT', 20000.00);

INSERT INTO Attendance VALUES
(1, 'Ahmed Ali', '2025-09-01', 'Present'),
(2, 'Mona Sayed', '2025-09-01', 'Late'),
(3, 'Kareem Hassan', '2025-09-01', 'Absent');

INSERT INTO Leaves VALUES
(1, 'Mona Sayed', 'Paid', '2025-09-05', '2025-09-07', 'Pending'),
(2, 'Kareem Hassan', 'Unpaid', '2025-09-10', '2025-09-11', 'Approved');
