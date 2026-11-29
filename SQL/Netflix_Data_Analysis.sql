CREATE DATABASE netflix_db;

USE netflix_db;
CREATE TABLE netflix (
    show_id VARCHAR(10) PRIMARY KEY,
    type VARCHAR(20),
    title VARCHAR(255),
    director TEXT,
    `cast` TEXT,
    country TEXT,
    date_added VARCHAR(50),
    release_year INT,
    rating VARCHAR(20),
    duration VARCHAR(30),
    listed_in TEXT,
    description TEXT
);

CREATE TABLE netflix_content_costs (
    show_id VARCHAR(10) PRIMARY KEY,
    type VARCHAR(20),
    production_cost_million_usd DECIMAL(12,2),
    marketing_cost_million_usd DECIMAL(12,2),
    estimated_revenue_million_usd DECIMAL(12,2)
);


CREATE TABLE netflix_viewership (
    show_id VARCHAR(10) PRIMARY KEY,
    type VARCHAR(20),
    release_year INT,
    total_views_millions DECIMAL(12,2),
    avg_watch_time_minutes DECIMAL(10,2),
    peak_region VARCHAR(100)
);



load data local infile "C:/Users/rutik/Downloads/Netflix dataset-20261126T074453Z-1-001/Netflix dataset/netflix_content_costs.csv"
into table netflix_content_costs
fields terminated by ','
ignore 1 lines;

load data local infile "C:/Users/rutik/Downloads/Netflix dataset-20261126T074453Z-1-001/Netflix dataset/netflix_viewership.csv"
into table netflix_viewership
fields terminated by ','
ignore 1 lines;



LOAD DATA LOCAL INFILE
'C:/Users/rutik/Downloads/Netflix dataset-20261126T074453Z-1-001/Netflix dataset/netflix.csv'
INTO TABLE netflix
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SELECT COUNT(*) FROM netflix;

SELECT * FROM netflix
WHERE show_id = 's1';

SELECT COUNT(*) FROM netflix;
SELECT COUNT(*) FROM netflix_content_costs;
SELECT COUNT(*) FROM netflix_viewership;

DESC netflix;

   
   SELECT
    SUM(CASE WHEN show_id IS NULL OR TRIM(show_id) = ''
        THEN 1 ELSE 0 END) AS missing_show_id,

    SUM(CASE WHEN type IS NULL OR TRIM(type) = ''
        THEN 1 ELSE 0 END) AS missing_type,

    SUM(CASE WHEN title IS NULL OR TRIM(title) = ''
        THEN 1 ELSE 0 END) AS missing_title,

    SUM(CASE WHEN director IS NULL OR TRIM(director) = ''
        THEN 1 ELSE 0 END) AS missing_director,

    SUM(CASE WHEN `cast` IS NULL OR TRIM(`cast`) = ''
        THEN 1 ELSE 0 END) AS missing_cast,

    SUM(CASE WHEN country IS NULL OR TRIM(country) = ''
        THEN 1 ELSE 0 END) AS missing_country,

    SUM(CASE WHEN date_added IS NULL OR TRIM(date_added) = ''
        THEN 1 ELSE 0 END) AS missing_date,

    SUM(CASE WHEN release_year IS NULL
        THEN 1 ELSE 0 END) AS missing_release_year,

    SUM(CASE WHEN rating IS NULL OR TRIM(rating) = ''
        THEN 1 ELSE 0 END) AS missing_rating,

    SUM(CASE WHEN duration IS NULL OR TRIM(duration) = ''
        THEN 1 ELSE 0 END) AS missing_duration,

    SUM(CASE WHEN listed_in IS NULL OR TRIM(listed_in) = ''
        THEN 1 ELSE 0 END) AS missing_genre,

    SUM(CASE WHEN description IS NULL OR TRIM(description) = ''
        THEN 1 ELSE 0 END) AS missing_description

FROM netflix;

SELECT
    show_id,
    director AS old_value,
    NULLIF(TRIM(director), '') AS cleaned_value
FROM netflix
WHERE director IS NULL
   OR TRIM(director) = ''
