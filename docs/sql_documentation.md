# SQL Analysis Documentation

## Analysis Overview

The SQL analysis explores IMDb movie data using filtering, aggregation, sorting and table joins.

## Analysis Questions

1. **Highest-rated movies** – identifies the top 10 movies with at least 10,000 votes.
2. **Average rating by decade** – compares average movie ratings across release decades, considering titles with at least 1,000 votes.
3. **Most common genre combinations** – identifies the most frequent genre combinations among movies.
4. **Directors with the most movies** – identifies the directors with the highest number of movie credits.
5. **Above-average ratings** – finds movies rated above the average movie rating, with at least 1,000 votes.
6. **Principal categories** – counts appearances in different cast and crew categories.

## SQL Concepts Used

- SELECT and WHERE for selecting and filtering records.
- JOIN for combining data from multiple tables.
- GROUP BY for grouping records.
- COUNT and AVG for statistical calculations.
- ORDER BY and LIMIT for sorting and restricting results.
- Subqueries for comparing movie ratings with the average movie rating.
- DISTINCT for counting unique movie titles.
- FLOOR and ROUND for numerical calculations.

## Query 4: Directors with the Most Movies

**Objective:** Identify the 10 directors with the highest number of movie credits.

**Method:**
- Joined `stg_title_principals` with `stg_name_basics` using the `nconst` identifier.
- Filtered records using `category = 'director'`.
- Used `COUNT(DISTINCT p.tconst)` to count unique movies for each director.
- Sorted the results in descending order and selected the top 10.

**Why `title.principals` was used:**

The `directors` column in `title.crew` contains comma-separated director IDs. Processing these IDs required a more complex query that resulted in very long execution times.

Instead, `title.principals` was used because it stores individual people and their roles in separate records, making the JOIN simpler.

**Limitation:**

The results are based on director credits available in `title.principals`. They may not include every director listed in `title.crew`.

## Notes

The analysis queries are defined in `sql/06_analysis.sql`.

Query results are exported as CSV files and stored in the `results/` directory. Further findings and conclusions will be added as the remaining queries are executed and analysed.