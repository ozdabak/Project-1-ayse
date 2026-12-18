# Berlin Airbnb: Where Is It Expensive, and Who Gets the Reviews?

*Ironhack Data Science & Machine Learning | Project 1: SQL, From Data to Insight*

 December 2026

`SQLite` · `Python` · `Pandas` · `SQL` · `Seaborn`

---

## Question

Where is Berlin's Airbnb market expensive, busy and well rated?

1. Price: Where is Berlin's most expensive part, and does it hold per guest?
2. Hosts: Do the most expensive Bezirke also have the most hosts?
3. Room types: Which room type receives the most reviews per listing and the highest review score?
4. Superhosts: Do superhosts earn more reviews per listing and higher ratings than other hosts?
5. Reviews: Which Bezirk received the most reviews in 2025, and how does this compare with 2024?
6. Ratings: Which neighbourhoods with at least 25 rated listings have the lowest average guest rating?


Useful for new hosts and tourism offices.

## Data

Inside Airbnb, Berlin: 12,376 listings, 708,768 reviews. Snapshot from September 2026.

Data from [Inside Airbnb](http://insideairbnb.com/), licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

Data files are not committed. Download `listings.csv.gz` and `reviews.csv.gz` for Berlin from Inside Airbnb and save them in `data/raw/` as `berlin_listings.csv.gz` and `berlin_reviews.csv.gz`.

## Database

4 tables, SQLite.

![ERD](docs/erd.png)

| Table | Rows | Key |
|---|---|---|
| `neighbourhoods` | 137 | PK `neighbourhood_id` |
| `hosts` | 7,923 | PK `host_id` |
| `listings` | 12,376 | PK `listing_id`, FK `host_id`, FK `neighbourhood_id` |
| `reviews` | 708,768 | PK (`listing_id`, `review_id`), FK `listing_id` |

Foreign keys checked: no orphans.

## Findings

- **Price:** Mitte is the most expensive (€184). Per guest, the top three are almost equal (€56).
- **Hosts:** Price does not predict supply. Friedrichshain-Kreuzberg has the most hosts (1,742).
- **Superhosts:** 27% of listings, 3x more reviews per listing (111 vs. 37).
- **Reviews:** Up about 18% in 2025. Growth comes from more listings, not more reviews per listing.
- **Ratings:** Almost equal everywhere (4.6 to 4.9). Central areas do not rate lower.

## Obstacles

- **Duplicate `review_id`:** 6,625 rows, hotel room categories share reviews. Composite key, all rows kept.
- **Missing prices:** 34% of listings. Kept as NULL, never filled with 0.

## Limits and next steps

- One snapshot, only listings still online.
- Reviews are a proxy for demand, not bookings.
- Next: calendar data, medians for prices, detailed rating scores, other cities.

## Run

1. Download the data (see above).
2. Run `notebooks/01_eda.ipynb`, then `02_processing.ipynb`, then `03_hypothesis_and_visualization.ipynb`.
3. Notebook 02 builds the database from `sql/schema.sql`.

## Files

```
notebooks/   01_eda · 02_processing · 03_hypothesis_and_visualization (the report)
sql/         schema.sql · queries.sql
src/         functions.py
docs/        erd.png
```
