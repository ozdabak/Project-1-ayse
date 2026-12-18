-- =========================================================================
-- schema.sql - the tables your database is made of
--
-- Project 1 | SQL: From Data to Insight
-- Dataset:Airbnb/Berlin
--
-- =========================================================================

-- SQLite does not enforce foreign keys unless you ask it to, once per
-- connection. Without this line a broken key is accepted in silence.
PRAGMA foreign_keys = ON;


-- --- Lookup tables -------------------------------------------------------
-- The categorical columns you pulled out: an id and the value it stands for.
-- These have no foreign keys of their own, so they are created and loaded
-- FIRST.
CREATE TABLE neighbourhoods (
    neighbourhood_id INTEGER PRIMARY KEY,
    neighbourhood_name TEXT NOT NULL,
    district_name TEXT NOT NULL
);

CREATE TABLE hosts (
    host_id INTEGER PRIMARY KEY,
    host_is_superhost INTEGER NOT NULL
);



-- --- Your main table -----------------------------------------------------
-- The rows you are actually analysing: the numbers you care about, plus one
-- foreign key pointing at each lookup table above. Created and loaded LAST,
-- because every key it carries has to already exist somewhere else.

CREATE TABLE listings (
    listing_id INTEGER PRIMARY KEY,
    host_id INTEGER NOT NULL,
    neighbourhood_id INTEGER NOT NULL,
    property_type TEXT,
    room_type TEXT,
    accommodates INTEGER,
    price REAL,
    number_of_reviews INTEGER,
    review_scores_rating REAL,
    FOREIGN KEY (host_id) REFERENCES hosts(host_id),
    FOREIGN KEY (neighbourhood_id) REFERENCES neighbourhoods(neighbourhood_id)
);


CREATE TABLE reviews (
    listing_id INTEGER NOT NULL,
    review_id INTEGER NOT NULL,
    "date" TEXT NOT NULL,
    PRIMARY KEY (listing_id, review_id),
    FOREIGN KEY (listing_id) REFERENCES listings(listing_id)
);


-- --- Indexes (optional) --------------------------------------------------
-- Worth adding on your foreign keys if a query starts to feel slow.
