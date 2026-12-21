-- Section Three
-- DQL Case Study Questions
-- Case Study 1: Customer Behavior Analysis
--  A marketing team wants to identify loyal customers to send special discount offers.
-------- Write a query to find customers who rented more than 20 movies and spent more than $100 in total.
-------- Return their full name, email, total rentals, and total amount paid.
-------- Sort the results by the total amount spent, highest first.

SELECT
	CONCAT(c.first_name, ' ', c.last_name)AS full_name,
	c.customer_id,
	c.email,
	COUNT(p.rental_id)AS total_rentals,
	SUM(p.amount)AS total_amount_paid
FROM payment p	
JOIN customer c ON c.customer_id = p.customer_id
GROUP BY 
		CONCAT(c.first_name, ' ', c.last_name), 
		c.customer_id,
		c.email
HAVING 
		COUNT(p.rental_id)>20
		AND SUM(p.amount)>100
ORDER BY total_amount_paid DESC;
	

-- Case Study 2: Film Performance Review
--  The store manager wants to know which movies are underperforming and might be removed from inventory.

-- Find all films that have been rented fewer than 5 times.
-- Return the film title, rental count, and average rental rate for each.
-- Sort the result by rental count, lowest first, and limit to 20 films.

SELECT 
	f.title,
	COUNT(r.rental_id)AS rental_count,
	ROUND(AVG(f.rental_rate), 2) AS average_rental_rate
FROM film f
JOIN inventory i ON f.film_id =i.film_id
JOIN rental r ON r.inventory_id = i.inventory_id
GROUP BY f.title
HAVING COUNT(r.rental_id)<5
ORDER BY rental_count
LIMIT 20;
	
-- Done by avarage income the movies generated.

SELECT 
	f.title,
	COUNT(r.rental_id)AS rental_count,
	ROUND(AVG(p.amount), 2) AS average_rental_rate
FROM film f
JOIN inventory i ON f.film_id =i.film_id
JOIN rental r ON r.inventory_id = i.inventory_id
JOIN payment p ON r.rental_id = p.rental_id
GROUP BY f.title
HAVING COUNT(r.rental_id)<5
ORDER BY rental_count
LIMIT 20;
	