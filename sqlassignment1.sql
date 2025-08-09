
/* Create a table called employees with the following structure?
: emp_id (integer, should not be NULL and should be a primary key)Q
: emp_name (text, should not be NULL)Q
: age (integer, should have a check constraint to ensure the age is at least 18)Q
: email (text, should be unique for each employee)Q
: salary (decimal, with a default value of 30,000).
Write the SQL query to create the above table with all constraints.*/

use pw;

CREATE TABLE employees (
    emp_id INTEGER NOT NULL PRIMARY KEY,
    emp_name CHAR(50) NOT NULL,
    age INTEGER CHECK (age >= 18),
    email VARCHAR(255) UNIQUE,
    salary DECIMAL(10,2) DEFAULT 30000
);

/*2.Purpose of Constraints in Databases

Constraints are rules applied to table columns to enforce valid data entry and maintain data integrity. They ensure that critical conditions—like uniqueness, relationships, and valid ranges—are not violated.
For example:
PRIMARY KEY ensures each row has a unique, non-null identifier.
FOREIGN KEY maintains referential integrity between related tables.
CHECK enforces a condition e.g., age >= 18.
Constraints reduce bugs, prevent corruption, and support reliable querying in real-world systems like your crypto datasets.*/

/*3.Why Use NOT NULL and Can Primary Key Be NULL?

The NOT NULL constraint is applied when a column must always have a value.
 Without it, critical fields might be left empty, leading to logical errors.
A PRIMARY KEY can never contain NULL values because it's meant to uniquely identify each record. 
NULL means “unknown,” and you can’t uniquely identify a row with unknown data. 
So, both uniqueness and non-null are mandatory for primary keys.
*/

/*4.Steps to Add or Remove Constraints (SQL)

In SQL, constraints are rules that enforce data integrity. 
When you need to change these rules on an existing table you use the ALTER TABLE command. 
This avoids dropping or recreating the table and allows flexible updates.
To add a constraint:
Use ALTER TABLE table_name ADD CONSTRAINT constraint_name constraint_type.
This is used when you want to impose a new rule, like a CHECK, UNIQUE, or FOREIGN KEY.
To remove a constraint: Use ALTER TABLE table_name DROP CONSTRAINT constraint_name.
This is useful when an old rule is no longer needed or causes conflicts.*/




/* 5. Explain the consequences of attempting to insert, update, or delete data in a way that violates constraints. Provide an example of an error message that might occur when violating a constraint.

When you try to insert, update, or delete data that violates a constraint (like PRIMARY KEY, FOREIGN KEY, UNIQUE, or CHECK), the database will reject the operation to maintain data integrity. This helps prevent duplicate entries, missing relationships, or invalid values.

For example, trying to insert a duplicate primary key:

INSERT INTO actor (actor_id, first_name, last_name) VALUES (1, 'Tom', 'Hanks');
If actor_id 1 already exists, you'll get:
Error Code: 1062. Duplicate entry '1' for key 'PRIMARY'
This ensures your data stays clean, consistent, and logically accurate.*/

/*6. You created a products table without constraints as follows:
CREATE TABLE products ( product_id INT, product_name VARCHAR(50), price DECIMAL(10, 2));
Now, you realise that?
: The product_id should be a primary keyQ
: The price should have a default value of 50.00 */

CREATE TABLE products (
    product_id INT,
    product_name VARCHAR(50),
    price DECIMAL(10, 2));
ALTER TABLE products ADD PRIMARY KEY (product_id);
ALTER TABLE products ALTER COLUMN price SET DEFAULT 50.00;

-- 7.Write a query to fetch the student_name and class_name for each student using an INNER JOIN.

CREATE TABLE Students (
    student_id INT PRIMARY KEY, student_name VARCHAR(50), class_id INT );

INSERT INTO Students (student_id, student_name, class_id) VALUES
(1, 'Alice', 101), (2, 'Bob', 102), (3, 'Charlie', 101);

CREATE TABLE Classes ( class_id INT PRIMARY KEY, class_name VARCHAR(50) );

INSERT INTO Classes (class_id, class_name) VALUES (101, 'Math'), (102, 'Science'), (103, 'History');

SELECT  Students.student_name, Classes.class_name
FROM Students
INNER JOIN Classes ON Students.class_id = Classes.class_id;

/* 8.Write a query that shows all order_id, customer_name, and product_name, ensuring that all products are
listed even if they are not associated with an order */

