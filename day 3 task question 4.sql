CREATE TABLE MovieBookings (
    BookingID INT PRIMARY KEY,
    MovieName VARCHAR(50),
    Genre VARCHAR(30),
    Tickets INT,
    TicketPrice INT,
    PaymentMode VARCHAR(20),
    Status VARCHAR(20),
    Rating DECIMAL(2,1) NULL
);

INSERT INTO MovieBookings VALUES
(401, 'Leo', 'Action', 4, 250, 'UPI', 'Confirmed', 4.5),
(402, 'Jailer', 'Action', 2, 300, 'Card', 'Confirmed', 4.7),
(403, 'Good Night', 'Comedy', 3, 180, 'Cash', 'Cancelled', NULL),
(404, 'Vikram', 'Action', 5, 280, 'UPI', 'Confirmed', 4.9),
(405, 'Love Today', 'Romance', 2, 200, 'UPI', 'Pending', NULL),
(406, 'Doctor', 'Comedy', 6, 220, 'Card', 'Confirmed', 4.3),
(407, 'Master', 'Action', 1, 250, 'Cash', 'Confirmed', 4.1),
(408, 'Dada', 'Romance', 4, 190, 'Card', 'Pending', NULL),
(409, 'Don', 'Comedy', 3, 210, 'UPI', 'Confirmed', 4.2),
(410, 'Kaithi', 'Thriller', 5, 260, 'UPI', 'Confirmed', 4.8);

# question 1 -  Display confirmed bookings belonging to Action or Thriller genres where the number of tickets is between 2 and 5, ticket price is greater than ₹200 and payment mode is not Cash.

 select * from moviebookings where status="Confirmed" and (Genre="Action" or Genre="Thriller") and tickets between 2 and 5 and ticketprice > 200 and paymentmode!="Cash";
 
 # question 2 - Display MovieName, Tickets, TicketPrice and total booking amount using the alias Total_Amount. Retrieve the top three confirmed bookings with the highest total booking amount.
 
  select moviename,tickets,ticketprice, ticketprice*tickets as Total_Amount from moviebookings  where status="Confirmed" order by Total_amount desc limit 3;
  
  # question 3 - Calculate the total number of tickets sold, total booking revenue, average ticket price, minimum ticket price and maximum ticket price for confirmed bookings made through UPI or Card.
  
  select sum(tickets),sum(ticketprice),avg(ticketprice),min(ticketprice),max(ticketprice) from moviebookings group by status,paymentmode having status="Confirmed" and paymentmode="Upi" or paymentmode="Card";
  
  # question 4 -  Display movies whose names contain the letter 'a' or have exactly three characters, whose ratings are not NULL and whose genre is not Romance. Sort the results by rating in descending order.
  
  SELECT *
FROM MovieBookings
WHERE (MovieName LIKE '%a%' OR MovieName LIKE '___')
AND Rating IS NOT NULL
AND Genre != 'Romance'
ORDER BY Rating DESC;

# question 5 - Reduce the ticket price by 20% for confirmed bookings with at least four tickets, provided the payment mode is UPI and the rating is above 4.5

UPDATE MovieBookings
SET TicketPrice = TicketPrice * 0.80
WHERE Status = 'Confirmed'
AND Tickets >= 4
AND PaymentMode = 'UPI'
AND Rating > 4.5;

# question 6 - Insert a new booking with the following details. Then display all pending bookings whose total booking amount exceeds ₹500.

INSERT INTO MovieBookings VALUES
(411, 'Amaran', 'Action', 3, 280, 'UPI', 'Pending', NULL);

SELECT *, Tickets * TicketPrice AS Total_Amount
FROM MovieBookings
WHERE Status = 'Pending'
AND (Tickets * TicketPrice) > 500;