# Little Lemon Database Capstone Project

This repository contains the SQL scripts, Python client application, and Data Analytics resources for the Little Lemon restaurant booking and order system.

## Project Structure

### Database SQL Scripts
- **`Module1_createing_tables.sql`**: Sets up the `LittleLemonDB` schema, including tables for Customers, Staff, Bookings, Orders, Delivery Status, Menus, and MenuItems.
- **`insert_data.sql`**: Populates the database with initial seed data for bookings and customers.
- **`Module2_virtual_table.sql`**: Contains views and queries for reporting:
  - `OrdersView`: Virtual table for orders with quantity > 2.
  - High-value customer extraction.
  - Menu popularity subqueries.
- **`Module2_stored_procedures.sql` / `manage_booking.sql`**: Stored procedures for the booking system:
  - `CheckBooking`: Verify table availability.
  - `AddValidBooking`: Transaction-safe booking insertion.
  - `AddBooking`, `UpdateBooking`, `CancelBooking`: CRUD operations for bookings.

### Python Client
- **`query_data.py`**: A Python script using `mysql-connector` to interact with the database.
  - Connects to the database.
  - Lists valid tables.
  - Performs advanced JOIN queries to retrieve high-value customer data.

### Data Analytics & Diagrams
- **`ER Diagram.png`**: Entity-Relationship diagram of the database model.
- **Tableau Visualizations**: Various PNG exports (`LittleLemonDB_Tablue_*.png`) showing sales, profit, and customer insights.

## Setup Instructions

### Prerequisites
- MySQL Server
- Python 3.x
- `mysql-connector-python` library (`pip install mysql-connector-python`)

### Database Initialization
1.  Run `Module1_createing_tables.sql` to create the schema.
2.  Run `insert_data.sql` to populate the tables.

### Running the Python Client
1.  Open `query_data.py`.
2.  Update the database credentials:
    ```python
    connection = mysql.connector.connect(
        user="username",
        password="password",
        db="LittleLemonDB"
    )
    ```
3.  Run the script:
    ```bash
    python3 query_data.py
    ```

## Features
- **Virtual Tables**: Views for quick reporting on orders.
- **Stored Procedures**: Encapsulated logic for checking table availability and managing reservations securely with transactions.
- **Data Analysis**: Python integration for extracting insights directly from the SQL database.