-- ==================================================
-- PROJECT: DVD Rental Business Analysis
-- TOOL: PostgreSQL
-- DATASET: dvdrental
-- ==================================================

-- ==================================================
-- 1. PROJECT OBJECTIVE
-- --------------------------------------------------
-- Analyze DVD rental business data to identify:
-- - Customer spending behavior
-- - Film catalog characteristics (length, rating, pricing)
-- - Staff performance
-- - High-value customers
-- - Geographic distribution of customers
-- ==================================================


-- ==================================================
-- 2. INITIAL DATA CHECK
-- --------------------------------------------------
-- Explore dataset structure and key attributes
-- ==================================================

-- Q1: What rental rates are available in the film catalog?
-- DISTINCT ensures duplicate rental_rate values are removed.
SELECT DISTINCT rental_rate
FROM film;

-- Q2: What is the email address for the customer named Nancy Thomas?
-- WHERE filters rows based on first and last name conditions.
SELECT
    email
FROM customer
WHERE first_name = 'Nancy'   -- Filter rows where first_name is 'Nancy'
  AND last_name = 'Thomas';  -- AND ensures both conditions must be true

-- Q3: What is the description of the movie "Outlaw Hanky"?
SELECT
    description
FROM film
WHERE title = 'Outlaw Hanky';  -- Exact match on film title

-- Q4: What is the phone number for the customer living at '259 Ipoh Drive'?
SELECT
    phone
FROM address
WHERE address = '259 Ipoh Drive';  -- Exact address match

-- Q5: What are the customer IDs of the first 10 customers who made a payment?
SELECT
    payment_date,
	customer_id
FROM payment
ORDER BY payment_date   -- Sort payments chronologically (oldest first)
LIMIT 10;               -- Return only first 10 rows

-- Q6: What are the 5 shortest movies in the catalog?
SELECT
    title,
    length
FROM film
ORDER BY length ASC   -- Sort from shortest to longest
LIMIT 5;              -- Return top 5 shortest films

-- Q7: How many films are 50 minutes or less in runtime?
SELECT
    COUNT(title)      -- Counts non-null title values (acts like row count here)
FROM film
WHERE length <= 50;   -- Filter films based on duration


-- ==================================================
-- 3. CUSTOMER & PAYMENT ANALYSIS
-- ==================================================

-- Q8: How many payment transactions were greater than $5.00?
SELECT
    COUNT(*)
FROM payment
WHERE amount > 5;     -- Filter condition

-- Q9: How many unique districts do customers live in?
SELECT
    COUNT(DISTINCT district)  -- DISTINCT ensures only unique districts are counted
FROM customer AS c
INNER JOIN address AS a
  ON c.address_id = a.address_id;

-- Q10: What are the names of those distinct districts?
SELECT DISTINCT a.district
FROM customer AS c
INNER JOIN address AS a
  ON c.address_id = a.address_id
ORDER BY a.district ASC;


-- ==================================================
-- 4. FILM ANALYSIS
-- ==================================================

-- Q11: How many films have a rating of R and a replacement cost between $5 and $15?
SELECT
    COUNT(*)
FROM film
WHERE rating = 'R'                      -- Filter by rating
  AND replacement_cost BETWEEN 5 AND 15; -- BETWEEN includes both 5 and 15

-- Q12: How many films contain the word "Truman" in the title?
SELECT
    COUNT(*)
FROM film
WHERE title ILIKE '%Truman%';  -- % is wildcard (any characters before/after)


-- ==================================================
-- 5. STAFF PERFORMANCE ANALYSIS
-- ==================================================

-- Q13: How many payments did each staff member handle?
-- Count number of transactions handled by each staff member.
SELECT
    staff_id,                       -- Grouping column
    COUNT(amount) AS total_transactions  -- Count transactions per staff
FROM payment
GROUP BY staff_id                  -- Required when using aggregation with non-aggregated column
ORDER BY total_transactions DESC;  -- Sort highest transactions first


-- ==================================================
-- 6. PRICING & RATING ANALYSIS
-- ==================================================

-- Q14: What is the average replacement cost for each MPAA rating?
SELECT
    rating,                                   -- Grouping column
    ROUND(AVG(replacement_cost), 2) AS avg_cost  -- AVG calculates mean, ROUND limits to 2 decimals
