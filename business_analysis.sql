-- Business analysis of Airbnb listings
-- Exploring characteristics of high demand listings

--Top 3 cities with the highest avg annual revenue per listing 
SELECT city, ROUND(AVG(annual_revenue_usd), 2) AS avg_revenue
FROM listings
GROUP BY city
ORDER BY avg_revenue DESC
LIMIT 3;


--Percentage of listings in each city classified as high-demand
SELECT city,
       COUNT(*) AS total_listings,
       COUNT(CASE WHEN high_demand = 1 THEN 1 END) AS high_demand_count,
       ROUND(100.0 * COUNT(CASE WHEN high_demand = 1 THEN 1 END)
       / COUNT(*), 2) AS high_demand_pct
FROM listings
GROUP BY city
ORDER BY high_demand_pct DESC;


--Comparing annual revenue of superhosts and regular hosts (percentage)
SELECT ROUND(AVG(CASE WHEN superhost = 1
                      THEN annual_revenue_usd END), 2) AS superhost_revenue,
       ROUND(AVG(CASE WHEN superhost = 0
                      THEN annual_revenue_usd END), 2) AS regular_host_revenue,
       ROUND(
           100.0 * (
               AVG(CASE WHEN superhost = 1 THEN annual_revenue_usd END)
               - AVG(CASE WHEN superhost = 0 THEN annual_revenue_usd END)
           ) / NULLIF(AVG(CASE WHEN superhost = 0 THEN annual_revenue_usd END), 0),
           2
       ) AS revenue_difference_pct
FROM listings;


--Comparing nightly price range and their average occupancy
SELECT CASE
           WHEN price_per_night_usd < 50 THEN 'Below $50'
           WHEN price_per_night_usd < 100 THEN '$50-$99.99'
           WHEN price_per_night_usd < 200 THEN '$100-$199.99'
           ELSE '$200+'
       END AS price_range,
       COUNT(*) AS total_listings,
       ROUND(AVG(occupancy_rate_pct), 2) AS avg_occupancy
FROM listings
GROUP BY price_range
ORDER BY avg_occupancy DESC;


--The revenue and occupancy rates of properties iwth instant booking
SELECT CASE
           WHEN instant_book = 1 THEN 'Enabled'
           WHEN instant_book = 0 THEN 'Disabled'
       END AS booking_status,
       COUNT(*) AS total_listings,
       ROUND(AVG(occupancy_rate_pct), 2) AS avg_occupancy,
       ROUND(AVG(annual_revenue_usd), 2) AS avg_revenue
FROM listings
GROUP BY booking_status
ORDER BY avg_revenue DESC;


--Listings with above average nightly prices but below average ocupancy within their city
WITH city_averages AS (
    SELECT city,
           AVG(price_per_night_usd) AS avg_city_price,
           AVG(occupancy_rate_pct) AS avg_city_occupancy
    FROM listings
    GROUP BY city
)
SELECT l.listing_id,
       l.city,
       l.price_per_night_usd,
       ROUND(c.avg_city_price, 2) AS avg_city_price,
       l.occupancy_rate_pct,
       ROUND(c.avg_city_occupancy, 2) AS avg_city_occupancy
FROM listings l
JOIN city_averages c
    ON l.city = c.city
WHERE l.price_per_night_usd > c.avg_city_price
  AND l.occupancy_rate_pct < c.avg_city_occupancy
ORDER BY l.city, l.price_per_night_usd DESC;


--Top 5 revenue generating listings in each city
WITH ranked_listings AS (
    SELECT listing_id,
           city,
           annual_revenue_usd,
           ROW_NUMBER() OVER (
               PARTITION BY city
               ORDER BY annual_revenue_usd DESC, listing_id
           ) AS revenue_rank
    FROM listings
)
SELECT *
FROM ranked_listings
WHERE revenue_rank <= 5
ORDER BY city, revenue_rank;