CREATE TABLE Orders (order_id INT,order_date DATE,customer_id INT);

CREATE TABLE Customers (customer_id INT,customer_name VARCHAR(50));
CREATE TABLE Products (product_id INT,product_name VARCHAR(50),order_id INT );
-- Insert data
INSERT INTO Orders VALUES (1, '2024-01-01', 101), (2, '2024-01-03', 102);
INSERT INTO Customers VALUES (101, 'Alice'),(102, 'Bob');
INSERT INTO Products VALUES(1, 'Laptop', 1), (2, 'Phone', NULL);
-- Query: INNER JOIN + LEFT JOIN
SELECT o.order_id,c.customer_name,p.product_name
FROM Products p
LEFT JOIN  Orders o ON p.order_id = o.order_id
LEFT JOIN  Customers c ON o.customer_id = c.customer_id;
    
-- 9.Write a query to find the total sales amount for each product using an INNER JOIN and the SUM() function.
CREATE TABLE Products (product_id INT,product_name VARCHAR(50));

CREATE TABLE Sales (sale_id INT,product_id INT,amount INT);
-- Insert data
INSERT INTO Products VALUES(101, 'Laptop'),(102, 'Phone');
INSERT INTO Sales VALUES(1, 101, 500),(2, 102, 300),(3, 101, 700);
-- Query to get total sales
SELECT p.product_name,
    SUM(s.amount) AS total_sales
FROM Sales s
INNER JOIN Products p ON s.product_id = p.product_id
GROUP BY p.product_name;

-- 10.Write a query to display the order_id, customer_name, and the quantity of products ordered by each customer using an INNER JOIN between all three tables.

CREATE TABLE Order_Details (order_id INT,product_id INT,quantity INT);
INSERT INTO Customers VALUES (1, 'Alice'),(2, 'Bob');
INSERT INTO Order_Details VALUES (1, 101, 2),(1, 102, 1),(2, 101, 3);
-- Query: INNER JOIN across all three tables
SELECT o.order_id,c.customer_name,od.quantity
FROM Order_Details od
INNER JOIN Orders o ON od.order_id = o.order_id
INNER JOIN Customers c ON o.customer_id = c.customer_id;
    
-- SQL Commands

USE mavenmovies;
/*1.Identifying Primary and Foreign Keys
In relational database design, primary keys and foreign keys are essential 
for maintaining the structure, consistency, and relationships of data across 
multiple tables.

Primary Keys
A primary key is a column (or set of columns) that uniquely identifies each record in a table. 
It must be unique and not null, ensuring that no two rows in the table have the same primary key value. 
This constraint enforces the identity of each row and is used to reference rows from other tables.
In the MavenMovies database:
The actor table uses actor_id as its primary key.
The customer table uses customer_id as its primary key.
The film table uses film_id as its primary key.
The rental table uses rental_id to uniquely identify each rental transaction.
These keys allow precise data access and efficient indexing, which is crucial for query performance and referential use.

Foreign Keys
A foreign key is a column in one table that references the primary key of another table. It is used to establish and enforce a relationship between the two tables, ensuring referential integrity. 
This means that a value in a foreign key column must match an existing value in the referenced primary key column, or be NULL.
In MavenMovies:
The customer table has address_id as a foreign key referencing address.address_id, linking customers to their addresses.
The rental table has customer_id as a foreign key referencing customer.customer_id, identifying who made each rental.
The inventory table includes film_id as a foreign key referencing film.film_id, indicating which movie copy is being rented.

This mechanism ensures that all relationships between entities remain valid and consistent.

Difference Between Primary Key and Foreign Key
While both keys are essential to database design, their purposes differ:
A primary key uniquely identifies records within its own table. It enforces entity integrity, ensuring that no duplicate or null values exist in the identifier column.
A foreign key, on the other hand, links records across tables. It enforces referential integrity, making sure that relationships are valid and that referenced records actually exist*/

-- 2- List all details of actors
SELECT * FROM actor;

-- 3 -List all customer information from DB.
SELECT * FROM customer;

-- 4 -List different countries.
SELECT DISTINCT country FROM country;

-- 5 -Display all active customers.
SELECT * FROM customer
WHERE active = 1;

-- 6 -List of all rental IDs for customer with ID 1.
SELECT rental_id FROM rental
WHERE customer_id = 1;

-- 7 - Display all the films whose rental duration is greater than 5 .
SELECT * FROM film
WHERE rental_duration > 5;

