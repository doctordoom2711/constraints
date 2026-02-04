-- PRIMARY KEY: Uniquely identifies each record
CREATE TABLE Students (
  StudentID INT PRIMARY KEY,
  Name VARCHAR(100)
);

-- FOREIGN KEY: Links to another table
CREATE TABLE Enrollments (
  EnrollmentID INT PRIMARY KEY,
  StudentID INT,
  CourseID INT,
  FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);

-- UNIQUE: Ensures all values are different
CREATE TABLE Users (
  UserID INT PRIMARY KEY,
  Email VARCHAR(100) UNIQUE
);

-- NOT NULL: Field must have a value
CREATE TABLE Products (
  ProductID INT PRIMARY KEY,
  ProductName VARCHAR(100) NOT NULL,
  Price DECIMAL(10, 2)
);

-- CHECK: Validates data based on a condition
CREATE TABLE Orders (
  OrderID INT PRIMARY KEY,
  Quantity INT CHECK (Quantity > 0),
  OrderDate DATE CHECK (OrderDate >= '2025-01-01')
);

-- DEFAULT: Sets a default value
CREATE TABLE Accounts (
  AccountID INT PRIMARY KEY,
  Status VARCHAR(20) DEFAULT 'Active',
  CreatedDate DATE DEFAULT CURRENT_DATE
);

-- Combining multiple constraints
CREATE TABLE Employees (
  EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
  Email VARCHAR(100) NOT NULL UNIQUE,
  Salary DECIMAL(10, 2) CHECK (Salary > 0),
  Department VARCHAR(50) NOT NULL,
  HireDate DATE DEFAULT CURRENT_DATE
);