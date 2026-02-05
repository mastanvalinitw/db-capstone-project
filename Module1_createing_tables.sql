-- Create the Schema
CREATE SCHEMA IF NOT EXISTS LittleLemonDB;
USE LittleLemonDB;

-- 1. Staff Information Table
CREATE TABLE Staff (
    StaffID INT NOT NULL AUTO_INCREMENT,
    StaffName VARCHAR(255) NOT NULL,
    Role VARCHAR(100) NOT NULL,
    Salary DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (StaffID)
);

-- 2. Customer Details Table
CREATE TABLE Customers (
    CustomerID INT NOT NULL AUTO_INCREMENT,
    CustomerName VARCHAR(255) NOT NULL,
    ContactNumber VARCHAR(20) NOT NULL,
    Email VARCHAR(255),
    PRIMARY KEY (CustomerID)
);

-- 3. Bookings Table
CREATE TABLE Bookings (
    BookingID INT NOT NULL AUTO_INCREMENT,
    BookingDate DATE NOT NULL,
    TableNumber INT NOT NULL,
    CustomerID INT NOT NULL,
    PRIMARY KEY (BookingID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID) ON DELETE CASCADE ON UPDATE CASCADE
);

-- 4. MenuItems Table
CREATE TABLE MenuItems (
    MenuItemsID INT NOT NULL AUTO_INCREMENT,
    CourseName VARCHAR(100),
    StarterName VARCHAR(100),
    DessertName VARCHAR(100),
    PRIMARY KEY (MenuItemsID)
);

-- 5. Menu Table
CREATE TABLE Menus (
    MenuID INT NOT NULL AUTO_INCREMENT,
    MenuItemsID INT NOT NULL,
    MenuName VARCHAR(100),
    Cuisine VARCHAR(100),
    PRIMARY KEY (MenuID),
    FOREIGN KEY (MenuItemsID) REFERENCES MenuItems(MenuItemsID) ON DELETE CASCADE ON UPDATE CASCADE
);

-- 5. Orders Table
CREATE TABLE Orders (
    OrderID INT NOT NULL AUTO_INCREMENT,
    OrderDate DATE NOT NULL,
    Quantity INT NOT NULL,
    TotalCost DECIMAL(10, 2) NOT NULL,
    CustomerID INT NOT NULL,
    MenuID INT NOT NULL,
    PRIMARY KEY (OrderID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (MenuID) REFERENCES Menus(MenuID) ON DELETE CASCADE ON UPDATE CASCADE
);

-- 6. Order Delivery Status Table
CREATE TABLE OrderDeliveryStatus (
    DeliveryID INT NOT NULL AUTO_INCREMENT,
    DeliveryDate DATE,
    Status VARCHAR(50) NOT NULL,
    OrderID INT NOT NULL,
    PRIMARY KEY (DeliveryID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID) ON DELETE CASCADE ON UPDATE CASCADE
);