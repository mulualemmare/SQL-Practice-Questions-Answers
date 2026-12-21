-- Capstone Project — DVD Rental Database
-- Section 1: DDL and DML (Scenario-Based)
-- Scenario 1: A new customer walks into the store to rent a movie. You need to capture all the necessary information.
-- 1. Write the DDL to create a new temporary table called new_customer with appropriate fields (first_name, last_name, email, address_id, active, etc.).

CREATE TEMPORARY TABLE new_customer(
	first_name character (45) NOT NULL,
	last_name character (45) NOT NULL,
	email character (50) NOT NULL,
	address_id INT,
	active INT
);

SELECT *
FROM new_customer;

-- 2. Insert a record for the new customer into the new_customer table.

INSERT INTO new_customer (
	first_name, 
	last_name, 
	email, 
	address_id, 
	active
)
VALUES (
	'Mulualem',
	'Yesuf',
	'Myesuf@gmail.com',
	'606',
	1
);

SELECT *
FROM new_customer;

-- 3. Insert the customer into the main customer table based on the record in new_customer.

-- Creating the Address
INSERT INTO address(
	address,
	district,
	city_id,
	postal_code,
	phone,
	last_update
)
VALUES(
	'7767 Richmond Highway',
	'Fairfax',
	33,
	'22310',
	'5717039466',
	CURRENT_DATE
);

SELECT *
FROM address
WHERE address_id = 606

-- Inserting to the customer table

INSERT INTO customer(
	store_id,
    first_name,
    last_name,
    email,
    address_id,
    active,
    create_date
)
SELECT 
	1,
    first_name,
    last_name,
    email,
    606,
    active,
    CURRENT_DATE
FROM new_customer; 


Select *
FROM customer
WHERE customer_id = 605 


-- 4. Simulate a new rental:
-- Insert a new record into the rental table for this customer, including rental date, inventory_id (assume it's available), and staff_id.

SELECT * FROM rental


-- first way
INSERT INTO rental(
	rental_date,
	inventory_id,
	customer_id,
	staff_id,
	last_update
)
VALUES (
	current_date,
	100,
	605,
	1,
	current_date
);

--Second Way, where i know the inventory_id as usually the user wouldn't know the inventory_id rather they might know the tilte and the name of the staff

INSERT INTO rental(
	rental_date,
	inventory_id,
	customer_id,
	staff_id,
	last_update
)
VALUES (
	current_timestamp,
	(SELECT i.inventory_id
	 FROM inventory i
	 JOIN film f ON f.film_id = i.film_id
	 WHERE f.title = 'Brooklyn Desert' 
	    AND i.inventory_id NOT IN(
			SELECT inventory_id
			FROM rental
			WHERE return_date IS NULL
		)
		LIMIT 1),
	(SELECT customer_id
	 FROM customer
	 WHERE first_name = 'Mulualem' AND last_name = 'Yesuf' AND email = 'Myesuf@gmail.com'),
	 (SELECT staff_id
	  FROM staff
	  WHERE first_name = 'Mike' AND last_name = 'Hillyer'),
	  current_timestamp
);

Select *
FROM rental
WHERE customer_id = 605

-- 5. Insert a corresponding payment record into the payment table for this rental, recording the amount and payment date.

SELECT *
FROM payment
WHERE customer_id =605


INSERT INTO payment(
	customer_id,
	staff_id,
	rental_id,
	amount,
	payment_date
)
SELECT
		r.customer_id,
		r.staff_id,
		r.rental_id,
		(f.rental_rate * f.rental_duration) AS amount,
		current_timestamp
FROM rental r
JOIN inventory i ON i.inventory_id = r.inventory_id
JOIN film f ON f.film_id = i.film_id
WHERE r.rental_id IN(
						SELECT rental_id
						FROM rental
						WHERE customer_id IN(
									SELECT customer_id
	 								FROM customer
	 								WHERE first_name = 'Mulualem' AND last_name = 'Yesuf' AND email = 'Myesuf@gmail.com'

						)
		);
						
-- Scenario 2: A new film is released and needs to be added to the system.
-- 6. Create a temporary table new_film with fields such as title, description, release_year, language_id, rental_duration, 
--rental_rate, length, replacement_cost, and rating.

CREATE TEMPORARY TABLE new_film(
		title character (255),
		description text,
		release_year int, 
		language_id smallint,
		rental_duration smallint,
		rental_rate numeric(4,2),
		length smallint,
		replacement_cost numeric (5,2),
		rating character (10)
);

SELECT * FROM new_film;

-- 7. Insert a record for the new film into new_film table.

INSERT INTO new_film(
		title,
		description,
		release_year, 
		language_id,
		rental_duration,
		rental_rate,
		length,
		replacement_cost,
		rating
)
VALUES(
	'The Illusionist',
	'Romantic mystery film',
	'2006',
	(SELECT language_id
	FROM language
	WHERE name = 'English'),
	7,
	2.99,
	110,
	6.99,
	'PG-13'
	)

-- 8. Insert the new film into the main film table using the data from new_film.

SELECT * 
FROM film
Where title = 'The Illusionist'

INSERT INTO film(
		title,
		description,
		release_year, 
		language_id,
		rental_duration,
		rental_rate,
		length,
		replacement_cost,
		rating,
		last_update
)
SELECT  title,
		description,
		release_year, 
		language_id,
		rental_duration,
		rental_rate,
		length,
		replacement_cost,
		TRIM(rating)::mpaa_rating,
		current_timestamp
FROM new_film;

-- 9. Add inventory: insert 3 available copies of this new film into the inventory table, assigning them to different store locations.
SELECT * FROM inventory
WHERE film_id = 1002

Insert INTO inventory(
		film_id,
		store_id,
		last_update
)
VALUES
		(1002, 1, current_timestamp),
		(1002, 1, current_timestamp),
		(1002, 2, current_timestamp);