-- 8 - List the total number of films whose replacement cost is greater than $15 and less than $20.
SELECT COUNT(*) AS total_films
FROM film
WHERE replacement_cost > 15 AND replacement_cost < 20;


-- 9 - Display the count of unique first names of actors.
SELECT COUNT(DISTINCT first_name) AS unique_first_names
FROM actor;

-- 10- Display the first 10 records from the customer table .
SELECT * FROM customer
LIMIT 10;

-- 11 - Display the first 3 records from the customer table whose first name starts with ‘b’.
SELECT * FROM customer
WHERE first_name LIKE 'b%' LIMIT 3;

-- 12 -Display the names of the first 5 movies which are rated as ‘G’.
SELECT title
FROM film
WHERE rating = 'G' LIMIT 5;

-- 13-Find all customers whose first name starts with "a".
SELECT * FROM customer
WHERE first_name LIKE 'a%';

-- 14- Find all customers whose first name ends with "a".
SELECT * FROM customer
WHERE first_name LIKE '%a';

-- 15- Display the list of first 4 cities which start and end with ‘a’ .
SELECT * FROM city
WHERE city LIKE 'a%a'LIMIT 4;

-- 16- Find all customers whose first name have "NI" in any position.
SELECT * FROM customer
WHERE first_name LIKE '%NI%';

-- 17- Find all customers whose first name have "r" in the second position .
SELECT * FROM customer
WHERE first_name LIKE '_r%';

-- 18 - Find all customers whose first name starts with "a" and are at least 5 characters in length.
SELECT * FROM customer
WHERE first_name LIKE 'a%' AND LENGTH(first_name) >= 5;

-- 19- Find all customers whose first name starts with "a" and ends with "o".
SELECT * FROM customer
WHERE first_name LIKE 'a%o';

-- 20 - Get the films with pg and pg-13 rating using IN operator.
SELECT * FROM film
WHERE rating IN ('PG', 'PG-13');

-- 21 - Get the films with length between 50 to 100 using between operator.
SELECT * FROM film
WHERE length BETWEEN 50 AND 100;

-- 22 - Get the top 50 actors using limit operator.
SELECT * FROM actor
LIMIT 50;


-- 23 - Get the distinct film ids from inventory table.
USE mavenmovies;
SELECT DISTINCT film_id FROM inventory;



use sakila;
-- Functions

-- Basic Aggregate Functions:

-- Question 1:
SELECT COUNT(*) AS total_rentals
FROM rental;

-- Question 2 :
SELECT AVG(rental_duration) AS average_rental_duration
FROM film;

-- Question 3 :
SELECT UPPER(first_name) AS first_name_upper, UPPER(last_name) AS last_name_upper
FROM customer;

-- Question 4:
SELECT rental_id, MONTH(rental_date) AS rental_month
FROM rental;

-- Question 5:
SELECT s.store_id, SUM(p.amount) AS total_revenue
FROM payment p
JOIN staff s ON p.staff_id = s.staff_id
GROUP BY s.store_id;

-- Question 6:
SELECT c.name AS category_name, COUNT(r.rental_id) AS total_rentals
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
GROUP BY c.name;

-- Question 7:
SELECT l.name AS language, AVG(f.rental_rate) AS avg_rental_rate
FROM film f
JOIN language l ON f.language_id = l.language_id
GROUP BY l.name;

-- Question 8:
SELECT f.title, c.first_name, c.last_name
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN customer c ON r.customer_id = c.customer_id;

-- Joins:

-- Question 9:
SELECT f.title, c.first_name, c.last_name
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN customer c ON r.customer_id = c.customer_id;

-- Question 10:
SELECT a.first_name, a.last_name
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
JOIN film f ON fa.film_id = f.film_id
WHERE f.title = 'Gone with the Wind';

-- Question 11:
SELECT c.first_name, c.last_name, SUM(p.amount) AS total_spent
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id;

-- Question 12:
SELECT c.first_name, c.last_name, f.title
FROM customer c
JOIN address a ON c.address_id = a.address_id
JOIN city ci ON a.city_id = ci.city_id
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
WHERE ci.city = 'London';


-- Question 13:
SELECT f.title, COUNT(r.rental_id) AS rental_count
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY f.film_id
ORDER BY rental_count DESC
LIMIT 5;

