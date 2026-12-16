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
SELECT b.title, a.first_name, a.last_name 
FROM books b
INNER JOIN authors a ON b.author_id = a.author_id;
-- 16) List each book title alongside its genre name.
SELECT b.title, g.name
FROM books b
INNER JOIN genres g ON b.genre_id = g.genre_id;
-- 17) Show every order's order id, order date, and the customer's full name.
SELECT o.order_id, o.order_date, c.first_name customer_first_name, c.last_name customer_last_name
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id;
-- 18) Show each order item's book title, quantity, and unit price.
SELECT b.title, oi.quantity, oi.unit_price
FROM order_items oi
INNER JOIN books b ON oi.book_id = b.book_id;
-- 19) List every author and how many books they have written. Authors with no books should
-- still appear, showing a count of 0.
SELECT a.author_id, a.first_name, a.last_name, COUNT(b.book_id) book_count
FROM authors a
RIGHT JOIN books b ON a.author_id = b.author_id
GROUP BY a.author_id;
-- 20) List every customer's full name and how many orders they have placed. Customers who
-- have never ordered should still appear, showing 0.
SELECT c.first_name, c.last_name, COUNT(o.order_id) order_count
FROM customers AS c
LEFT JOIN orders  o ON c.customer_id = o.customer_id
GROUP BY c.customer_id;
-- 21) For each book that has at least one review, show its title and its average rating
-- (rounded to 1 decimal place).
SELECT b.title, ROUND(AVG(r.rating), 1) AS average_rating
FROM books AS b
INNER JOIN reviews AS r ON b.book_id = r.book_id
GROUP BY b.book_id, b.title;
-- Tier 4 — Subqueries & Nested Questions
-- 22) Find all books priced above the average book price
SELECT title, price
FROM books
WHERE price > (SELECT AVG(price)FROM books);
-- 23)  Find all books that have never been ordered (they appear in books but never in
-- order_items). 
SELECT b.book_id, b.title
FROM books b
LEFT JOIN order_items oi ON b.book_id = oi.book_id
WHERE oi.book_id is NULL;
-- 24) Find all customers who have never placed an order.
SELECT c.customer_id, c.first_name, c.last_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
-- 25) Which book has the most total reviews? Show the title and the number of reviews
SELECT b.title, COUNT(r.review_id) review_count
FROM books b
INNER JOIN reviews r ON b.book_id = r.book_id
GROUP BY b.book_id, b.title
ORDER BY review_count DESC  
LIMIT 1;
-- Tier 5 — Stretch Challenges
-- 26) Which single book has sold the most total copies (sum of quantities across all orders)?
-- Show the title and the total copies sold.
SELECT b.title,SUM(oi.quantity) AS total_copies_sold
FROM books AS b
JOIN order_items oi ON oi.book_id = b.book_id
GROUP BY b.book_id, b.title
ORDER BY total_copies_sold DESC
LIMIT 1;
-- 27) Show the total revenue (quantity * unit_price) generated by each genre,
-- highest first
SELECT g.name genre,SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM genres g
JOIN books b ON b.genre_id = g.genre_id
JOIN order_items oi ON oi.book_id = b.book_id
GROUP BY g.genre_id, g.name
ORDER BY total_revenue DESC;
-- 28) Show each customer's full name and the total amount they have spent, highest
-- spender first. (Customers who never ordered can be left out or shown as 0 — your
-- choice; note which you did.)
SELECT c.first_name,c.last_name,SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY c.customer_id,c.first_name,c.last_name
ORDER BY total_spent DESC;
-- 29) Which author has the highest average review rating across all of their books?
SELECT a.first_name,a.last_name,AVG(r.rating) AS average_rating
FROM authors a
JOIN books b ON b.author_id = a.author_id
JOIN reviews r ON r.book_id = b.book_id
GROUP BY a.author_id, a.first_name, a.last_name
ORDER BY average_rating DESC
LIMIT 1;
-- 30) (Hard) For each genre, find the most expensive book in that genre — show the genre
-- name, the book title, and its price?
SELECT g.name AS genre,b.title,b.price
FROM genres g
JOIN books b ON b.genre_id = g.genre_id
WHERE b.price = (
    SELECT MAX(b2.price)
    FROM books AS b2
    WHERE b2.genre_id = g.genre_id
)
ORDER BY g.name;



