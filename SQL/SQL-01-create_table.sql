-- PostgreSQL table for the cleaned dataset.

CREATE TABLE zomato_restaurants (
    "Restaurant ID" BIGINT,
    "Restaurant Name" VARCHAR(255),
    "Country Code" INT,
    "City" VARCHAR(100),
    "Address" TEXT,
    "Locality" VARCHAR(255),
    "Locality Verbose" TEXT,
    "Longitude" DOUBLE PRECISION,
    "Latitude" DOUBLE PRECISION,
    "Cuisines" TEXT,
    "Average Cost for two" BIGINT,
    "Currency" VARCHAR(100),
    "Has Table booking" VARCHAR(10),
    "Has Online delivery" VARCHAR(10),
    "Is delivering now" VARCHAR(10),
    "Switch to order menu" VARCHAR(10),
    "Price range" INT,
    "Aggregate rating" DOUBLE PRECISION,
    "Rating color" VARCHAR(50),
    "Rating text" VARCHAR(50),
    "Votes" INT
);
