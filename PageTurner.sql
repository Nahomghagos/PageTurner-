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
