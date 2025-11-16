CREATE DATABASE OnlineBookstore;

-- createe tables 

DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
  Book_ID SERIAL PRIMARY KEY,
  Title VARCHAR(100),
  Author VARCHAR(100),
  Genre VARCHAR(50),
  Published_Year INT,
  Price NUMERIC(10,2),
  Stock INT 
);
DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers (
  Customer_ID SERIAL PRIMARY KEY,
  Name VARCHAR(100),
  Email VARCHAR(100),
  Phone VARCHAR(15),
  City VARCHAR(50),
  Country VARCHAR(150)
);
DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders (
  Order_ID SERIAL PRIMARY KEY,
  Customer_ID INT REFERENCES Customers(Customer_ID),
  Book_ID INT REFERENCES Books(Book_ID),
  Order_Date DATE,
  Quantity INT,
  Total_Amount NUMERIC(10,2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

--- import data into table
COPY Books(Book_ID,Title,Author,Genre,Published_Year,Price,Stock)
FROM 'C:\Desktop\study\sql\sql project\Books.csv'
CSV HEADER;

COPY Customers(Customer_ID,Name,Email,Phone,City,Country)
FROM 'C:\Desktop\study\sql\sql project\Customers.csv'
CSV HEADER;

COPY Orders(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount)
FROM 'C:\Desktop\study\sql\sql project\Orders.csv'
CSV HEADER;

-- 1) Retrieve all books in the "Fiction" genre:

SELECT *
FROM Books
WHERE Genre = 'Fiction';

-- 2) Find books published after the year 1950:

SELECT * 
FROM Books
WHERE Published_year > 1950;

-- 3) List all customers from the Canada:

SELECT *
FROM Customers
WHERE Country = 'Canada';

-- 4) Show orders placed in November 2023:

SELECT * 
FROM Orders
WHERE Order_date BETWEEN '2023-11-01' AND '2023-11-30';

-- 5) Retrieve the total stock of books available:

SELECT SUM(Stock) AS Total_Stock
FROM Books;

-- 6) Find the details of the most expensive book:

SELECT MAX(price) AS MOST_EXPENSIVE_BOOK
FROM Books;

SELECT * 
FROM Books
ORDER BY Price DESC
LIMIT 3;

-- 7) Show all customers who ordered more than 1 quantity of a book:
SELECT * 
FROM Orders
WHERE Quantity>1;

-- 8) Retrieve all orders where the total amount exceeds $20:

SELECT * 
FROM Orders
WHERE Total_Amount > 20;

-- 9) List all genres available in the Books table:

SELECT DISTINCT Genre
FROM Books;

-- 10) Find the book with the lowest stock:

SELECT * 
FROM Books
ORDER BY Stock
LIMIT 1;

-- 11) Calculate the total revenue generated from all orders:

SELECT SUM(Total_Amount) AS Revenue
FROM Orders;


-- Advance Questions : 

-- 1) Retrieve the total number of books sold for each genre:

-- this is my logic 
SELECT Books.Genre, SUM(Orders.Quantity) AS Total_Book_Sold
FROM Books 
JOIN Orders
ON Books.Book_ID = Orders.Book_ID
GROUP BY Genre;

--this is satish dhawle logic 

SELECT b.Genre, SUM(o.Quantity) AS Total_Books_sold
FROM Orders o
JOIN Books b ON o.book_id = b.book_id
GROUP BY b.Genre;


-- 2) Find the average price of books in the "Fantasy" genre:

SELECT AVG(Price) AS Avarage_price
FROM Books
WHERE Genre = 'Fantasy';

-- 3) List customers who have placed at least 2 orders:

SELECT O.Customer_ID, C.Name, COUNT(O.Order_ID) AS Order_Count
FROM Orders O
JOIN Customers C
ON O.Customer_ID=C.Customer_ID
GROUP BY O.Customer_ID, C.Name
HAVING COUNT(O.Order_ID) >=2;


-- 4) Find the most frequently ordered book:

SELECT O.Book_ID, B.Title, COUNT(O.Order_ID) AS Order_Count 
FROM Orders O
JOIN Books B
ON O.book_ID = B.Book_ID
GROUP BY O.Book_ID,B.Title
ORDER BY Order_Count DESC
LIMIT 1;


-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :

SELECT *
FROM Books
WHERE Genre = 'Fantasy'
ORDER BY Price DESC
LIMIT 3;

-- 6) Retrieve the total quantity of books sold by each author:

SELECT B.Author, SUM(O.Order_ID) AS Total_Book_Sold
FROM Books B
JOIN Orders O
ON B.Book_ID=O.Book_ID
GROUP BY B.Author;

-- 7) List the cities where customers who spent over $30 are located:

SELECT DISTINCT C.City, O.Total_Amount
FROM Customers C
JOIN Orders O
ON C.Customer_ID=O.Customer_ID
WHERE O.Total_Amount >30;

-- 8) Find the customer who spent the most on orders:

SELECT C.Customer_ID,C.Name,SUM(O.Total_Amount) AS Total_Spent
FROM Customers C
JOIN Orders O
ON C.Customer_ID=O.Customer_ID
GROUP BY C.Customer_ID,C.Name
ORDER BY Total_Spent DESC
LIMIT 1;


--9) Calculate the stock remaining after fulfilling all orders:

SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) AS Order_quantity,b.stock- COALESCE(SUM(o.quantity),0) AS Remaining_Quantity
FROM books b
LEFT JOIN orders o
ON b.book_id=o.book_id
GROUP BY b.book_id 
ORDER BY b.book_id;
