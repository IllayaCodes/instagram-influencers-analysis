/*
   SQL PROJECT: Analysis of Top Instagram Influencers Data
   Dialect: MySQL 8. Data: influencers_sql.csv (200 rows, cleaned, UTF-8).

   Run the parts in order, one at a time: highlight a part, press Ctrl+Enter.
   Part 2 is a manual import step. Never run Parts 1 to 3 twice.

   Changes from the project brief, and why:
   1. `rank` is written with backticks. RANK is a reserved word in MySQL 8,
      so "rank INT PRIMARY KEY" without backticks gives a syntax error.
   2. The brief's sample INSERT (influencer1, influencer2) is replaced by
      loading the cleaned CSV through a staging table.
   3. Query 4 uses followers < 60,000,000, not < 500,000. The smallest
      account in this dataset has 32.8M followers, so the original threshold
      returns zero rows.
*/

-- PART 1: CREATE THE DATABASE AND TABLES

DROP DATABASE IF EXISTS InstagramInfluencers;

CREATE DATABASE InstagramInfluencers
    CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE InstagramInfluencers;

CREATE TABLE influencers (
    `rank`              INT PRIMARY KEY,
    channel_info        VARCHAR(100),
    influence_score     DECIMAL(5,2),
    posts               INT,
    followers           BIGINT,
    avg_likes           INT,
    sixty_day_eng_rate  DECIMAL(4,2),   -- percentage points, 1.39 means 1.39%
    new_post_avg_like   INT NULL,       -- NULL for the 8 accounts that were 0 in the source
    total_likes         BIGINT,
    country             VARCHAR(50)     -- 'Unknown' for the 62 blank countries
) CHARACTER SET utf8mb4;

-- Staging table: same layout as the CSV. new_post_avg_likes is text so the 8 blank values do not make the import drop rows.
CREATE TABLE influencers_stage (
    `rank`              INT,
    channel_info        VARCHAR(100),
    influence_score     DECIMAL(5,2),
    posts               INT,
    followers           BIGINT,
    avg_likes           INT,
    eng_rate_60d_pct    DECIMAL(4,2),
    new_post_avg_likes  VARCHAR(20),
    total_likes         BIGINT,
    country             VARCHAR(50)
) CHARACTER SET utf8mb4;


/* ---------------------------------------------------------------------
   PART 2: IMPORT THE CSV INTO THE STAGING TABLE (manual step)
   In MySQL Workbench: right-click influencers_stage > Table Data Import
   Wizard > choose influencers_sql.csv > import into the existing table.
   Check: SELECT COUNT(*) FROM influencers_stage;   -- must be 200
   --------------------------------------------------------------------- */

-- PART 3: COPY INTO THE FINAL TABLE AND CLEAN UP

INSERT INTO influencers
SELECT `rank`, channel_info, influence_score, posts, followers, avg_likes,
       eng_rate_60d_pct,
       NULLIF(TRIM(new_post_avg_likes), ''),
       total_likes,
       TRIM(TRAILING '\r' FROM country)
FROM influencers_stage;

DROP TABLE influencers_stage;

-- Repair for the garbled country name (rank 133) if the CSV was read as Windows-1252
UPDATE influencers SET country = 'Côte d''Ivoire' WHERE `rank` = 133;

-- Sanity check. Expected: 200 | 62 | 8 | 15481900000
SELECT COUNT(*)                        AS total_rows,
       SUM(country = 'Unknown')        AS unknown_countries,
       SUM(new_post_avg_like IS NULL)  AS null_new_post,
       SUM(followers)                  AS total_followers
FROM influencers;

-- PART 4: EXPLORATORY DATA ANALYSIS

-- Query 1: Distribution of followers by country
-- Expected: 26 rows (25 countries plus Unknown), Spain first (about 148M average)
SELECT country, COUNT(*) AS influencers, AVG(followers) AS avg_followers,
       MAX(followers) AS max_followers, MIN(followers) AS min_followers
FROM influencers
GROUP BY country
ORDER BY avg_followers DESC;

-- Query 2: Top 10 influencers by influence score
-- Expected: 10 rows, selenagomez (93) first.
-- Six accounts tie at 91, so the last places depend on the tie-break.
SELECT `rank`, channel_info, influence_score, followers, avg_likes
FROM influencers
ORDER BY influence_score DESC
LIMIT 10;

-- Query 3: Engagement rate statistics (in %)
-- Expected: average 2.0398, maximum 29.46, minimum 0.01
SELECT
    AVG(sixty_day_eng_rate) AS avg_eng_rate,
    MAX(sixty_day_eng_rate) AS max_eng_rate,
    MIN(sixty_day_eng_rate) AS min_eng_rate
FROM influencers;

-- Query 4: High engagement, lower followers (micro-influencers)
-- Threshold is 60M followers, see change 3 above. Expected: 12 rows
SELECT channel_info, followers, sixty_day_eng_rate
FROM influencers
WHERE followers < 60000000
  AND sixty_day_eng_rate > 5
ORDER BY sixty_day_eng_rate DESC;

-- Query 5: Growth potential. New-post likes more than 10% above average likes.
-- Accounts with NULL new_post_avg_like are excluded automatically. Expected: 13 rows
SELECT channel_info, avg_likes, new_post_avg_like
FROM influencers
WHERE new_post_avg_like > avg_likes * 1.1
ORDER BY new_post_avg_like DESC;

-- Query 6: Average influence score by country
-- Expected: 26 rows. Italy, Canada and Australia are highest (86).
SELECT
    country,
    COUNT(*)             AS influencers,
    AVG(influence_score) AS avg_influence_score
FROM influencers
GROUP BY country
ORDER BY avg_influence_score DESC;
