
PROJECT: Final Course Project (Acquisition & Investor Analysis)
=========================================================
INTRODUCING THE FINAL COURSE PROJECT - THE LETTER
=========================================================
Dear Maven Movies Management,

I am excited about the potential acquisition and learning more 
about your rental business.

Please bear with me as I am new to the industry, but I have a 
number of questions for you. Assuming you can answer them all, 
and that there are no major surprises, we should be able to move 
forward with the purchase.

Best,
Martin Moneybags
=========================================================
*/

/* 
QUESTION 1:
My partner and I want to come by each of the stores in person and meet the managers. 
Please send over the managers’ names at each store, with the full address of each property 
(street address, district, city, and country please). 
*/
SELECT 
    a.store_id,
    CONCAT(a.first_name, " ", a.last_name) AS managers_full_name,
    CONCAT(ad.address, "-", ad.district, "-", c.city, "-", co.country) AS full_address 
FROM store o 
JOIN staff a ON o.manager_staff_id = a.staff_id
JOIN address ad ON o.address_id = ad.address_id
JOIN city c ON ad.city_id = c.city_id
JOIN country co ON c.country_id = co.country_id;


/* 
QUESTION 2:
I would like to get a better understanding of all of the inventory that would come along with the business. 
Please pull together a list of each inventory item you have stocked, including the store_id number, 
the inventory_id, the name of the film, the film’s rating, its rental rate and replacement cost. 
*/
SELECT 
    i.store_id,
    i.inventory_id,
    f.title,
    f.rating,
    f.rental_rate,
    f.replacement_cost
FROM inventory i
JOIN film f ON i.film_id = f.film_id;


/* 
QUESTION 3:
From the same list of films you just pulled, please roll that data up and provide a summary level overview 
of your inventory. We would like to know how many inventory items you have with each rating at each store. 
*/
SELECT 
    i.store_id,
    f.rating,
    COUNT(i.store_id) AS inventory_items
FROM inventory i
JOIN film f ON i.film_id = f.film_id
GROUP BY 
    f.rating,
    i.store_id;


/* 
QUESTION 4:
Similarly, we want to understand how diversified the inventory is in terms of replacement cost. We want to 
see how big of a hit it would be if a certain category of film became unpopular at a certain store. 
We would like to see the number of films, as well as the average replacement cost, and total replacement cost, 
sliced by store and film category. 
*/
SELECT 
    i.store_id,
    c.name AS category_name,
    COUNT(i.inventory_id) AS total_inventory_items,
    AVG(f.replacement_cost) AS avg_replacement_cost,
    SUM(f.replacement_cost) AS total_replacement_cost
FROM inventory i
JOIN film f ON i.film_id = f.film_id
JOIN film_category fc ON i.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
GROUP BY 
    i.store_id,
    c.name;


/* 
QUESTION 5:
We want to make sure you folks have a good handle on who your customers are. Please provide a list 
of all customer names, which store they go to, whether or not they are currently active, 
and their full addresses – street address, city, and country. 
*/
SELECT 
    CONCAT(cu.first_name, " ", cu.last_name) AS full_name,
    cu.store_id AS store,
    CASE 
        WHEN cu.active = 1 THEN 'Active'
        WHEN cu.active = 0 THEN 'Inactive'
        ELSE 'Error - Check Conditions'
    END AS state,
    CONCAT(ad.address, "-", ad.district, "-", c.city, "-", co.country) AS full_address 
FROM customer cu
JOIN address ad ON cu.address_id = ad.address_id
JOIN city c ON ad.city_id = c.city_id
JOIN country co ON c.country_id = co.country_id;


/* 
QUESTION 6:
We would like to understand how much your customers are spending with you, and also to know who your 
most valuable customers are. Please pull together a list of customer names, their total lifetime rentals, 
and the sum of all payments you have collected from them. It would be great to see this ordered on total 
lifetime value, with the most valuable customers at the top of the list. 
*/
SELECT 
    CONCAT(cu.first_name, " ", cu.last_name) AS full_name,
    COUNT(DISTINCT r.rental_id) AS total_lifetime_rentals,
    SUM(p.amount) AS sum_of_all_payments
FROM customer cu
JOIN rental r ON r.customer_id = cu.customer_id
JOIN payment p ON p.rental_id = r.rental_id
GROUP BY 
    cu.customer_id, 
    cu.first_name, 
    cu.last_name
ORDER BY sum_of_all_payments DESC;


/* 
QUESTION 7:
My partner and I would like to get to know your board of advisors and any current investors. 
Could you please provide a list of advisor and investor names in one table? Could you please note whether 
they are an investor or an advisor, and for the investors, it would be good to include which company they work with. 
*/
SELECT 
    'Investor' AS type,
    CONCAT(first_name, " ", last_name) AS full_name,
    company_name
FROM investor

UNION 

SELECT 
    'Advisor' AS type,
    CONCAT(first_name, " ", last_name) AS full_name,
    NULL
FROM advisor;


/* 
QUESTION 8:
We're interested in how well you have covered the most-awarded actors. Of all the actors with three types of 
awards, for what % of them do we carry a film? And how about for actors with two types of awards? Same questions. 
Finally, how about actors with just one award? 
*/
SELECT 
    CASE
        WHEN awards LIKE '%,%,%' THEN '3 Awards'
        WHEN awards LIKE '%,%' THEN '2 Awards'
        ELSE '1 Award'
    END AS number_of_awards,
    AVG(CASE WHEN actor.actor_id IS NULL THEN 0 ELSE 1 END) * 100 AS pct_with_films
FROM actor_award
LEFT JOIN actor ON actor_award.actor_id = actor.actor_id
GROUP BY 
    CASE
        WHEN awards LIKE '%,%,%' THEN '3 Awards'
        WHEN awards LIKE '%,%' THEN '2 Awards'
        ELSE '1 Award'
    END;
