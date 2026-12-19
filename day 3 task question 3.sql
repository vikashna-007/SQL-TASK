CREATE TABLE FoodOrders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    Restaurant VARCHAR(50),
    Amount INT,
    DeliveryFee INT,
    Status VARCHAR(20),
    Rating DECIMAL(2,1) NULL
);

INSERT INTO FoodOrders VALUES
(301, 'Arun', 'Pizza Hub', 850, 40, 'Delivered', 4.5),
(302, 'Priya', 'Burger King', 450, 30, 'Delivered', 4.2),
(303, 'Kavin', 'Spice Kitchen', 1200, 50, 'Cancelled', NULL),
(304, 'Divya', 'Pizza Hub', 950, 40, 'Delivered', 4.8),
(305, 'Ravi', 'Royal Biryani', 650, 35, 'Pending', NULL),
(306, 'Meena', 'Burger King', 300, 25, 'Delivered', 3.8),
(307, 'Suresh', 'Spice Kitchen', 1500, 60, 'Delivered', 4.9),
(308, 'Kavya', 'Royal Biryani', 750, 35, 'Cancelled', NULL),
(309, 'Rajesh', 'Pizza Hub', 1800, 70, 'Delivered', 4.7),
(310, 'Anitha', 'Spice Kitchen', 550, 30, 'Pending', NULL);

# question 1 - Display orders whose amount is between ₹500 and ₹1,500, delivery status is Delivered and rating is greater than or equal to 4.5. Exclude orders from Burger King.

select * from foodorders where amount between 500 and 1000 and status="Delivered" and rating >= 4.5 and restaurant!= "Buger king";

# question 2 -  Display the CustomerName, Restaurant and combined amount of food and delivery charges. Name the calculated column Total_Payable. Display only the top three delivered orders based on Total_Payable.

 select customername,restaurant,amount+deliveryfee as Total_payable from foodorders order by Total_payable desc limit 3;
 
 # question 3 - Calculate the total revenue, average order amount, maximum order amount and number of delivered orders from Pizza Hub or Spice Kitchen. Include delivery charges when calculating total revenue.

 select sum(amount+deliveryfee) as total_revenue, avg(amount),max(amount),count(*) from foodorders where (restaurant="Pizza hub" or restaurant="Spice kitchen") and status="Delivered";
 
 # question 4 -  Display orders whose restaurant name starts with 'P' or ends with 'Kitchen', whose rating is not NULL and whose delivery fee is greater than ₹30. Sort the results by rating in descending order and amount in ascending order.

 select * from foodorders where (restaurant like "P%" or restaurant like  "% Kitchen") and rating is not null and deliveryfee > 30 order by rating desc , amount asc ;
 
 # question 5 - Set the delivery fee to zero for delivered orders whose amount is greater than ₹1,000 and rating is greater than 4.5.
 
 update foodorders set deliveryfee=0 where amount > 1000 and rating > 4.5 ;
 
 # question 6 -  Delete orders whose status is Cancelled, rating is NULL and order amount is less than ₹1,000
 
 delete from foodorders where status="Cancelled" and rating is null and  amount < 1000;
 