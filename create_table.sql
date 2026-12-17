--Create listings table for the airbnb dataset
--dataset contains 10,000 listings and 21 columns

CREATE TABLE listings (
    listing_id VARCHAR(20),
    city VARCHAR(100),
    property_type VARCHAR(100),
    bedrooms INTEGER,
    bathrooms NUMERIC,
    guest_capacity INTEGER,
    distance_center_km NUMERIC,
    price_per_night_usd NUMERIC,
    cleaning_fee_usd NUMERIC,
    superhost INTEGER,
    host_response_rate NUMERIC,
    host_years NUMERIC,
    photo_count INTEGER,
    amenities_count INTEGER,
    instant_book INTEGER,
    min_nights INTEGER,
    review_score NUMERIC,
    reviews_count INTEGER,
    occupancy_rate_pct NUMERIC,
    annual_revenue_usd NUMERIC,
    high_demand INTEGER
);