-- Question 14:
SELECT customer_id
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN store s ON i.store_id = s.store_id
GROUP BY customer_id
HAVING COUNT(DISTINCT s.store_id) = 2;

-- Windows Function:
-- 1. Rank customers by total amount spent

SELECT c.customer_id,c.first_name,c.last_name,
  SUM(p.amount) AS total_spent,
  RANK() OVER (ORDER BY SUM(p.amount) DESC) AS rank_position
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id;

-- 2. Cumulative revenue by film over time

SELECT f.title,r.rental_date,
  SUM(p.amount) OVER (PARTITION BY f.film_id ORDER BY r.rental_date) AS cumulative_revenue
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
JOIN payment p ON r.rental_id = p.rental_id;


-- 3. Average rental duration per film, grouped by similar lengths

SELECT 
  f.length,
  AVG(f.rental_duration) AS avg_duration
FROM film f
GROUP BY f.length;


-- 4. Top 3 films in each category by rental count

SELECT 
  c.name AS category_name,
  f.title,
  COUNT(r.rental_id) AS rental_count,
  RANK() OVER (PARTITION BY c.category_id ORDER BY COUNT(r.rental_id) DESC) AS rank_in_category
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
GROUP BY c.category_id, f.film_id
HAVING rank_in_category <= 3;


-- 5. Difference between each customer's rentals and average rentals

SELECT 
  customer_id,
  COUNT(*) AS total_rentals,
  (COUNT(*) - (SELECT AVG(cnt) FROM (
      SELECT COUNT(*) AS cnt FROM rental GROUP BY customer_id
  ) AS avg_table)) AS rental_diff
FROM rental
GROUP BY customer_id;


-- 6. Monthly revenue trend

SELECT 
  DATE_FORMAT(payment_date, '%Y-%m') AS month,
  SUM(amount) AS monthly_revenue
FROM payment
GROUP BY month
ORDER BY month;


-- 7. Customers in the top 20% spending group

SELECT customer_id, total_spent
FROM (
    SELECT 
      customer_id,
      SUM(amount) AS total_spent,
      NTILE(5) OVER (ORDER BY SUM(amount) DESC) AS spending_group
    FROM payment
    GROUP BY customer_id
) AS spending_ranked
WHERE spending_group = 1;


-- 8. Running total of rentals per category ordered by count

SELECT c.name AS category_name,
  COUNT(r.rental_id) AS total_rentals,
  SUM(COUNT(r.rental_id)) OVER (ORDER BY COUNT(r.rental_id)) AS running_total
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
GROUP BY c.name;


-- 9. Films rented less than the average rental count of their category

SELECT f.title, c.name AS category_name, COUNT(r.rental_id) AS film_rentals
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
GROUP BY f.film_id, c.category_id
HAVING film_rentals < (
    SELECT AVG(rental_count)
    FROM (
        SELECT COUNT(r.rental_id) AS rental_count
        FROM rental r
        JOIN inventory i ON r.inventory_id = i.inventory_id
        JOIN film f ON i.film_id = f.film_id
        JOIN film_category fc ON f.film_id = fc.film_id
        WHERE fc.category_id = c.category_id
        GROUP BY f.film_id
    ) AS category_avg
);


-- 10. Top 5 months with highest revenue

SELECT  DATE_FORMAT(payment_date, '%Y-%m') AS month,
  SUM(amount) AS total_revenue
FROM payment
GROUP BY month
ORDER BY total_revenue DESC
LIMIT 5;




-- 1. Rank the customers based on the total amount they've spent on rentals.

SELECT customer_id, 
       CONCAT(first_name, ' ', last_name) AS customer_name,
       SUM(amount) AS total_spent,
       RANK() OVER (ORDER BY SUM(amount) DESC) AS spending_rank
FROM payment
JOIN customer USING (customer_id)
GROUP BY customer_id;

-- 2. Calculate the cumulative revenue generated by each film over time.
SELECT f.title,
       r.rental_date,
       SUM(p.amount) OVER (
         PARTITION BY f.film_id 
         ORDER BY r.rental_date
       ) AS cumulative_revenue
FROM payment p
JOIN rental r ON p.rental_id = r.rental_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id;

-- 3. Determine the average rental duration for each film, grouped by similar lengths.

SELECT length AS film_length_group,
       AVG(rental_duration) AS avg_rental_duration
FROM film
GROUP BY length;

-- 4. Identify the top 3 films in each category based on their rental counts.

