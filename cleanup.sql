-- =============================================
-- CLEANUP SCRIPT - Delete Only Test Data (Keep Base Roles/Permissions)
-- =============================================

USE HRManagementSystem;
GO

-- Delete test data in correct order (child tables first)

-- Delete test salaries
DELETE FROM Salaries;
GO

-- Delete test employees
DELETE FROM Employees;
GO

-- Delete test user roles (junction table)
DELETE FROM UserRoles;
GO

-- Delete test users only (keep roles and permissions)
DELETE FROM Users;
GO

-- Reset identity columns for tables that had test data
DBCC CHECKIDENT ('Salaries', RESEED, 0);
GO
DBCC CHECKIDENT ('Employees', RESEED, 0);
GO
DBCC CHECKIDENT ('UserRoles', RESEED, 0);
GO
DBCC CHECKIDENT ('Users', RESEED, 0);
GO

-- Verify test data tables are empty (but keep base roles/permissions)
SELECT 'Users' as TableName, COUNT(*) as RecordCount FROM Users
UNION ALL
SELECT 'UserRoles', COUNT(*) FROM UserRoles
UNION ALL
SELECT 'Employees', COUNT(*) FROM Employees
UNION ALL
SELECT 'Salaries', COUNT(*) FROM Salaries;
GO

PRINT 'Test data has been cleared. Base roles and permissions preserved.';
GO
