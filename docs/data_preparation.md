# Data Preparation

## Data Source

The data was downloaded from the official [IMDb Non-Commercial Datasets](https://developer.imdb.com/non-commercial-datasets/) website.

Five datasets were downloaded:
- `title.basics.tsv.gz`
- `title.ratings.tsv.gz`
- `title.crew.tsv.gz`
- `title.principals.tsv.gz`
- `name.basics.tsv.gz`

## File Extraction

The original files were provided in GZIP-compressed TSV format (`.tsv.gz`). They were extracted into regular `.tsv` files to enable data processing and import into MySQL.

## Data Filtering

The project focuses exclusively on titles classified as `movie`.

Python is used to filter large datasets efficiently, processing files incrementally to avoid loading all records into memory.

## MySQL Import

A MySQL database named `movie_data` was created.

Three datasets were successfully imported into staging tables:
- `title.basics`: 12,815,298 records
- `title.ratings`: 1,713,837 records
- `title.crew`: 12,815,298 records

The remaining datasets, `title.principals` and `name.basics`, will be filtered before import.