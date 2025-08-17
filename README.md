# Task 8 – Stored Procedures and Functions (SQL Developer Internship)

## 📌 Objective
Learn to **create and use Stored Procedures and Functions** in SQL for reusable logic.  
These help modularize SQL operations, improve code reusability, and enforce business rules at the database level.

---

## 🛠 Tools Used
- MySQL Workbench / DB Browser for SQLite  
- SQL (MySQL syntax used)

---

## 📂 Table Structures

### Customers Table
```sql
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50)
);

````

### Orders Table

```sql
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(100),
    amount DECIMAL(10,2),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
```

---

## 🛠 Stored Procedures

### Procedure 1: Get all orders of a customer

```sql
DELIMITER $$

CREATE PROCEDURE GetCustomerOrders(IN cust_id INT)
BEGIN
    SELECT o.order_id, o.product, o.amount, o.order_date
    FROM Orders o
    WHERE o.customer_id = cust_id;
END $$

DELIMITER ;
```

📌 Usage:

```sql
CALL GetCustomerOrders(2);
```


![GetCustomerOrders result](https://github.com/user-attachments/assets/99b343a8-256d-490c-9180-73f1ea833ef2)

---

### Procedure 2: Add a new customer

```sql
DELIMITER $$

CREATE PROCEDURE AddCustomer(
    IN c_id INT,
    IN c_name VARCHAR(50),
    IN c_email VARCHAR(100),
    IN c_city VARCHAR(50)
)
BEGIN
    INSERT INTO Customers (customer_id, name, email, city)
    VALUES (c_id, c_name, c_email, c_city);
END $$

DELIMITER ;
```

📌 Usage:

```sql
CALL AddCustomer(11, 'Maya Pawar', 'maya.pawar@gmail.com', 'Pune');
```

---

## 🛠 User Defined Functions (UDF)

### Function 1: Get total amount spent by a customer

```sql
DELIMITER $$

CREATE FUNCTION GetTotalSpent(cust_id INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE total DECIMAL(10,2);
    SELECT SUM(amount) INTO total
    FROM Orders
    WHERE customer_id = cust_id;
    RETURN IFNULL(total, 0);
END $$

DELIMITER ;
```

📌 Usage:

```sql
SELECT GetTotalSpent(2) AS Total_Spent_By_Customer;
```

📷 *Result Screenshot:*
![GetTotalSpent result](https://github.com/user-attachments/assets/8c54eab6-4156-4644-a8e2-ff9024b1ba27)

---

### Function 2: Check if customer is from Pune

```sql
DELIMITER $$

CREATE FUNCTION IsPuneCustomer(cust_id INT)
RETURNS VARCHAR(10)
DETERMINISTIC
BEGIN
    DECLARE city_name VARCHAR(50);
    SELECT city INTO city_name FROM Customers WHERE customer_id = cust_id;
    RETURN IF(city_name = 'Pune', 'YES', 'NO');
END $$

DELIMITER ;
```

📌 Usage:

```sql
SELECT IsPuneCustomer(1) AS Pune_Customer;
```

📷 *Result Screenshot:*
![IsPuneCustomer result](https://github.com/user-attachments/assets/888ccdff-926f-4a73-9fb6-48d3f97d0bb8)

---

## 📤 Deliverables

* `Task8.sql` → Table creation, sample data, stored procedures, and functions
* `README.md` → Documentation of the task
* `screenshots/` → Execution screenshots

---

## ✅ Outcome

* Learned how to create and use **Stored Procedures and Functions**
* Understood **parameters (IN, OUT)** and return values
* Practiced **reusable SQL logic** with real examples

```
