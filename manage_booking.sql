USE LittleLemonDB;

-- -------------------------------------------------------------------------
-- Task 1: AddBooking Stored Procedure
-- -------------------------------------------------------------------------
DELIMITER //

CREATE PROCEDURE AddBooking(
    IN booking_id INT, 
    IN customer_id INT, 
    IN booking_date DATE, 
    IN table_number INT
)
BEGIN
    INSERT INTO Bookings (BookingID, BookingDate, TableNumber, CustomerID)
    VALUES (booking_id, booking_date, table_number, customer_id);
    
    SELECT 'New booking added' AS 'Confirmation';
END //

DELIMITER ;

-- Example Usage: 
-- CALL AddBooking(9, 3, '2022-12-30', 4);

-- -------------------------------------------------------------------------
-- Task 2: UpdateBooking Stored Procedure
-- -------------------------------------------------------------------------
DELIMITER //

CREATE PROCEDURE UpdateBooking(IN booking_id INT, IN booking_date DATE)
BEGIN
    UPDATE Bookings
    SET BookingDate = booking_date
    WHERE BookingID = booking_id;
    
    SELECT CONCAT('Booking ', booking_id, ' updated') AS 'Confirmation';
END //

DELIMITER ;

-- Example Usage:
-- CALL UpdateBooking(9, '2022-12-17');

-- -------------------------------------------------------------------------
-- Task 3: CancelBooking Stored Procedure
-- -------------------------------------------------------------------------
DELIMITER //

CREATE PROCEDURE CancelBooking(IN booking_id INT)
BEGIN
    DELETE FROM Bookings
    WHERE BookingID = booking_id;
    
    SELECT CONCAT('Booking ', booking_id, ' cancelled') AS 'Confirmation';
END //

DELIMITER ;

-- Example Usage:
-- CALL CancelBooking(9);
