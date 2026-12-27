# SQL Analysis Documentation

## Analysis Overview

The SQL analysis explores IMDb movie data using filtering, aggregation, sorting and table joins.

## Analysis Questions

1. **Highest-rated movies** – identifies the top 10 titles with at least 10,000 votes.
2. **Average rating by decade** – compares average ratings across release decades, considering titles with at least 1,000 votes.
3. **Most common genre combinations** – identifies the most frequent genre combinations.
4. **Most common director combinations** – identifies the most frequent director entries.
5. **Above-average ratings** – finds titles rated above the overall average, with at least 1,000 votes.
6. **Principal categories** – counts appearances in different cast and crew categories.

## SQL Concepts Used

- SELECT and WHERE for selecting and filtering records.
- JOIN for combining title and rating data.
- GROUP BY and HAVING for grouping and filtering aggregated data.
- COUNT and AVG for statistical calculations.
- ORDER BY and LIMIT for sorting and restricting results.

## Notes

The analysis queries are defined in `sql/06_analysis.sql`. Results and conclusions will be documented after successful execution and verification.
