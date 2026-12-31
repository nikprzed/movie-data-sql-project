# IMDb Movie Data Analysis – SQL Project

A data analytics portfolio project focused on exploring IMDb movie data using Python and MySQL.

## Project Overview

The project uses IMDb non-commercial datasets to analyse movie ratings, release decades, genres, directors and cast and crew categories.

Python was used to prepare large datasets, while MySQL was used to store, validate and analyse the data.

## Project Goals

- Work with large real-world datasets.
- Prepare and process data using Python.
- Import and organize data in a MySQL database.
- Practise SQL data analysis using filtering, joins and aggregate functions.
- Explore movie ratings, genres, release decades and director credits.
- Document analytical queries and their results.

## Data Source

The data comes from the official [IMDb Non-Commercial Datasets](https://developer.imdb.com/non-commercial-datasets/) website.

Five datasets were used:

- `title.basics.tsv`
- `title.ratings.tsv`
- `title.crew.tsv`
- `title.principals.tsv`
- `name.basics.tsv`

Python was used to create two filtered datasets before importing them into MySQL:

- `title.basics_movies.tsv` – contains only movies.
- `title.principals_movies.tsv` – contains principal records associated with movie IDs.

The remaining three datasets were imported in their original form.

The original and processed data files are not included in this repository.

## Tech Stack

- **Python** – data preparation and filtering.
- **MySQL** – database creation, data storage and SQL analysis.
- **MySQL Workbench** – database management and query execution.
- **SQL** – data validation and analytical queries.

## Data Analysis

The project includes six SQL analyses:

1. **Top 10 highest-rated movies** – identifies the highest-rated movies with at least 10,000 votes.
2. **Average rating by decade** – compares average movie ratings across release decades.
3. **Most common genre combinations** – identifies the most frequent movie genre combinations.
4. **Directors with the most movies** – identifies directors with the highest number of movie credits using the IMDb principal credits dataset.
5. **Movies with above-average ratings** – finds movies rated above the average movie rating, with at least 1,000 votes.
6. **Most common principal categories** – analyses the distribution of cast and crew categories.

## SQL Concepts Practised

- SELECT and WHERE
- JOIN
- GROUP BY
- COUNT and AVG
- ORDER BY and LIMIT
- Subqueries
- DISTINCT
- FLOOR and ROUND

## Project Structure

```text
movie-data-sql-project/
│
├── data/                       # Local source and processed data (not tracked by Git)
│
├── docs/
│   ├── data_preparation.md
│   └── sql_documentation.md
│
├── results/                    # Exported SQL analysis results (CSV)
│
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_source_data_inspection.sql
│   ├── 03_table_creation.sql
│   ├── 04_data_import.sql
│   ├── 05_data_validation.sql
│   └── 06_analysis.sql
│
├── main.py
├── requirements.txt
├── .gitignore
└── README.md
```

## Results

The results of all six SQL analyses are exported as CSV files and stored in the `results/` directory.

Additional information about data preparation and SQL analysis is available in the `docs/` directory.

## Project Status

Core data preparation, database import and SQL analysis completed.