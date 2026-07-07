\c onlinebookstore;

--create table.
DROP TABLE IF EXISTS Books;
CREATE TABLE Books(
Book_ID SERIAL PRIMARY KEY,
Title VARCHAR(100),
Author VARCHAR (100),
Genre VARCHAR (50),
Published_Year INT,
Price NUMERIC (10,2),
Stocks INT
);

DROP TABLE IF EXISTS customers;
CREATE TABLE customers(
Customer_ID SERIAL PRIMARY KEY,
Name VARCHAR(100),
Email VARCHAR(100),
Phone VARCHAR (15),
City VARCHAR (50),
Counrty VARCHAR (150)
);

CREATE TABLE orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,++
    Total_Amount NUMERIC(10,2)
);

SELECT * FROM Books;
SELECT * FROM customers;
SELECT* FROM orders;

---Import Data into Books Table

COPY
Customers (Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
FROM C‪:/Users/Anisha/Desktop/Books.csv
DELIMITER ','
CSV HEADER
);

COPY
Customers(Customer_ID, Name, Email, Phone, City, Counrty)
FROM '‪C:\Users\Anisha\Desktop\Customers.csv'
DELIMITER','
CSV HEADER;

---1) Retrieve all books in the "fiction" genre:

SELECT* FROM Books
WHERE GENRE='Fiction';

---2) Finds Books published after the year 1950

SELECT* FROM Books
WHERE published_year>1950;

---List all customers from canada
SELECT* FROM Customers
WHERE Counrty = 'Canada';

----show orders placed in november 2023

SELECT* FROM orders
WHERE order_date BETWEEN'2023-11-10' AND '2023-11-30'; 

-----Retrieve total stocks of books available
SELECT SUM(Stocks) AS Total_stock
FROM Books;

----Find the details of the most expensive book

select* FROM Books ORDER BY Price DESC 
LIMIT 1;

----Show all customers who ordered more books
SELECT* FROM Orders
WHERE quantity>1;

----List all genres
SELECT DISTINCT genre FROM Books;

---ADVANCE QUESTIONS

---1) Retrieve the total number of books sold for each genre;

SELECT* FROM Orders;

SELECT b.Genre,SUM( o.quantity ) AS Total_Books_sold
FROM Orders o
JOIN Books b ON o.book_id=b.book_id
GROUP BY b.Genre;

----Find the averge price of books in 'fantasy'genre;

SELECT AVG(PRICE)AS Averge_Price
FROM Books
WHERE Genre='Fantasy';

--List customers who have placed atleast two orders
SELECT Customer_id, COUNT (Order_id)AS ORDER_COUNT
FROM Orders
GROUP BY customer_id
HAVING COUNT(Order_id)>=2;

---Find frequently ordered book
SELECT Book_id, COUNT(Order_id)as order_count
FROM orders
GROUP BY Book_id
ORDER BY ORDER_COUNT DESC ;

--Show top 3 most expensive books of'fantasy' genre

SELECT*FROM Books
WHERE genre='Fantasy'
ORDER BY price DESC LIMIT 3;

--RETRIEVE THE TOTAL QUANTITY OF BOOKS SOLD BY EACH AUTHOR

SELECT b.author, SUM(o.quantity) AS Total_Books_Sold
FROM orders o
JOIN books b
ON o.book_id = b.book_id
GROUP BY b.author;

--list the cities where customers who spent over 30 $ ar located
SELECT DISTINCT c.city, total_amount
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
WHERE O.total_amount>30;

--Find the customer who spent the most on orders
SELECT c.customer_id, c.name, SUM(o.total_amount)AS Total_spent
FROM orders o
JOIN Customers c ON o.customer_id=c.customer_id
GROUP BY c.customer_id,c.name
ORDER BY Total_spent DESC;

---calculate the stock remaning after fulfulling the orders
SELECT
    b.book_id,
    b.title,
    b.stocks,
    COALESCE(SUM(o.quantity), 0) AS order_quantity
FROM books b
LEFT JOIN orders o
    ON b.book_id = o.book_id
GROUP BY
    b.book_id,
    b.title,
    b.stocks;
