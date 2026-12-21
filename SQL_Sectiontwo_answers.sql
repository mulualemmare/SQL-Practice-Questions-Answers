

-- Section 2: DQL — Data Query Language (SELECT, WHERE, Aggregates, GROUP BY, HAVING, ORDER BY, JOINS, Subqueries)
-- General Analysis
-- 8. List the top 10 longest movies along with their length and title.

SELECT 
	title,
	length
FROM film
ORDER BY length DESC
LIMIT 10;


-- 9. Find all customers who have rented more than 10 movies.

SELECT 
	CONCAT(c.first_name, ' ', c.last_name) AS full_name,
	COUNT(r.rental_id) AS total_rental
FROM rental r
JOIN customer c ON c.customer_id = r.customer_id
GROUP BY CONCAT(c.first_name, ' ', c.last_name)
HAVING COUNT(r.rental_id) > 10
ORDER BY full_name;

-- 10. Get the average rental rate for each movie rating (G, PG, R, etc.).

SELECT 
	rating,
	ROUND(AVG(rental_rate), 2) AS avarage_rental_rate
FROM film
GROUP BY rating;

-- 11. Find the top 5 cities with the most customers.

SELECT 
	ci.city,
	COUNT(c.customer_id) AS number_of_customers
FROM city ci
JOIN address a ON a.city_id = ci.city_id
JOIN customer c ON a.address_id = c.address_id
GROUP BY ci.city
ORDER BY COUNT(c.customer_id) DESC
LIMIT 5;

-- 12. Show the total revenue (payment amount) collected by each staff member.

SELECT 
	CONCAT(s.first_name,' ', s.last_name)AS full_name,
	s.staff_id,
	SUM(p.amount) AS total_payment_amount
FROM payment p
FULL OUTER JOIN staff s ON s.staff_id = p.staff_id
GROUP BY CONCAT(s.first_name,' ', s.last_name), s.staff_id;


-- 13. Retrieve the 10 most rented films along with how many times each was rented.

SELECT 
	f.title,
	COUNT(r.rental_id) AS number_of_rental
FROM film f
JOIN inventory i ON i.film_id = f.film_id
JOIN rental r ON r.inventory_id= i.inventory_id
GROUP BY f.title
ORDER BY number_of_rental DESC
LIMIT 10;

-- 14. Find the customer who has spent the most in total payments.

SELECT 
	CONCAT(c.first_name,' ', c.last_name) AS full_name,
	SUM(p.amount)AS total_payment
FROM payment p
JOIN customer c ON c.customer_id = p.customer_id
GROUP BY CONCAT(c.first_name,' ', c.last_name)
ORDER BY SUM(p.amount) DESC
LIMIT 1;

-- 15. List all movies that have never been rented.

SELECT title 
FROM film
WHERE film_id IN (
    SELECT film_id 
	FROM film
    EXCEPT
	    SELECT f.film_id 
	    FROM film f
	    JOIN inventory i ON f.film_id = i.film_id
	    JOIN rental r ON i.inventory_id = r.inventory_id
);
