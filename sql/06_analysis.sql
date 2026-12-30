-- =====================================================
-- IMDb MOVIE DATA ANALYSIS
-- =====================================================

USE movie_data;


-- 1. Top 10 highest-rated movies
SELECT
    b.primaryTitle,
    b.startYear,
    r.averageRating,
    r.numVotes
FROM stg_title_basics AS b
JOIN stg_title_ratings AS r
    ON b.tconst = r.tconst
WHERE b.titleType = 'movie'
    AND r.numVotes >= 10000
ORDER BY r.averageRating DESC, r.numVotes DESC
LIMIT 10;


-- 2. Average rating by decade
SELECT
    FLOOR(b.startYear / 10) * 10 AS decade,
    COUNT(*) AS movie_count,
    ROUND(AVG(r.averageRating), 2) AS average_rating
FROM stg_title_basics AS b
JOIN stg_title_ratings AS r
    ON b.tconst = r.tconst
WHERE b.titleType = 'movie'
    AND b.startYear IS NOT NULL
    AND b.startYear != '\\N'
    AND r.numVotes >= 1000
GROUP BY decade
ORDER BY decade;


-- 3. Number of movies by genre
SELECT
    b.genres,
    COUNT(*) AS movie_count
FROM stg_title_basics AS b
WHERE b.titleType = 'movie'
    AND b.genres IS NOT NULL
    AND b.genres != '\\N'
GROUP BY b.genres
ORDER BY movie_count DESC
LIMIT 10;


-- 4. Directors with the most movies
SELECT
    c.directors,
    COUNT(*) AS movie_count
FROM stg_title_crew AS c
JOIN stg_title_basics AS b
    ON c.tconst = b.tconst
WHERE b.titleType = 'movie'
    AND c.directors IS NOT NULL
    AND c.directors != '\\N'
GROUP BY c.directors
ORDER BY movie_count DESC
LIMIT 10;

-- 5. Movies with ratings above the average
SELECT
    b.primaryTitle,
    r.averageRating,
    r.numVotes
FROM stg_title_basics AS b
JOIN stg_title_ratings AS r
    ON b.tconst = r.tconst
WHERE b.titleType = 'movie'
    AND r.averageRating > (
        SELECT AVG(r2.averageRating)
        FROM stg_title_basics AS b2
        JOIN stg_title_ratings AS r2
            ON b2.tconst = r2.tconst
        WHERE b2.titleType = 'movie'
    )
    AND r.numVotes >= 1000
ORDER BY r.averageRating DESC
LIMIT 20;


-- 6. Most common principal categories
SELECT
    p.category,
    COUNT(*) AS appearance_count
FROM stg_title_principals AS p
GROUP BY p.category
ORDER BY appearance_count DESC;