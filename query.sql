-- =============================================
-- CREATE DATABASE
-- =============================================
CREATE DATABASE HRManagementSystem;
GO

USE HRManagementSystem;
GO

-- =============================================
-- PERMISSIONS TABLE
-- =============================================
CREATE TABLE Permissions (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL UNIQUE,
    Description NVARCHAR(500)
);
GO

-- =============================================
-- ROLES TABLE
-- =============================================
CREATE TABLE Roles (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL UNIQUE,
    Description NVARCHAR(500)
);
GO

-- =============================================
-- ROLEPERMISSIONS TABLE (Maps Roles to Permissions)
-- =============================================
CREATE TABLE RolePermissions (
    Id INT PRIMARY KEY IDENTITY(1,1),
    RoleId INT NOT NULL,
    PermissionId INT NOT NULL,
    FOREIGN KEY (RoleId) REFERENCES Roles(Id),
    FOREIGN KEY (PermissionId) REFERENCES Permissions(Id),
    UNIQUE(RoleId, PermissionId)
);
GO

-- =============================================
-- USERS TABLE
-- =============================================
CREATE TABLE Users (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Username NVARCHAR(100) NOT NULL UNIQUE,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    PasswordHash NVARCHAR(MAX) NOT NULL,
    FirstName NVARCHAR(100),
    LastName NVARCHAR(100),
    IsActive BIT DEFAULT 1
);
GO

-- =============================================
-- USERROLES TABLE (Maps Users to Roles)
-- =============================================
CREATE TABLE UserRoles (
    Id INT PRIMARY KEY IDENTITY(1,1),
    UserId INT NOT NULL,
    RoleId INT NOT NULL,
    FOREIGN KEY (UserId) REFERENCES Users(Id),
    FOREIGN KEY (RoleId) REFERENCES Roles(Id),
    UNIQUE(UserId, RoleId)
);
GO

-- =============================================
-- EMPLOYEES TABLE
-- =============================================
CREATE TABLE Employees (
    Id INT PRIMARY KEY IDENTITY(1,1),
    UserId INT NOT NULL UNIQUE,
    FirstName NVARCHAR(100) NOT NULL,
    LastName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    PhoneNumber NVARCHAR(20),
    Department NVARCHAR(100),
    JobTitle NVARCHAR(100),
    HireDate DATE NOT NULL,
    IsActive BIT DEFAULT 1,
    FOREIGN KEY (UserId) REFERENCES Users(Id)
);
GO

-- =============================================
-- SALARIES TABLE (Only HR Financial can access)
-- =============================================
CREATE TABLE Salaries (
    Id INT PRIMARY KEY IDENTITY(1,1),
    EmployeeId INT NOT NULL UNIQUE,
    BaseSalary DECIMAL(10, 2) NOT NULL,
    EffectiveDate DATE NOT NULL,
    FOREIGN KEY (EmployeeId) REFERENCES Employees(Id)
);
GO

-- =============================================
-- INSERT PERMISSIONS
-- =============================================
INSERT INTO Permissions (Name, Description) VALUES
('view_employees', 'View employee information'),
('create_employee', 'Create new employee'),
('edit_employee', 'Edit employee information'),
('view_payroll', 'View salary information'),
('set_salary', 'Set and manage employee salary'),
('manage_users', 'Create and manage user accounts'),
('manage_roles', 'Manage roles and permissions');
GO

-- =============================================
-- INSERT ROLES
-- =============================================
INSERT INTO Roles (Name, Description) VALUES
('Admin', 'Full system access'),
('HR Manager', 'HR Operations - view and manage employees'),
('HR Financial', 'Payroll management - set salaries');
GO

-- =============================================
-- ASSIGN PERMISSIONS TO ROLES
-- =============================================

-- Admin gets all permissions
INSERT INTO RolePermissions (RoleId, PermissionId) VALUES
(1, 1),  -- view_employees
(1, 2),  -- create_employee
(1, 3),  -- edit_employee
(1, 4),  -- view_payroll
(1, 5),  -- set_salary
(1, 6),  -- manage_users
(1, 7);  -- manage_roles

-- HR Manager permissions
INSERT INTO RolePermissions (RoleId, PermissionId) VALUES
(2, 1),  -- view_employees
(2, 2),  -- create_employee
(2, 3),  -- edit_employee
(2, 6);  -- manage_users

-- HR Financial permissions
INSERT INTO RolePermissions (RoleId, PermissionId) VALUES
(3, 4),  -- view_payroll
(3, 5);  -- set_salary

GO

-- =============================================
-- SELECT STATEMENTS TO VERIFY DATA
-- =============================================

-- View all roles and their permissions
SELECT r.Name as RoleName, p.Name as PermissionName
FROM Roles r
LEFT JOIN RolePermissions rp ON r.Id = rp.RoleId
LEFT JOIN Permissions p ON rp.PermissionId = p.Id
ORDER BY r.Name, p.Name;
GO

-- View all permissions
SELECT * FROM Permissions;
GO

-- View all roles
SELECT * FROM Roles;
GO