WITH FilmCategoryRentals AS (
  SELECT c.name AS category_name,
         f.title,
         COUNT(r.rental_id) AS rental_count,
         RANK() OVER (PARTITION BY c.name ORDER BY COUNT(r.rental_id) DESC) AS film_rank
  FROM film f
  JOIN film_category fc ON f.film_id = fc.film_id
  JOIN category c ON fc.category_id = c.category_id
  JOIN inventory i ON f.film_id = i.film_id
  JOIN rental r ON i.inventory_id = r.inventory_id
  GROUP BY c.name, f.title
)
SELECT * FROM FilmCategoryRentals
WHERE film_rank <= 3;

-- 5. CTE Basics:

WITH ActorFilmCount AS (
  SELECT a.actor_id, CONCAT(a.first_name, ' ', a.last_name) AS actor_name,
         COUNT(fa.film_id) AS film_count
  FROM actor a
  JOIN film_actor fa ON a.actor_id = fa.actor_id
  GROUP BY a.actor_id
)
SELECT * FROM ActorFilmCount;

-- 6. CTE with Joins:

WITH FilmLanguage AS (
  SELECT f.title, l.name AS language_name, f.rental_rate
  FROM film f
  JOIN language l ON f.language_id = l.language_id
)
SELECT * FROM FilmLanguage;

-- 7.CTE for Aggregation:

WITH CustomerRevenue AS (
  SELECT customer_id, SUM(amount) AS total_revenue
  FROM payment
  GROUP BY customer_id
)
SELECT * FROM CustomerRevenue;

-- 8.CTE with Window Functions:

WITH FilmRank AS (
  SELECT title, rental_duration,
         RANK() OVER (ORDER BY rental_duration DESC) AS duration_rank
  FROM film
)
SELECT * FROM FilmRank;

-- 9.CTE and Filtering:
WITH FrequentRenters AS (
  SELECT customer_id, COUNT(*) AS rental_count
  FROM rental
  GROUP BY customer_id
  HAVING COUNT(*) > 2
)
SELECT fr.customer_id, c.first_name, c.last_name, fr.rental_count
FROM FrequentRenters fr
JOIN customer c ON fr.customer_id = c.customer_id;

-- 10.CTE for Date Calculations:
WITH MonthlyRentals AS (
  SELECT 
    DATE_FORMAT(rental_date, '%Y-%m') AS rental_month,
    COUNT(*) AS total_rentals
  FROM rental
  GROUP BY rental_month
)
SELECT * FROM MonthlyRentals
ORDER BY rental_month;

-- 11. CTE and Self-Join:
WITH ActorPairs AS (
  SELECT 
    fa1.film_id,
    fa1.actor_id AS actor1_id,
    fa2.actor_id AS actor2_id
  FROM film_actor fa1
  JOIN film_actor fa2 
    ON fa1.film_id = fa2.film_id 
   AND fa1.actor_id < fa2.actor_id
)
SELECT 
  ap.film_id,
  a1.first_name AS actor1_first_name,
  a1.last_name AS actor1_last_name,
  a2.first_name AS actor2_first_name,
  a2.last_name AS actor2_last_name
FROM ActorPairs ap
JOIN actor a1 ON ap.actor1_id = a1.actor_id
JOIN actor a2 ON ap.actor2_id = a2.actor_id;

-- 12. CTE for Recursive Search:
CREATE TABLE staff_hierarchy (
  staff_id INT PRIMARY KEY,
  first_name VARCHAR(50),
  last_name VARCHAR(50),
  reports_to INT
);
INSERT INTO staff_hierarchy VALUES
(1, 'Aditi', 'Sharma', NULL),     
(2, 'Rahul', 'Patil', 1),
(3, 'Sneha', 'Desai', 1),
(4, 'Karan', 'Mehta', 2),
(5, 'Priya', 'Rao', 2),
(6, 'Ankit', 'Joshi', 3);

WITH RECURSIVE EmployeeHierarchy AS (
  SELECT staff_id, first_name, last_name, reports_to, 1 AS level
  FROM staff_hierarchy
  WHERE reports_to IS NULL

  UNION ALL

  SELECT s.staff_id, s.first_name, s.last_name, s.reports_to, eh.level + 1
  FROM staff_hierarchy s
  JOIN EmployeeHierarchy eh ON s.reports_to = eh.staff_id
)
SELECT * FROM EmployeeHierarchy
ORDER BY level;

