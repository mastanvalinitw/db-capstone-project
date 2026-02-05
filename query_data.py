# Import the connector module
import mysql.connector

# Task 1: Connect to the database
# NOTE: Please replace 'your_username' and 'your_password' with your actual MySQL credentials.
connection = mysql.connector.connect(
    user="username",
    password="password",
    db="LittleLemonDB"
)

# Create a cursor object
cursor = connection.cursor()

print("Connection established.\n")

# Task 2: Query the database to show all tables
show_tables_query = "SHOW tables"
cursor.execute(show_tables_query)

# Fetch results
results = cursor.fetchall()

print("Tables in LittleLemonDB:")
for table in results:
    print(table)
print("\n")

# Task 3: Query with table JOIN for high-value customers (> $60)
# Requirements: Full Name, Contact Details, Bill Amount
join_query = """
SELECT 
    c.CustomerName AS FullName,
    c.ContactNumber,
    c.Email,
    o.TotalCost AS BillAmount
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.TotalCost > 60;
"""

cursor.execute(join_query)

# Fetch results
join_results = cursor.fetchall()

print("High-value customers (Orders > $60):")
print(f"{'FullName':<20} {'ContactNumber':<15} {'Email':<25} {'BillAmount'}")
print("-" * 70)

for row in join_results:
    # Handle potential None values safely
    full_name = row[0] if row[0] else "N/A"
    contact = row[1] if row[1] else "N/A"
    email = row[2] if row[2] else "N/A"
    bill = row[3] if row[3] else 0.0
    
    print(f"{full_name:<20} {contact:<15} {email:<25} ${bill:.2f}")

# Close the connection
if connection.is_connected():
    cursor.close()
    connection.close()
    print("\nMySQL connection is closed.")