LIMIT 10;


   
   SET SQL_SAFE_UPDATES = 0;
   UPDATE netflix
SET director = NULLIF(TRIM(director), '')
WHERE director IS NULL
   OR TRIM(director) = '';
   
   SET SQL_SAFE_UPDATES = 1;
   
   SELECT
    COUNT(*) AS total_records,
    COUNT(director) AS available_directors,
    SUM(CASE WHEN director IS NULL
        THEN 1 ELSE 0 END) AS missing_directors
FROM netflix;

SET SQL_SAFE_UPDATES = 0;
UPDATE netflix
SET `cast` = NULLIF(TRIM(`cast`), '')
WHERE TRIM(`cast`) = '';
UPDATE netflix
SET country = NULLIF(TRIM(country), '')
WHERE TRIM(country) = '';
SET SQL_SAFE_UPDATES = 1;
SELECT
    COUNT(*) AS total_records,
    COUNT(`cast`) AS available_cast,
    COUNT(*) - COUNT(`cast`) AS missing_cast,
    COUNT(country) AS available_country,
    COUNT(*) - COUNT(country) AS missing_country
FROM netflix;

SELECT
    show_id,
    title,
    type,
    rating,
    duration
FROM netflix
WHERE duration IS NULL
   OR TRIM(duration) = '';
   
UPDATE netflix
SET duration = rating,
    rating = NULL
WHERE show_id IN ('s5542', 's5795', 's5814')
AND rating LIKE '%min';

SELECT COUNT(*) AS missing_duration
FROM netflix
WHERE duration IS NULL
   OR TRIM(duration) = '';
   
   SELECT show_id, title, rating, duration
FROM netflix
WHERE rating IS NULL
   OR TRIM(rating) = '';
   SET SQL_SAFE_UPDATES = 0;
   UPDATE netflix
SET rating = NULLIF(TRIM(rating), '')
WHERE TRIM(rating) = '';
SET SQL_SAFE_UPDATES = 1;
SELECT
    COUNT(*) AS total_records,
    COUNT(rating) AS available_ratings,
    COUNT(*) - COUNT(rating) AS missing_ratings
FROM netflix;
SELECT
    show_id,
    date_added AS old_date,
    STR_TO_DATE(
        NULLIF(TRIM(date_added), ''),
        '%M %d, %Y'
    ) AS new_date
FROM netflix
LIMIT 10;

SELECT show_id, date_added
FROM netflix
WHERE NULLIF(TRIM(date_added), '') IS NOT NULL
AND STR_TO_DATE(TRIM(date_added), '%M %d, %Y') IS NULL;
SET SQL_SAFE_UPDATES = 0;
UPDATE netflix
SET date_added = STR_TO_DATE(
    NULLIF(TRIM(date_added), ''),
    '%M %d, %Y'
);
SET SQL_SAFE_UPDATES = 1;
ALTER TABLE netflix
MODIFY COLUMN date_added DATE;
DESC netflix;

SELECT
    COUNT(*) AS total_records,
    COUNT(date_added) AS available_dates,
    COUNT(*) - COUNT(date_added) AS missing_dates
FROM netflix;

SELECT
    show_id,
    COUNT(*) AS duplicate_count
FROM netflix
GROUP BY show_id
HAVING COUNT(*) > 1;
SELECT
    title,
    type,
    release_year,
    COUNT(*) AS duplicate_count
FROM netflix
GROUP BY title, type, release_year
HAVING COUNT(*) > 1;

SELECT *
FROM netflix
WHERE (title, type, release_year) IN
(
    SELECT title, type, release_year
    FROM netflix
    GROUP BY title, type, release_year
    HAVING COUNT(*) > 1
)
ORDER BY title, show_id;


--
SELECT *
FROM netflix_content_costs
LIMIT 5;
SELECT
    COUNT(*) AS total_records,

    COUNT(*) - COUNT(show_id)
        AS missing_show_id,

    COUNT(*) - COUNT(NULLIF(TRIM(type), ''))
        AS missing_type,

    COUNT(*) - COUNT(production_cost_million_usd)
        AS missing_production_cost,

    COUNT(*) - COUNT(marketing_cost_million_usd)
        AS missing_marketing_cost,

    COUNT(*) - COUNT(estimated_revenue_million_usd)
        AS missing_revenue

