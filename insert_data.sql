USE LittleLemonDB;

-- -------------------------------------------------------------------------
-- Task 1: Populate Bookings table
-- Prequisite: Ensure Customers exist for the Foreign Key constraints
-- -------------------------------------------------------------------------
INSERT IGNORE INTO Customers (CustomerID, CustomerName, ContactNumber) VALUES 
(1, 'User1', '1234567890'),
(2, 'User2', '1234567890'),
(3, 'User3', '1234567890');

-- Insert the requested booking records
INSERT INTO Bookings (BookingID, BookingDate, TableNumber, CustomerID) VALUES 
(1, '2022-10-10', 5, 1),
(2, '2022-11-12', 3, 3),
(3, '2022-10-11', 2, 2),
(4, '2022-10-13', 2, 1)
ON DUPLICATE KEY UPDATE BookingDate = VALUES(BookingDate), TableNumber = VALUES(TableNumber), CustomerID = VALUES(CustomerID);