FROM film
GROUP BY rating;


-- ==================================================
-- 7. CUSTOMER VALUE ANALYSIS
-- ==================================================

-- Q15: Who are the top 5 customers by total spend?
SELECT
    customer_id,
    SUM(amount) AS total_spent  -- Sum of payments per customer
FROM payment
GROUP BY customer_id
ORDER BY total_spent DESC       -- Highest spenders first
LIMIT 5;

-- Q16: Which customers qualify for platinum status with 40 or more payments? (loyal customers)
SELECT
    customer_id,
    COUNT(amount) AS total_transactions
FROM payment
GROUP BY customer_id
HAVING COUNT(amount) >= 40;  -- HAVING filters aggregated results (after GROUP BY)

-- Q17: Which customers spent more than $100 with staff member 2?
SELECT
    customer_id,
    staff_id,
    SUM(amount) AS total_spent
FROM payment
WHERE staff_id = 2        -- Filter before aggregation
GROUP BY customer_id, staff_id
HAVING SUM(amount) > 100; -- Filter after aggregation

-- Q18: Which customers spent at least $110 with staff member 2?
SELECT
    customer_id,
    SUM(amount) AS total_spent
FROM payment
WHERE staff_id = 2
GROUP BY customer_id
HAVING SUM(amount) >= 110;


-- ==================================================
-- 8. CUSTOMER TARGETING & SEARCH
-- ==================================================

-- Q19: What are the titles of films that begin with the letter 'J'?
SELECT
    title
FROM film
WHERE title ILIKE 'J%';  -- Matches any title starting with 'J'

-- Q20: Which customer has the highest customer ID among those whose first name starts with E and whose address ID is lower than 500?
SELECT
    customer_id,
    first_name,
    last_name,
    address_id
FROM customer
WHERE first_name ILIKE 'E%'  -- Name starts with 'E'
  AND address_id < 500       -- Additional filter
ORDER BY customer_id DESC    -- Highest ID first
LIMIT 1;                     -- Return only top result

-- Q21: Which customer emails are linked to California addresses?
SELECT
    a.district,  -- District from address table (aliased as 'a')
    c.email      -- Email from customer table (aliased as 'c')
FROM address AS a
INNER JOIN customer AS c
  ON a.address_id = c.address_id  -- Join condition linking both tables
WHERE a.district = 'California';  -- Filter for specific district


-- ==================================================
-- 9. ACTOR & FILM RELATIONSHIP
-- ==================================================

-- Q22: Which movies has the actor Nick Wahlberg appeared in?
SELECT
    film.title,        -- Film title
    actor.first_name,  -- Actor first name
    actor.last_name    -- Actor last name
FROM film
INNER JOIN film_actor
    ON film.film_id = film_actor.film_id  -- Connect film to film_actor mapping table
INNER JOIN actor
    ON actor.actor_id = film_actor.actor_id  -- Connect actor table
WHERE actor.first_name = 'Nick'
  AND actor.last_name = 'Wahlberg';  -- Filter specific actor


-- ==================================================
-- 10. FILM RATING DISTRIBUTION
-- ==================================================

SELECT
    -- Count films with rating 'G'
    SUM(CASE WHEN rating = 'G' THEN 1 ELSE 0 END) AS g,

    -- Count films with rating 'PG'
    SUM(CASE WHEN rating = 'PG' THEN 1 ELSE 0 END) AS pg,

    -- Count films with rating 'PG-13'
    SUM(CASE WHEN rating = 'PG-13' THEN 1 ELSE 0 END) AS pg13,

    -- Count films with rating 'R'
    SUM(CASE WHEN rating = 'R' THEN 1 ELSE 0 END) AS r,

    -- Count films with rating 'NC-17'
    SUM(CASE WHEN rating = 'NC-17' THEN 1 ELSE 0 END) AS nc17
FROM film;


-- ==================================================
-- 11. PROJECT SUMMARY (INSIGHTS)
-- --------------------------------------------------
-- - Customers can be segmented by spend and frequency
-- - Staff performance varies based on transaction volume
-- - Film catalog has diverse pricing and ratings
-- - High-value customers can be targeted for loyalty programs
-- - Location data enables regional marketing
-- - Actor and title-based search supports recommendation systems
-- ==================================================