FROM netflix_content_costs;

SELECT *
FROM netflix_content_costs
WHERE production_cost_million_usd < 0
   OR marketing_cost_million_usd < 0
   OR estimated_revenue_million_usd < 0;
   SELECT
    MIN(production_cost_million_usd) AS min_production,
    MAX(production_cost_million_usd) AS max_production,

    MIN(marketing_cost_million_usd) AS min_marketing,
    MAX(marketing_cost_million_usd) AS max_marketing,

    MIN(estimated_revenue_million_usd) AS min_revenue,
    MAX(estimated_revenue_million_usd) AS max_revenue
FROM netflix_content_costs;

SELECT
    show_id,
    production_cost_million_usd,
    marketing_cost_million_usd,
    production_cost_million_usd +
    marketing_cost_million_usd AS total_cost
FROM netflix_content_costs
LIMIT 10;

WITH financial_data AS
(
    SELECT
        show_id,
        type,
        production_cost_million_usd +
        marketing_cost_million_usd AS total_cost,

        estimated_revenue_million_usd AS revenue

    FROM netflix_content_costs
)

SELECT
    show_id,
    type,
    total_cost,
    revenue,
    revenue - total_cost AS profit,

    ROUND(
        (revenue - total_cost) /
        NULLIF(revenue, 0) * 100, 2
    ) AS profit_margin,

    ROUND(
        (revenue - total_cost) /
        NULLIF(total_cost, 0) * 100, 2
    ) AS ROI

FROM financial_data
LIMIT 10;

--
DESC netflix_viewership;
SELECT *
FROM netflix_viewership
LIMIT 5;
SELECT COUNT(*) AS total_records
FROM netflix_viewership;


SELECT
    COUNT(*) AS total_records,

    COUNT(*) - COUNT(NULLIF(TRIM(show_id), ''))
        AS missing_show_id,

    COUNT(*) - COUNT(NULLIF(TRIM(type), ''))
        AS missing_type,

    COUNT(*) - COUNT(release_year)
        AS missing_release_year,

    COUNT(*) - COUNT(total_views_millions)
        AS missing_views,

    COUNT(*) - COUNT(avg_watch_time_minutes)
        AS missing_watch_time,

    COUNT(*) - COUNT(NULLIF(TRIM(peak_region), ''))
        AS missing_region

FROM netflix_viewership;
SELECT *
FROM netflix_viewership
WHERE total_views_millions < 0
   OR avg_watch_time_minutes < 0;
   
   SELECT
    MIN(total_views_millions) AS min_views,
    MAX(total_views_millions) AS max_views,

    MIN(avg_watch_time_minutes) AS min_watch_time,
    MAX(avg_watch_time_minutes) AS max_watch_time

FROM netflix_viewership;
SELECT
    peak_region,
    COUNT(*) AS total_content
FROM netflix_viewership
GROUP BY peak_region
ORDER BY total_content DESC;
SELECT DISTINCT type
FROM netflix_viewership;

SELECT
    'netflix' AS table_name,
    COUNT(*) AS total_records,
    COUNT(DISTINCT show_id) AS unique_ids
FROM netflix

UNION ALL

SELECT
    'netflix_content_costs',
    COUNT(*),
    COUNT(DISTINCT show_id)
FROM netflix_content_costs

UNION ALL

SELECT
    'netflix_viewership',
    COUNT(*),
    COUNT(DISTINCT show_id)
FROM netflix_viewership;

