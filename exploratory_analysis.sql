-- Exploratory analysis of Airbnb listings
-- Exploring pricing, occupancy, revenue and host characteristics

--First 10 listings
SELECT * 
FROM listings
LIMIT 10;


--Total listings
SELECT COUNT(*) AS total_listings
FROM listings;


--Unique cities
SELECT DISTINCT city AS unique_cities
FROM listings;


--Unique property types
SELECT DISTINCT property_type AS Unique_property_types
FROM listings;


--Count of unique cities
SELECT COUNT(DISTINCT City) AS Total_Unique_Cities
FROM listings;


--Listings located in Paris
SELECT listing_id, city 
FROM listings
where city='Paris';


--Listings that are between $100USD and $200USD per night
SELECT listing_id, price_per_night_usd  
FROM listings
WHERE price_per_night_usd BETWEEN 100 AND 200;


--Listings in Paris or London
SELECT listing_id, city
FROM listings
WHERE city IN('Paris', 'London');

--Properties with at least 3 bedrooms and 2 bathrooms
SELECT listing_id, bedrooms, bathrooms 
FROM listings 
WHERE bedrooms>=3 AND bathrooms >=2;


--10 most expensive listings
SELECT listing_id, price_per_night_usd
FROM listings 
ORDER BY price_per_night_usd DESC
LIMIT 10;


--10 cheapest listings in Paris
SELECT listing_id, price_per_night_usd
FROM listings 
WHERE city ='Paris'
ORDER BY price_per_night_usd ASC
LIMIT 10;


--Occupancy rate from highest to lowest with review score as secondary sorting criteria
SELECT listing_id, occupancy_rate_pct, review_score
FROM listings 
ORDER BY occupancy_rate_pct DESC, review_score DESC;


--average review score of ALL superhosts rounded
SELECT ROUND(AVG(review_score), 2) 
FROM listings 
WHERE superhost=1;

--average (rounded) review score of by superhost status
SELECT superhost, ROUND(AVG(review_score), 2)
FROM listings
GROUP BY superhost;


--minimum and maximum  nightly prices
SELECT ROUND(MIN(price_per_night_usd), 2) AS min_nightly_prices,
ROUND(MAX(price_per_night_usd), 2) AS max_nightly_prices
FROM listings;


--rank listings by annual revenue within each city
SELECT listing_id, city, annual_revenue_usd,
RANK()OVER(
	PARTITION BY city
	ORDER BY annual_revenue_usd DESC) AS revenue_rank
FROM listings;

--Number of listings in each city
SELECT COUNT(listing_id), city
FROM listings
GROUP BY city;


--cities with more than 500 listings
SELECT city, count(listing_id)
FROM listings
GROUP BY city
HAVING COUNT (listing_id)>500;
