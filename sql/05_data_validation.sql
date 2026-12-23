-- =====================================================
-- DATA VALIDATION
-- =====================================================

USE movie_data;

-- 1. Count movie records
SELECT COUNT(*) AS total_movies
FROM stg_title_basics;

-- 2. Count rating records
SELECT COUNT(*) AS total_ratings
FROM stg_title_ratings;

-- 3. Count crew records
SELECT COUNT(*) AS total_crew_records
FROM stg_title_crew;

-- 4. Count principal cast and crew records
SELECT COUNT(*) AS total_principals
FROM stg_title_principals;

-- 5. Count people records
SELECT COUNT(*) AS total_people
FROM stg_name_basics;