SELECT n.show_id
FROM netflix n
LEFT JOIN netflix_content_costs c
ON n.show_id = c.show_id
WHERE c.show_id IS NULL;
SELECT n.show_id
FROM netflix n
LEFT JOIN netflix_viewership v
ON n.show_id = v.show_id
WHERE v.show_id IS NULL;
SELECT c.show_id
FROM netflix_content_costs c
LEFT JOIN netflix n
ON c.show_id = n.show_id
WHERE n.show_id IS NULL;
SELECT v.show_id
FROM netflix_viewership v
LEFT JOIN netflix n
ON v.show_id = n.show_id
WHERE n.show_id IS NULL;
ALTER TABLE netflix_content_costs
ADD CONSTRAINT fk_content_costs
FOREIGN KEY (show_id)
REFERENCES netflix(show_id);
ALTER TABLE netflix_viewership
ADD CONSTRAINT fk_viewership
FOREIGN KEY (show_id)
REFERENCES netflix(show_id);

SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'netflix_db'
AND REFERENCED_TABLE_NAME IS NOT NULL;

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'netflix_db'
AND CONSTRAINT_NAME = 'PRIMARY';

SELECT
    n.show_id,
    n.title,
    n.type,
    n.release_year,
    n.country,
    n.listed_in,

    c.production_cost_million_usd,
    c.marketing_cost_million_usd,
    c.estimated_revenue_million_usd,

    v.total_views_millions,
    v.avg_watch_time_minutes,
    v.peak_region

FROM netflix n

INNER JOIN netflix_content_costs c
    ON n.show_id = c.show_id

INNER JOIN netflix_viewership v
    ON n.show_id = v.show_id

LIMIT 10;

SELECT COUNT(*) AS total_joined_records
FROM netflix n

INNER JOIN netflix_content_costs c
    ON n.show_id = c.show_id

INNER JOIN netflix_viewership v
    ON n.show_id = v.show_id;
    



CREATE OR REPLACE VIEW netflix_analysis_view AS

SELECT
    n.show_id,
    n.title,
    n.type,
    n.director,
    n.`cast`,
    n.country,
    n.date_added,
    n.release_year,
    n.rating,
    n.duration,
    n.listed_in,
    n.description,

    c.production_cost_million_usd,
    c.marketing_cost_million_usd,
    c.estimated_revenue_million_usd,

    v.total_views_millions,
    v.avg_watch_time_minutes,
    v.peak_region,

    -- Total Cost
    (c.production_cost_million_usd +
     c.marketing_cost_million_usd) AS total_cost,

    -- Estimated Profit
    (c.estimated_revenue_million_usd -
     c.production_cost_million_usd -
     c.marketing_cost_million_usd) AS profit,

    -- Profit Margin
    ROUND(
        (c.estimated_revenue_million_usd -
         c.production_cost_million_usd -
         c.marketing_cost_million_usd)
        / NULLIF(c.estimated_revenue_million_usd, 0)
        * 100, 2
    ) AS profit_margin,

    -- Return on Investment
    ROUND(
        (c.estimated_revenue_million_usd -
         c.production_cost_million_usd -
         c.marketing_cost_million_usd)
        / NULLIF(
            c.production_cost_million_usd +
            c.marketing_cost_million_usd, 0
        ) * 100, 2
    ) AS ROI

FROM netflix n

INNER JOIN netflix_content_costs c
    ON n.show_id = c.show_id

INNER JOIN netflix_viewership v
    ON n.show_id = v.show_id;
    
    SELECT
    show_id,
    title,
    type,
    total_cost,
    estimated_revenue_million_usd,
    profit,
    profit_margin,
    ROI
FROM netflix_analysis_view
LIMIT 10;

SELECT *
FROM netflix_analysis_view
LIMIT 10;

SELECT COUNT(*) AS total_records
FROM netflix_analysis_view;


-- =============================================
-- NETFLIX DATA ANALYSIS PROJECT
-- MANDATORY BUSINESS QUESTIONS
-- =============================================

USE netflix_db;

-- Q1. Count the number of Movies vs TV Shows
SELECT
    type,
    COUNT(*) AS total_content
FROM netflix
GROUP BY type;


-- Q2. Find the most common rating for movies and TV shows

WITH rating_count AS
(
    SELECT
        type,
        rating,
        COUNT(*) AS total_content
    FROM netflix
    WHERE rating IS NOT NULL
    GROUP BY type, rating
),

