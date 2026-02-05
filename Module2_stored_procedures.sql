USE LittleLemonDB;

-- -------------------------------------------------------------------------
-- Task 2: CheckBooking Stored Procedure
-- -------------------------------------------------------------------------
DELIMITER //

CREATE PROCEDURE CheckBooking(IN booking_date DATE, IN table_number INT)
BEGIN
    DECLARE booked_count INT;
    
    SELECT COUNT(*) INTO booked_count 
    FROM Bookings 
    WHERE BookingDate = booking_date AND TableNumber = table_number;
    
    IF booked_count > 0 THEN
        SELECT CONCAT('Table ', table_number, ' is already booked') AS 'Booking status';
    ELSE
        SELECT CONCAT('Table ', table_number, ' is available') AS 'Booking status';
    END IF;
END //

DELIMITER ;

-- Example Usage:
-- CALL CheckBooking('2022-11-12', 3);

-- -------------------------------------------------------------------------
-- Task 3: AddValidBooking Stored Procedure with Transaction
-- -------------------------------------------------------------------------
DELIMITER //

CREATE PROCEDURE AddValidBooking(IN booking_date DATE, IN table_number INT)
BEGIN
    DECLARE booked_count INT DEFAULT 0;
    
    START TRANSACTION;
    
    -- Insert the new booking record 
    -- Note: Since CustomerID is required by the schema but not an input parameter,
    -- we assume a default CustomerID (e.g., 1) for this operation.
    INSERT INTO Bookings (BookingDate, TableNumber, CustomerID)
    VALUES (booking_date, table_number, 1);
    
    -- Check if the table is already booked on that date
    -- If > 1, it means there was already a record plus the one we just tried to add
    IF (SELECT COUNT(*) FROM Bookings WHERE BookingDate = booking_date AND TableNumber = table_number) > 1 THEN
        ROLLBACK;
        SELECT CONCAT('Table ', table_number, ' is already booked - booking cancelled') AS 'Booking status';
    ELSE
        COMMIT;
        SELECT CONCAT('Table ', table_number, ' is reserved successfully') AS 'Booking status';
    END IF;
    
END //

DELIMITER ;

-- Example Usage:
-- CALL AddValidBooking('2022-11-12', 3);
