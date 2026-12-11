USE bookstore;
-- 1) . List every book's title and price, with the most expensive first.0
SELECT title , price
FROM books
ORDER BY price DESC;
-- 2) Show the titles and publication years of all books published after the year 2000.
SELECT title, publication_Year
FROM books 
WHERE Publication_Year > 2000;
-- 3) List the full details of all customers from the USA.
SELECT * FROM customers
WHERE country = 'USA';
-- 4) The marketing team wants to know which countries we have customers in. List each
-- country only once.
SELECT DISTINCT country 
FROM customers;
-- 5) Show the 5 cheapest books (title and price).
SELECT b1.title, b1.price
FROM books AS b1
WHERE (SELECT COUNT(*)
 FROM books AS b2
WHERE b2.price < b1.price) < 5
ORDER BY b1.price ASC;
-- 6) Find every book whose title contains the word "Foundation"
SELECT *
FROM books
WHERE title = 'Foundation';
-- 7) List all books that are out of stock (stock quantity of 0).
SELECT *
FROM books
WHERE stock_Quantity = 0;
-- Tier 2 — Summarizing Data
-- 8) How many books does the store carry in total?
SELECT COUNT(*) total_books
FROM books;
-- 9) What is the average price of a book? (Round it to 2 decimal places.
SELECT ROUND(AVG(price), 2) average_price
FROM books;
-- 10) What are the highest and lowest book prices in the store?
SELECT MAX(price) highest_price, MIN(price) lowest_price
FROM books;
-- 11)  How many books belong to each genre? Show the genre_id and the count. (Stretch
-- the moment you're comfortable: show the genre name instead of its id — that needs a
-- join, which is Tier 3.)
SELECT genre_id,COUNT(*) book_count
FROM books
GROUP BY genre_id;
-- 12 ) What is the total stock quantity held in each genre?
SELECT genre_id, SUM(stock_quantity) total_stock_quantity
FROM books
GROUP BY genre_id;
-- 13) List only the genres that contain more than 3 books.
SELECT genre_id, COUNT(*) AS book_count
FROM books
GROUP BY genre_id
HAVING COUNT(*) > 3;
-- 14)  For each order status (Completed, Shipped, etc.), count how many orders have it
SELECT status, COUNT(*) order_count
FROM orders
GROUP BY status;
-- Tier 3 — Combining Tables with JOIN
-- 15) List each book title alongside its author's full name (first and last name).
--