ranked_rating AS
(
    SELECT
        type,
        rating,
        total_content,
        DENSE_RANK() OVER(
            PARTITION BY type
            ORDER BY total_content DESC
        ) AS rating_rank
    FROM rating_count
)

SELECT
    type,
    rating,
    total_content
FROM ranked_rating
WHERE rating_rank = 1;

-- Q3. List all movies released in a specific year (2020)

select title , release_year from netflix 
where release_year=2020 and type='Movie';

-- Q4. Find the top 5 countries with the most content on Netflix

WITH numbers AS
(
    SELECT ROW_NUMBER() OVER(
        ORDER BY show_id
    ) AS n
    FROM netflix
    LIMIT 100
),
countries AS
(
    SELECT
        show_id,
        TRIM(SUBSTRING_INDEX(
            SUBSTRING_INDEX(country, ',', n),
            ',', -1
        )) AS country_name
    FROM netflix
    CROSS JOIN numbers
    WHERE n <= LENGTH(country)
             - LENGTH(REPLACE(country, ',', '')) + 1
)
SELECT
    country_name,
    COUNT(DISTINCT show_id) AS total_content
FROM countries
WHERE country_name <> ''
GROUP BY country_name
ORDER BY total_content DESC
LIMIT 5;


-- Q5. Identify the longest movie

SELECT
    title,
    duration
FROM netflix
WHERE type = 'Movie'
ORDER BY CAST(
    SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED
) DESC
LIMIT 1;


-- Q6. Find content added in the last 5 years

SELECT *
FROM netflix
WHERE date_added >= DATE_SUB(
    (SELECT MAX(date_added) FROM netflix),
    INTERVAL 5 YEAR
);


-- Q7. Find all the movies/TV shows by director 'Rajiv Chilaka'

SELECT
    title,
    type,
    director,
    release_year
FROM netflix
WHERE director LIKE '%Rajiv Chilaka%';


-- Q8. List all TV shows with more than 5 seasons

SELECT
    title,
    type,
    duration
FROM netflix
WHERE type = 'TV Show'
AND CAST(
    SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED
) > 5;


-- Q9. Count the number of content items in each genre

WITH numbers AS
(
    SELECT ROW_NUMBER() OVER(
        ORDER BY show_id
    ) AS n
    FROM netflix
    LIMIT 100
),
genres AS
(
    SELECT
        show_id,
        TRIM(SUBSTRING_INDEX(
            SUBSTRING_INDEX(listed_in, ',', n),
            ',', -1
        )) AS genre
    FROM netflix
    CROSS JOIN numbers
    WHERE n <= LENGTH(listed_in)
             - LENGTH(REPLACE(listed_in, ',', '')) + 1
)
SELECT
    genre,
    COUNT(DISTINCT show_id) AS total_content
FROM genres
WHERE genre <> ''
GROUP BY genre
ORDER BY total_content DESC;


-- Q10. Find the top 5 years with the highest content
-- release in India, along with the average yearly release

WITH yearly_content AS
(
    SELECT
        release_year,
        COUNT(*) AS total_content
    FROM netflix
    WHERE FIND_IN_SET(
        'India', REPLACE(country, ', ', ',')
    ) > 0
    GROUP BY release_year
)
SELECT
    release_year,
    total_content,
    ROUND(
        AVG(total_content) OVER(), 2
    ) AS avg_yearly_content
FROM yearly_content
ORDER BY total_content DESC
LIMIT 5;


-- Q11. List all movies that are documentaries

SELECT
    title,
    type,
    listed_in
FROM netflix
WHERE type = 'Movie'
AND listed_in LIKE '%Documentaries%';


-- Q12. Find all content without a director

SELECT
    show_id,
    title,
    type,
    director
FROM netflix
WHERE director IS NULL
OR TRIM(director) = '';


-- Q13. Find how many movies actor 'Salman Khan'
-- appeared in the last 10 years

SELECT COUNT(*) AS total_movies
FROM netflix
WHERE type = 'Movie'
AND `cast` LIKE '%Salman Khan%'
AND release_year >= (
    SELECT MAX(release_year) - 9
    FROM netflix
);

-- Q14. Find the top 10 actors who have appeared
-- in the highest number of movies produced in India

