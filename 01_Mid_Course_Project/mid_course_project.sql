/* 
===============================================================
MID COURSE PROJECT - MAVEN MOVIES
===============================================================
Dear Maven Movies Management,

In our review of your policy renewal application, we have realized
that your business information has not been updated in a number
of years.

In order to accurately assess the risk and approve your policy
renewal, we will need you to provide all of the following
information.

Sincerely,
Joe Scardycat, Lead Underwriter
===============================================================
*/

-- Q1: We will need a list of all staff members, including their first and last names, email addresses, and the store identification number where they work.
SELECT 
    first_name,
    last_name,
    email,
    store_id
FROM staff;

-- Q2: We will need separate counts of inventory items held at each of your two stores. 
SELECT 
    store_id,
    COUNT(inventory_id) AS inventory_items
FROM inventory
GROUP BY store_id;

-- Q3: We will need a count of active customers for each of your stores. Separately, please. 
SELECT 
    store_id,
    COUNT(customer_id) AS active_customers
FROM customer
WHERE active = 1
GROUP BY store_id;

-- Q4: In order to assess the liability of a data breach, we will need you to provide a count of all customer email addresses stored in the database.
SELECT 
    COUNT(email) AS count_of_all_customer_email
FROM customer
WHERE email IS NOT NULL;

-- Q5: We are interested in how diverse your film offering is. Please provide a count of unique film titles you have in inventory at each store and then provide a count of the unique categories of films you provide.

-- Part 1: Unique film titles per store
SELECT
    store_id, 
    COUNT(DISTINCT film_id) AS count_of_unique_films
FROM inventory
GROUP BY store_id;
 
-- Part 2: Unique categories of films
SELECT 
    COUNT(DISTINCT name) AS count_of_unique_categories
FROM category;
 
-- Q6: We would like to understand the replacement cost of your films. Please provide the replacement cost for the film that is least expensive to replace, the most expensive to replace, and the average of all films you carry.
SELECT 
    MIN(replacement_cost) AS least_expensive_to_replace, 
    MAX(replacement_cost) AS most_expensive_to_replace,
    AVG(replacement_cost) AS the_average_of_all_films
FROM film;

-- Q7: We are interested in having you put payment monitoring systems... Please provide the average payment you process, as well as the maximum payment you have processed. 
SELECT 
    AVG(amount) AS the_average_payment_you_process,
    MAX(amount) AS the_maximum_payment
FROM payment;

-- Q8: We would like to better understand what your customer base looks like. Please provide a list of all customer identification values, with a count of rentals they have made all-time, with your highest volume customers at the top of the list. 
SELECT 
    customer_id,
    COUNT(rental_id) AS count_of_rentals
FROM rental 
GROUP BY customer_id
ORDER BY COUNT(rental_id) DESC;
