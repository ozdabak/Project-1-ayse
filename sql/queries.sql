-- ========================================================================
--
-- Project 1 | SQL: From Data to Insight
-- Dataset:Airbnb/ Berlin


-- =========================================================================
-- Q1 a|Where is Berlin’s most expensive part, and does it hold per guest?
-- =========================================================================
-- Hypothesis: Because of its centrality Mitte is most expensive Bezirk in Berlin

SELECT
nb.district_name,
AVG(ls.price) AS av_price
FROM listings AS ls
JOIN neighbourhoods AS nb
ON ls.neighbourhood_id = nb.neighbourhood_id
GROUP BY district_name
ORDER BY av_price DESC;

-- Finding: District Mitte has the highest average price with the value of 183.66 followed by Pankow (178.99) and Steglitz-Zehlendorf (175,21)


-- =========================================================================
-- Q1.b |Does it hold per guest?
-- =========================================================================
-- Hypothesis: Mitte is most expensive 

SELECT
nb.district_name,
AVG(ls.price/ls.accommodates) AS av_price_pp
FROM listings AS ls
JOIN neighbourhoods AS nb
ON ls.neighbourhood_id = nb.neighbourhood_id
GROUP BY district_name
ORDER BY av_price_pp DESC
LIMIT 5;

-- Finding: The average price per guest is very similar in Mitte (55.93), Charlottenburg-Wilmersdorf (55.89)
--          and Pankow (55.57), followed by Spandau (54.76) and Friedrichshain-Kreuzberg (54.68)
--          Spandau ranks 9th by average price, but per guest it is almost as expensive as Mitte
--          and Charlottenburg-Wilmersdorf.
--          My hypothesis is true for Mitte. Mitte lies in the central part of Berlin and has the highest average price.




-- =========================================================================
-- Q2 |For the first 5 most expensive bezirks, does they have also the most hosts? 
-- =========================================================================
-- Hypothesis: Number of hosts would be high in the expensive Bezirks

SELECT
nb.district_name,
AVG(ls.price) AS av_price,
COUNT(DISTINCT ls.host_id) AS total_host
FROM listings AS ls
JOIN neighbourhoods AS nb
ON ls.neighbourhood_id = nb.neighbourhood_id
GROUP BY district_name
ORDER BY av_price DESC;

--  Finding:Mitte has the highest average price (183.66) and 1,633 hosts, and Pankow is second (178.99) with 1,349 hosts.
--          In contrast, Steglitz-Zehlendorf (3rd in price) has only 259 hosts and Treptow-Köpenick (4th) has 417.
--          Friedrichshain-Kreuzberg ranks 5th in price (164.33) but has the most hosts of all Bezirke (1,742)..



-- =========================================================================
-- Q3 |Which room type receives the most reviews per listing and the highest review score
-- =========================================================================
-- Hypothesis: Entire homes recieve most reviews and ratings since they offer most privacy.

SELECT
room_type,
SUM(number_of_reviews) AS total_reviews,
AVG(review_scores_rating) AS av_rating
FROM listings
GROUP BY room_type;

-- Finding: Total review numbers is 495987 for the entire home/apt followed by private room with a 195847 total reviews. Their average ratings are 4.77 and 4.76 respectively.

SELECT
room_type,
AVG(number_of_reviews) AS av_rev_per_listing,
AVG(review_scores_rating) AS av_rating
FROM listings
GROUP BY room_type;

-- Finding: The average number of reviews per listing is highest in Shared room (127.91), which also has the lowest
--          average rating (4.59), followed by Hotel room (105.96). Entire home/apt has 58.72 reviews per listing.



-- =========================================================================
-- Q4 |Do superhosts earn more reviews per listing and higher ratings than other hosts? 
-- =========================================================================
-- Hypothesis: Being a superhost is advantageous for getting more reviews and higher ratings.

SELECT
h.host_is_superhost,
COUNT(*) AS number_listing,
AVG(ls.number_of_reviews) AS av_rev_per_listing,
AVG(ls.review_scores_rating) AS av_rating
FROM listings AS ls
JOIN hosts AS h
ON h.host_id = ls.host_id
GROUP BY h.host_is_superhost;

-- Finding: Although non-superhosts recieve almost three times as many listings as superhosts, superhosts receive far more reviews per listing (111.15 vs. 37.41).
--          Average ratings are very close to each other 4.86 for superhost, 4.71 for the others



-- =========================================================================
-- Q5-a |Which Bezirk received the most reviews in 2025?
-- =========================================================================
-- Hypothesis: Central Bezirk receive the most reviews. 

SELECT
nb.district_name,
COUNT(rv.review_id) AS reviews_2025
FROM neighbourhoods as nb
JOIN listings AS ls
ON nb.neighbourhood_id = ls.neighbourhood_id
JOIN reviews as rv
ON ls.listing_id = rv.listing_id
WHERE rv.date >= '2025-01-01' AND rv.date <= '2025-12-31'
GROUP BY nb.district_name
ORDER BY reviews_2025 DESC;

-- Finding: In 2025 the highest number of reviews came from Mitte (33,467), followed by Friedrichshain-Kreuzberg (30,701).

-- =========================================================================
-- Q5-b | How does this compare with 2024?
-- =========================================================================
-- Hypothesis: The number of reviews increased compared with 2024..
SELECT
nb.district_name,
COUNT(rv.review_id) AS reviews_2024
FROM neighbourhoods as nb
JOIN listings AS ls
ON nb.neighbourhood_id = ls.neighbourhood_id
JOIN reviews as rv
ON ls.listing_id = rv.listing_id
WHERE rv.date >= '2024-01-01' AND rv.date <= '2024-12-31'
GROUP BY nb.district_name
ORDER BY reviews_2024 DESC;

-- Finding: In 2024, Mitte was also first (26,773), followed by Friedrichshain-Kreuzberg (26,335). The numbers lower than 2025.




-- =========================================================================
-- Q6 |Which neighbourhoods with at least 25 listings have the lowest average guest rating?
-- =========================================================================
-- Hypothesis: Central neighbourhoods have lower ratings than quieter residential neighbourhoods.

SELECT neighbourhood_name, district_name,
AVG(ls.review_scores_rating) AS av_rating
FROM listings AS ls
JOIN neighbourhoods AS nb
ON ls.neighbourhood_id = nb.neighbourhood_id
GROUP BY neighbourhood_name
HAVING COUNT(ls.review_scores_rating) >= 25
ORDER BY av_rating;

-- Findings: The lowest-rated Kieze (minimum 25 rated listings) are Friedrichsfelde Nord (4.57), Wiesbadener Straße (4.61),
--           Osloer Straße (4.61), Albrechtstr. (4.63) and Halensee (4.63).
--           Only one of them is in Mitte, so central neighbourhoods do not have the lowest ratings. 