WITH numbers AS
(
    SELECT ROW_NUMBER() OVER(ORDER BY show_id) AS n
    FROM netflix
    ORDER BY show_id
    LIMIT 100
),
actors AS
(
    SELECT DISTINCT
        show_id,
        TRIM(SUBSTRING_INDEX(
            SUBSTRING_INDEX(`cast`, ',', n), ',', -1
        )) AS actor_name
    FROM netflix
    CROSS JOIN numbers
    WHERE type = 'Movie'
    AND country LIKE '%India%'
)
SELECT
    actor_name,
    COUNT(*) AS total_movies
FROM actors
WHERE actor_name IS NOT NULL
AND actor_name <> ''
GROUP BY actor_name
ORDER BY total_movies DESC
LIMIT 10;

-- Q15. Categorize content as 'Bad' and 'Good'
-- based on keywords in the description

SELECT
    CASE
        WHEN LOWER(description) LIKE '%kill%'
          OR LOWER(description) LIKE '%violence%'
        THEN 'Bad'
        ELSE 'Good'
    END AS content_category,

    COUNT(*) AS total_content

FROM netflix
GROUP BY content_category;


-- Q16. Find the top 3 most profitable titles
-- for each content type released after 2018

WITH ranking AS
(
    SELECT
        title,
        type,
        release_year,
        production_cost_million_usd,
        marketing_cost_million_usd,
        estimated_revenue_million_usd,
        profit,

        ROW_NUMBER() OVER(
            PARTITION BY type
            ORDER BY profit DESC, show_id
        ) AS profit_rank

    FROM netflix_analysis_view
    WHERE release_year > 2018
)
SELECT *
FROM ranking
WHERE profit_rank <= 3
ORDER BY type, profit_rank;


-- Q17. Among titles with above-average watch time,
-- find the country with the highest total views
-- and its top contributing title

WITH numbers AS
(
    SELECT ROW_NUMBER() OVER(ORDER BY show_id) AS n
    FROM netflix
    ORDER BY show_id
    LIMIT 100
),
content AS
(
    SELECT DISTINCT
        show_id,
        title,
        TRIM(SUBSTRING_INDEX(
            SUBSTRING_INDEX(country, ',', n), ',', -1
        )) AS country_name,
        total_views_millions
    FROM netflix_analysis_view
    CROSS JOIN numbers
    WHERE avg_watch_time_minutes > (
        SELECT AVG(avg_watch_time_minutes)
        FROM netflix_analysis_view
    )
),
top_country AS
(
    SELECT
        country_name,
        SUM(total_views_millions) AS total_views
    FROM content
    WHERE country_name IS NOT NULL
    AND country_name <> ''
    GROUP BY country_name
    ORDER BY total_views DESC, country_name
    LIMIT 1
)
SELECT
    c.country_name,
    t.total_views AS country_total_views,
    c.title AS top_title,
    c.total_views_millions AS title_views
FROM content c
JOIN top_country t
ON c.country_name = t.country_name
ORDER BY c.total_views_millions DESC, c.show_id
LIMIT 1;



-- Additional Business Insights

-- Q1. Find the top 10 titles with the highest ROI

SELECT
    title,
    type,
    total_cost,
    estimated_revenue_million_usd,
    profit,
    ROI
FROM netflix_analysis_view
WHERE total_cost > 0
ORDER BY ROI DESC
LIMIT 10;

-- Q2. Identify loss-making content

SELECT
    title,
    type,
    total_cost,
    estimated_revenue_million_usd,
    profit,
    ROI
FROM netflix_analysis_view
WHERE profit < 0
ORDER BY profit ASC;


-- Q3. Compare Movie vs TV Show financial performance
SELECT
    type,
    COUNT(*) AS total_content,
    SUM(total_cost) AS total_investment,
    SUM(estimated_revenue_million_usd) AS total_revenue,
    SUM(profit) AS total_profit,
    ROUND(AVG(profit), 2) AS avg_profit
FROM netflix_analysis_view
GROUP BY type
ORDER BY total_profit DESC;


