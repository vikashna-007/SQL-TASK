use day2_practice;

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(25),
    Category VARCHAR(25),
    Price INT,
    Stock INT,
    Rating DECIMAL(2,1),
    Discount INT NULL
);

INSERT INTO Products VALUES
(101, 'Samsung Phone', 'Electronics', 25000, 15, 4.5, 10),
(102, 'Nike Shoes', 'Fashion', 3500, 25, 4.2, 15),
(103, 'Apple iPhone', 'Electronics', 75000, 8, 4.8, NULL),
(104, 'Puma T-Shirt', 'Fashion', 1200, 40, 3.9, 20),
(105, 'Dell Laptop', 'Electronics', 55000, 5, 4.6, 5),
(106, 'Wooden Chair', 'Furniture', 4500, 12, 4.1, NULL),
(107, 'Samsung TV', 'Electronics', 42000, 0, 4.3, 12),
(108, 'Office Table', 'Furniture', 8500, 10, 4.0, 8),
(109, 'Adidas Shoes', 'Fashion', 5000, 18, 4.7, 10),
(110, 'HP Laptop', 'Electronics', 48000, 7, 4.4, NULL);

#question 1 -  Display the ProductName, Price and Rating of products belonging to Electronics or Fashion, whose price is between ₹3,000 and ₹60,000, rating is above 4.2 and stock is greater than zero. Sort the results by rating in descending order.

select productname,price,rating from products where category="electronics" or category="fashion" and price between 3000 and 60000 and rating >4.2 and stock > 0 order by rating desc;

# question 2 - Display the top three most expensive products that are available in stock and do not belong to the Furniture category.

 SELECT Productname ,price FROM Products WHERE Stock > 0 AND Category != 'Furniture' ORDER BY Price DESC LIMIT 3 ;

#question 3 - Calculate the minimum price, maximum price, average price and total stock of Electronics products whose discount is not NULL. Display meaningful column names using aliases.

SELECT
    MIN(Price) AS Minimum_Price,
    MAX(Price) AS Maximum_Price,
    AVG(Price) AS Average_Price,
    SUM(Stock) AS Total_Stock
FROM Products
WHERE Category = 'Electronics'
AND Discount IS NOT NULL;

# question 4 - Display products whose names start with 'S' or end with 'Laptop', excluding products whose stock is zero.

 select productname from products where productname like "S%" or "%laptop" and stock > 0;
 
 # question 5 - Increase the price by 10% for Electronics products whose rating is greater than 4.4 and whose discount is either NULL or less than 10%.
 
 update products set price=price+price*10/100 where category="electronics" and rating > 4.4 and discount is not null or discount > 10;
 
 # question 6 - Delete products whose stock is zero or whose rating is below 4.0 and price is less than ₹1,500.
 
 delete from products where stock=0 or rating < 4.0 and price < 1500;
 
 