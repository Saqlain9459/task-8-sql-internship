USE DATA;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(100),
    amount DECIMAL(10,2),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

INSERT INTO Orders VALUES (204, 2, 'Mobile', 25000, '2025-02-01');
INSERT INTO Orders VALUES (205, 2, 'Headphones', 2000, '2025-02-03');
INSERT INTO Orders VALUES (206, 2, 'Smartwatch', 7000, '2025-02-06');

DELIMITER $$

CREATE PROCEDURE GetCustomerOrders(IN cust_id INT)
BEGIN
    SELECT o.order_id, o.product, o.amount, o.order_date
    FROM Orders o
    WHERE o.customer_id = cust_id;
END $$

DELIMITER ;

CALL GetCustomerOrders(2);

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

CALL AddCustomer(11, 'Maya Pawar', 'maya.pawar@gmail.com', 'Pune');

SELECT * FROM Customers;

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

SELECT GetTotalSpent(2) AS Total_Spent_By_Customer;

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

SELECT IsPuneCustomer(2) AS Pune_Customer;









