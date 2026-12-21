
-- =====================================================
-- TABLE CREATION
-- =====================================================

USE movie_data;

-- 1. Basic information about titles
CREATE TABLE stg_title_basics (
    tconst VARCHAR(20),
    titleType VARCHAR(20),
    primaryTitle TEXT,
    originalTitle TEXT,
    isAdult VARCHAR(5),
    startYear VARCHAR(10),
    endYear VARCHAR(10),
    runtimeMinutes VARCHAR(10),
    genres VARCHAR(255)
);

-- 2. IMDb ratings
CREATE TABLE stg_title_ratings (
    tconst VARCHAR(20),
    averageRating DECIMAL(3,1),
    numVotes INT
);

-- 3. Directors and writers
CREATE TABLE stg_title_crew (
    tconst VARCHAR(20),
    directors TEXT,
    writers TEXT
);

-- 4. Principal cast and crew members
CREATE TABLE stg_title_principals (
    tconst VARCHAR(20),
    ordering INT,
    nconst VARCHAR(20),
    category VARCHAR(50),
    job TEXT,
    characters TEXT
);

-- 5. Information about people
CREATE TABLE stg_name_basics (
    nconst VARCHAR(20),
    primaryName TEXT,
    birthYear VARCHAR(10),
    deathYear VARCHAR(10),
    primaryProfession TEXT,
    knownForTitles TEXT
);
