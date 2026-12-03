
-- ZOMATO RESTAURANT DATA ANALYSIS
-- SQL Project

-- Data Count Check
SELECT COUNT(*) FROM zomato_restaurants;


-- Top 10 Cities by Restaurant Count
SELECT  "City", COUNT(*) AS restaurant_count
FROM zomato_restaurants
GROUP BY "City"
ORDER BY restaurant_count DESC LIMIT 10;


-- Country-wise Restaurant Count
SELECT "Country Code", COUNT(*) AS restaurant_count
FROM zomato_restaurants
GROUP BY "Country Code"
ORDER BY restaurant_count DESC;


-- Average Restaurant Rating by City
SELECT "City",  ROUND(AVG("Aggregate rating")::numeric,2) AS average_rating,COUNT(*) AS restaurant_count
FROM zomato_restaurants
GROUP BY "City"
HAVING COUNT(*) >= 20
ORDER BY average_rating DESC
LIMIT 10;



-- Rating Category 
SELECT "Rating text", COUNT(*) AS restaurant_count
FROM zomato_restaurants
GROUP BY "Rating text"
ORDER BY restaurant_count DESC;



-- Online Delivery in SQL
SELECT "Has Online delivery",
    COUNT(*) AS restaurant_count, ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),2) AS percentage
FROM zomato_restaurants
GROUP BY "Has Online delivery"
ORDER BY restaurant_count DESC;



-- Table Booking Analysis
SELECT "Has Table booking",COUNT(*) AS restaurant_count,
    ROUND( COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),2) AS percentage
FROM zomato_restaurants
GROUP BY "Has Table booking"
ORDER BY restaurant_count DESC;



-- Top 10 Most Voted Restaurants
SELECT "Restaurant Name","City", "Aggregate rating" , "Votes"
FROM zomato_restaurants
ORDER BY "Votes" DESC LIMIT 10;



-- Price Range 
SELECT "Price range", COUNT(*) AS restaurant_count,
    ROUND( COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),2) AS percentage
FROM zomato_restaurants
GROUP BY "Price range"
ORDER BY "Price range";


--Price Range vs Avg Rating
SELECT "Price range",
    ROUND(AVG("Aggregate rating")::numeric, 2) AS average_rating,
    COUNT(*) AS restaurant_count
FROM zomato_restaurants
WHERE "Aggregate rating" > 0
GROUP BY "Price range"
ORDER BY "Price range";


--Avg Rating – Online Delivery vs No Delivery
SELECT "Has Online delivery",
    ROUND(AVG("Aggregate rating")::numeric, 2) AS average_rating, COUNT(*) AS restaurant_count
FROM zomato_restaurants
WHERE "Aggregate rating" > 0
GROUP BY "Has Online delivery"
ORDER BY average_rating DESC;


--Table Booking vs Average Rating
SELECT "Has Table booking",
    ROUND(AVG("Aggregate rating")::numeric, 2) AS average_r	ating,
    COUNT(*) AS restaurant_count
FROM zomato_restaurants
WHERE "Aggregate rating" > 0
GROUP BY "Has Table booking"
ORDER BY average_rating DESC;


--Top 10 Restaurant Brands by Number of Outlets
SELECT "Restaurant Name", COUNT(*) AS outlet_count
FROM zomato_restaurants
GROUP BY "Restaurant Name"
ORDER BY outlet_count DESC LIMIT 10;


--Top 10 Cuisines in SQL
SELECT TRIM(cuisine) AS cuisine, COUNT(*) AS restaurant_count
FROM zomato_restaurants,
LATERAL regexp_split_to_table("Cuisines", ',') AS cuisine
WHERE TRIM(cuisine) <> 'Unknown'
GROUP BY TRIM(cuisine)
ORDER BY restaurant_count DESC
LIMIT 10;


--Total Votes & Average Votes 
SELECT SUM("Votes") AS total_votes,
    ROUND(AVG("Votes")::numeric, 2) AS average_votes,
    MAX("Votes") AS highest_votes,
    MIN("Votes") AS lowest_votes
FROM zomato_restaurants;


--Cost (India Rest)
SELECT "Currency",
    COUNT(*) AS restaurant_count,
    ROUND(AVG("Average Cost for two")::numeric,2) AS avg_cost_for_two,
    MIN("Average Cost for two") AS minimum_cost,
    MAX("Average Cost for two") AS maximum_cost
FROM zomato_restaurants
WHERE "Country Code" = 1
GROUP BY "Currency";


--Average Cost by Price Range (India)
SELECT "Price range",
    ROUND(AVG("Average Cost for two")::numeric, 2) AS avg_cost_for_two, COUNT(*) AS restaurant_count
FROM zomato_restaurants
WHERE "Country Code" = 1
GROUP BY "Price range"
ORDER BY "Price range";


--SQL join Country Name 
CREATE TABLE country_codes ( "Country Code" INT PRIMARY KEY, "Country" VARCHAR(100));



SELECT * FROM country_codes;


--SQL join Country-wise Restaurant 
SELECT c."Country", COUNT(*) AS restaurant_count,
    ROUND( COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM zomato_restaurants z
INNER JOIN country_codes c
    ON z."Country Code" = c."Country Code"
GROUP BY c."Country"
ORDER BY restaurant_count DESC;