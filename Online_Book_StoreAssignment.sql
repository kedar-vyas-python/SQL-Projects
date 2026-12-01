use onlinebook_store_db;
show tables;
-- Q1 Retrieve all books in the “Fiction” genre. 
select * from Books where Genre = "Fiction";
 -- Q2 Find books published after the year 1950. 
 Select * From Books Where Published_Year > "1950";
 -- Q3. List all customers from Canada. 
 Select * From Customers Where Country = "Canada";
 -- Q4 Show orders placed in November 2023. 
 Select * From Orders Where Order_Date between "2023-11-01" and "2023-11-30";
 -- Q5 Retrieve the total stock of books available.
SELECT SUM(Stock) AS Total_Stock FROM Books;
-- Q6. Find the details of the most expensive book.
SELECT * FROM Books ORDER BY Price DESC LIMIT 1;
-- Q7. Show all customers who ordered more than 1 quantity of a book.
SELECT DISTINCT C.Customer_ID, C.Name FROM Customers C JOIN Orders O ON C.Customer_ID = O.Customer_ID WHERE O.Quantity > 1;
-- Q8. Retrieve all orders where the total amount exceeds $20.
SELECT * FROM Orders WHERE Total_Amount > 20;
-- Q9. List all distinct genres in the bookstore.
SELECT DISTINCT Genre FROM Books;
-- Q10. Find the book with the lowest stock available.
SELECT * FROM Books ORDER BY Stock ASC LIMIT 1;
-- Q11. Calculate the total revenue from all orders.
SELECT SUM(Total_Amount) AS Total_Revenue FROM Orders;
-- Q12. Retrieve the total number of books sold for each genre.
SELECT B.Genre, SUM(O.Quantity) AS Total_Books_Sold FROM Books B JOIN Orders O ON B.Book_ID = O.Book_ID GROUP BY B.Genre ORDER BY Total_Books_Sold DESC;
-- Q13. Find the average price of books in the Fantasy genre.
SELECT AVG(Price) AS Average_Fantasy_Price FROM Books WHERE Genre = 'Fantasy';
-- Q14. List customers who have placed at least 2 orders.
SELECT C.Customer_ID, C.Name, COUNT(O.Order_ID) AS Total_Orders FROM Customers C JOIN Orders O ON C.Customer_ID = O.Customer_ID GROUP BY C.Customer_ID, C.Name HAVING COUNT(O.Order_ID) >= 2 ORDER BY Total_Orders DESC;
-- Q15. Find the most frequently ordered book.
SELECT B.Book_ID, B.Title, SUM(O.Quantity) AS Total_Quantity_Sold FROM Books B JOIN Orders O ON B.Book_ID = O.Book_ID GROUP BY B.Book_ID, B.Title 
ORDER BY Total_Quantity_Sold DESC LIMIT 1;
-- Q16. Show the top 3 most expensive books of the Fantasy genre.
SELECT Book_ID, Title, Author, Price FROM Books WHERE Genre = 'Fantasy' ORDER BY Price DESC LIMIT 3;
-- Q17. Retrieve the total quantity of books sold by each author.
SELECT B.Author, SUM(O.Quantity) AS Total_Books_Sold FROM Books B JOIN Orders O ON B.Book_ID = O.Book_ID GROUP BY B.Author ORDER BY Total_Books_Sold DESC;	
-- Q18. List the cities of customers who spent over $30.
SELECT C.City, C.Customer_ID, C.Name, SUM(O.Total_Amount) AS Total_Spending FROM Customers C JOIN Orders O ON C.Customer_ID = O.Customer_ID 
GROUP BY C.City, C.Customer_ID, C.Name HAVING SUM(O.Total_Amount) > 30 ORDER BY Total_Spending DESC;
-- Q19. Find the customer who spent the most on orders.
SELECT C.Customer_ID, C.Name, SUM(O.Total_Amount) AS Total_Spending FROM Customers C
JOIN Orders O ON C.Customer_ID = O.Customer_ID GROUP BY C.Customer_ID, C.Name ORDER BY Total_Spending DESC LIMIT 1;
-- Q20. Calculate the stock remaining after fulfilling all orders.
SELECT B.Book_ID, B.Title, B.Stock AS Original_Stock, COALESCE(SUM(O.Quantity), 0) AS Total_Sold, B.Stock - COALESCE(SUM(O.Quantity), 0) AS Remaining_Stock
FROM Books B LEFT JOIN Orders O ON B.Book_ID = O.Book_ID GROUP BY B.Book_ID, B.Title, B.Stock ORDER BY Remaining_Stock ASC;