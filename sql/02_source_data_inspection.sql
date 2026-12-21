
-- =====================================================
-- SOURCE DATA INSPECTION
-- =====================================================
-- Objective:
-- Inspect the structure of the original IMDb TSV files
-- before filtering the data and creating MySQL tables.
--
-- Method:
-- The first row of each TSV file was displayed using
-- PowerShell. This row contains the column headers.
--
-- Commands executed:
--
-- Get-Content .\data\title.basics.tsv -TotalCount 1
-- Get-Content .\data\title.ratings.tsv -TotalCount 1
-- Get-Content .\data\title.crew.tsv -TotalCount 1
-- Get-Content .\data\title.principals.tsv -TotalCount 1
-- Get-Content .\data\name.basics.tsv -TotalCount 1
--
-- =====================================================
-- INSPECTION RESULTS
-- =====================================================

-- 1. title.basics.tsv
-- tconst, titleType, primaryTitle, originalTitle,
-- isAdult, startYear, endYear, runtimeMinutes, genres

-- 2. title.ratings.tsv
-- tconst, averageRating, numVotes

-- 3. title.crew.tsv
-- tconst, directors, writers

-- 4. title.principals.tsv
-- tconst, ordering, nconst, category, job, characters

-- 5. name.basics.tsv
-- nconst, primaryName, birthYear, deathYear,
-- primaryProfession, knownForTitles
