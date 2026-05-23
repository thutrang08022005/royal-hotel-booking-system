-- ============================================================
-- Fix Hotel Addresses - Update Vietnamese characters
-- Run this to fix encoding issues with hotel addresses
-- ============================================================

USE RoyalHotelDb;
GO

-- Update Hotel 2 - Nha Trang
UPDATE Hotels
SET Address = N'Đường Trần Phú, Nha Trang'
WHERE Id = 2;

-- Update Hotel 3 - Phu Quoc
UPDATE Hotels
SET Address = N'Bãi Dài, Phú Quốc'
WHERE Id = 3;

-- Update Hotel 4 - Da Nang
UPDATE Hotels
SET Address = N'Bãi biển Mỹ Khê, Đà Nẵng'
WHERE Id = 4;

-- Update Hotel 5 - Ha Long
UPDATE Hotels
SET Address = N'Vịnh Hạ Long, Quảng Ninh'
WHERE Id = 5;

-- Verify the updates
SELECT Id, Name, Address, City, Country
FROM Hotels
ORDER BY Id;

PRINT 'Hotel addresses have been updated with correct Vietnamese characters.';
GO
