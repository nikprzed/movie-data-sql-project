-- =====================================================
-- DATA IMPORT
-- =====================================================

USE movie_data;

-- Replace PROJECT_PATH with the local path to the project folder.
-- The data files must be downloaded from IMDb and placed in the data folder.

-- 1. Import movie titles
LOAD DATA LOCAL INFILE
'PROJECT_PATH/data/title.basics_movies.tsv'
INTO TABLE stg_title_basics
CHARACTER SET utf8mb4
FIELDS TERMINATED BY '\t'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

-- 2. Import IMDb ratings
LOAD DATA LOCAL INFILE
'PROJECT_PATH/data/title.ratings.tsv'
INTO TABLE stg_title_ratings
CHARACTER SET utf8mb4
FIELDS TERMINATED BY '\t'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- 3. Import directors and writers
LOAD DATA LOCAL INFILE
'PROJECT_PATH/data/title.crew.tsv'
INTO TABLE stg_title_crew
CHARACTER SET utf8mb4
FIELDS TERMINATED BY '\t'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- 4. Import movie-related principals
LOAD DATA LOCAL INFILE
'PROJECT_PATH/data/title.principals_movies.tsv'
INTO TABLE stg_title_principals
CHARACTER SET utf8mb4
FIELDS TERMINATED BY '\t'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

-- 5. Import information about people
LOAD DATA LOCAL INFILE
'PROJECT_PATH/data/name.basics.tsv'
INTO TABLE stg_name_basics
CHARACTER SET utf8mb4
FIELDS TERMINATED BY '\t'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;