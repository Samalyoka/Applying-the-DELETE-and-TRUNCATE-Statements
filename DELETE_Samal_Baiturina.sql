-- ============================================================================
-- TASK 1: Remove one of the previously inserted films (e.g., 'DUNE')
-- We must delete records from child tables first to avoid foreign key errors.
-- ============================================================================

-- 1.1 Remove rental records associated with the film's inventory
DELETE FROM rental 
WHERE inventory_id IN (
    SELECT inventory_id 
    FROM inventory i
    JOIN film f ON i.film_id = f.film_id
    WHERE f.title = 'DUNE'
);

-- 1.2 Remove the film from inventory
DELETE FROM inventory 
WHERE film_id = (SELECT film_id FROM film WHERE title = 'DUNE');

-- ============================================================================
-- TASK 2: Remove records related to you (customer 'SAMAL BAITURINA')
-- Requirements: remove from all tables EXCEPT 'Customer' and 'Inventory'.
-- ============================================================================

-- 2.1 Remove payments made by you
DELETE FROM payment 
WHERE customer_id = (SELECT customer_id FROM customer WHERE first_name = 'SAMAL' AND last_name = 'BAITURINA');

-- 2.2 Remove rentals made by you
DELETE FROM rental 
WHERE customer_id = (SELECT customer_id FROM customer WHERE first_name = 'SAMAL' AND last_name = 'BAITURINA');
