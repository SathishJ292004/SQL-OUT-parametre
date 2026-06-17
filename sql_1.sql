create table data11(orderid int, customer_name varchar(50), location varchar(50),
category varchar(50), unitprice int, quantity int, sales int);
INSERT INTO data11 VALUES
(1, 'Sarah Lee', 'Mexico City', 'Electronics', 150, 1, 150),
(2, 'Michael Wong', 'Toronto', 'Furniture', 300, 1, 300),
(3, 'Emily Davis', 'San Francisco', 'Furniture', 150, 3, 450),
(4, 'David Kim', 'Vancouver', 'Clothing', 50, 5, 250),
(5, 'Sophia Patel', 'Tokyo', 'Electronics', 250, 2, 500),
(6, 'Liam Nguyen', 'Mexico City', 'Furniture', 400, 1, 400),
(7, 'Isabella Rossi', 'Toronto', 'Clothing', 75, 3, 225),
(8, 'Ethan Müller', 'San Francisco', 'Electronics', 180, 2, 360),
(9, 'Olivia Sato', 'Vancouver', 'Furniture', 350, 1, 350),
(10, 'Noah Dupont', 'Tokyo', 'Clothing', 60, 4, 240),
(11, 'Emma Hernandez', 'Mexico City', 'Electronics', 220, 2, 440),
(12, 'Jacob Kowalski', 'Toronto', 'Furniture', 280, 2, 560),
(13, 'Ava Morales', 'San Francisco', 'Clothing', 55, 5, 275),
(14, 'William Tanaka', 'Vancouver', 'Electronics', 190, 3, 570),
(15, 'Mia Dupuis', 'Tokyo', 'Furniture', 320, 1, 320),
(16, 'Alexander Ivanov', 'Mexico City', 'Clothing', 65, 4, 260),
(17, 'Isabella Garcia', 'Toronto', 'Electronics', 230, 2, 460),
(18, 'Daniel Moreno', 'San Francisco', 'Furniture', 290, 2, 580),
(19, 'Sophia Nguyen', 'Vancouver', 'Clothing', 70, 3, 210),
(20, 'John Smith', 'Tokyo', 'Electronics', 200, 2, 400);

select * from data11;

-- Create a procedure that returns the average unit price for a category.
delimiter //
create procedure avgunitprice(in p_category varchar(50))
begin
select avg(unitprice) as avg_unit_price from data11 where category = p_category;
end //
call avgunitprice('electronics');

-- Create a procedure that returns the highest sales value in the table.
DELIMITER //
create procedure Higersales()
begin
    select MAX(sales) AS highest_sales
    from data11;
end //

call Highersales();
-- Create a procedure that returns the total quantity sold for a given category
DELIMITER //
CREATE PROCEDURE Quantity(IN p_category VARCHAR(50))
BEGIN
    SELECT SUM(quantity) AS total_quantity
    FROM data11
    WHERE category = p_category;
END //
call Quantity('furniture');

-- Create a procedure that returns the number of orders from a given location.
DELIMITER //
CREATE PROCEDURE Location(IN p_location VARCHAR(50))
BEGIN
    SELECT COUNT(*) AS total_orders
    FROM data11
    WHERE location = p_location;
END //
call Location('toronto');
-- Create a stored procedure that accepts a customer name and returns the total sales amount using an OUT parameter.
DELIMITER //
create procedure Customersales(in p_customer_name varchar(100),out p_total_sales decimal(10,2))
begin
    select SUM(sales)
    into p_total_sales
    from data11
    where customer_name = p_customer_name;
end //
call Customersales('john smith',@total);
select@total;

