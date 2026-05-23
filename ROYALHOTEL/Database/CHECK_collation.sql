-- ============================================================
-- Check Database and Column Collation
-- ============================================================

USE RoyalHotelDb;
GO

-- Check database collation
SELECT 
    name AS DatabaseName,
    collation_name AS DatabaseCollation
FROM sys.databases
WHERE name = 'RoyalHotelDb';

-- Check Hotels table column collations
SELECT 
    c.name AS ColumnName,
    t.name AS DataType,
    c.max_length AS MaxLength,
    c.collation_name AS ColumnCollation
FROM sys.columns c
INNER JOIN sys.types t ON c.user_type_id = t.user_type_id
WHERE c.object_id = OBJECT_ID('Hotels')
ORDER BY c.column_id;

-- Check actual data
SELECT Id, Name, Address, City, Country
FROM Hotels
WHERE Id IN (2, 3, 4, 5);
GO
