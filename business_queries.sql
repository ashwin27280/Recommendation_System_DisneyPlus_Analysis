--Q1. What were the top 10 highest-rated titles in each release year?

WITH ranked_titles AS (

    SELECT
        title,
        type,
        release_year,
        genre,
        imdb_score,

        RANK() OVER (
            PARTITION BY release_year
            ORDER BY imdb_score DESC
        ) AS rating_rank

    FROM titles

    WHERE imdb_score IS NOT NULL
)

SELECT
    title,
    type,
    release_year,
    genre,
    imdb_score,
    rating_rank

FROM ranked_titles

WHERE rating_rank <= 10

ORDER BY
    release_year,
    rating_rank;



--Q2. Who are the top 3 highest-rated titles in each genre?

WITH genre_rankings AS (

    SELECT
        title,
        type,
        genre,
        release_year,
        imdb_score,

        DENSE_RANK() OVER (
            PARTITION BY genre
            ORDER BY imdb_score DESC
        ) AS genre_rank

    FROM titles

    WHERE
        genre IS NOT NULL
        AND imdb_score IS NOT NULL
)

SELECT
    title,
    type,
    genre,
    release_year,
    imdb_score,
    genre_rank

FROM genre_rankings

WHERE genre_rank <= 3

ORDER BY
    genre,
    genre_rank;


--Q3. Which titles rate higher than the average for their genre?

WITH genre_average AS (

    SELECT
        genre,
        AVG(imdb_score) AS avg_genre_rating

    FROM titles

    WHERE
        genre IS NOT NULL
        AND imdb_score IS NOT NULL

    GROUP BY genre
)

SELECT
    t.title,
    t.type,
    t.genre,
    t.imdb_score,
    ROUND(g.avg_genre_rating, 2) AS avg_genre_rating,

    ROUND(
        t.imdb_score - g.avg_genre_rating,
        2
    ) AS rating_above_genre_avg

FROM titles t

JOIN genre_average g
    ON t.genre = g.genre

WHERE
    t.imdb_score > g.avg_genre_rating

ORDER BY
    rating_above_genre_avg DESC;


--Q4. How has the average IMDb rating moved from year to year?

WITH yearly_rating AS (

    SELECT
        release_year,

        ROUND(
            AVG(imdb_score),
            2
        ) AS avg_imdb_rating

    FROM titles

    WHERE imdb_score IS NOT NULL

    GROUP BY release_year
),

yearly_change AS (

    SELECT
        release_year,
        avg_imdb_rating,

        LAG(avg_imdb_rating) OVER (
            ORDER BY release_year
        ) AS previous_year_rating

    FROM yearly_rating
)

SELECT
    release_year,
    avg_imdb_rating,
    previous_year_rating,

    ROUND(
        avg_imdb_rating - previous_year_rating,
        2
    ) AS rating_change

FROM yearly_change

ORDER BY release_year;



--Q5. Which genres saw the biggest jump in average rating compared to the year before?

WITH genre_yearly_rating AS (

    SELECT
        genre,
        release_year,

        ROUND(
            AVG(imdb_score),
            2
        ) AS avg_rating

    FROM titles

    WHERE
        genre IS NOT NULL
        AND imdb_score IS NOT NULL

    GROUP BY
        genre,
        release_year
),

genre_rating_change AS (

    SELECT
        genre,
        release_year,
        avg_rating,

        LAG(avg_rating) OVER (
            PARTITION BY genre
            ORDER BY release_year
        ) AS previous_year_rating

    FROM genre_yearly_rating
)

SELECT
    genre,
    release_year,
    avg_rating,
    previous_year_rating,

    ROUND(
        avg_rating - previous_year_rating,
        2
    ) AS rating_change

FROM genre_rating_change

WHERE previous_year_rating IS NOT NULL

ORDER BY
    rating_change DESC;


--Q6. Which titles land in the top 10% by vote count within their release year?

WITH popularity_buckets AS (

    SELECT
        title,
        type,
        release_year,
        imdb_score,
        imdb_votes,

        NTILE(10) OVER (
            PARTITION BY release_year
            ORDER BY imdb_votes DESC
        ) AS vote_decile

    FROM titles

    WHERE
        imdb_votes IS NOT NULL
        AND release_year IS NOT NULL
)

SELECT
    title,
    type,
    release_year,
    imdb_score,
    imdb_votes,
    vote_decile

FROM popularity_buckets

WHERE vote_decile = 1

ORDER BY
    release_year,
    imdb_votes DESC;



--Q7. What share of each year's releases were movies versus TV shows?

WITH yearly_content AS (

    SELECT
        release_year,

        COUNT(*) AS total_titles,

        SUM(
            CASE
                WHEN type = 'MOVIE' THEN 1
                ELSE 0
            END
        ) AS movie_count,

        SUM(
            CASE
                WHEN type = 'SHOW' THEN 1
                ELSE 0
            END
        ) AS show_count

    FROM titles

    GROUP BY release_year
)

SELECT
    release_year,
    total_titles,
    movie_count,
    show_count,

    ROUND(
        movie_count * 100.0 / NULLIF(total_titles, 0),
        2
    ) AS movie_percentage,

    ROUND(
        show_count * 100.0 / NULLIF(total_titles, 0),
        2
    ) AS show_percentage

FROM yearly_content

ORDER BY release_year;



--Q8. Which production countries have the strongest average rating, looking only at countries with at least 10 titles to their name?

WITH country_performance AS (

    SELECT
        production_country,

        COUNT(*) AS title_count,

        ROUND(
            AVG(imdb_score),
            2
        ) AS avg_imdb_rating

    FROM titles

    WHERE
        production_country IS NOT NULL
        AND imdb_score IS NOT NULL

    GROUP BY production_country

    HAVING COUNT(*) >= 10
),

country_ranking AS (

    SELECT
        production_country,
        title_count,
        avg_imdb_rating,

        RANK() OVER (
            ORDER BY avg_imdb_rating DESC
        ) AS country_rank

    FROM country_performance
)

SELECT
    production_country,
    title_count,
    avg_imdb_rating,
    country_rank

FROM country_ranking

ORDER BY country_rank;



--Q9. Which titles pair a strong rating with real audience engagement?

WITH title_performance AS (

    SELECT
        title,
        type,
        release_year,
        genre,
        imdb_score,
        imdb_votes,

        (
            imdb_score *
            LN(imdb_votes + 1)
        ) AS rating_engagement_score

    FROM titles

    WHERE
        imdb_score IS NOT NULL
        AND imdb_votes IS NOT NULL
        AND imdb_votes > 0
),

ranked_performance AS (

    SELECT
        *,
        
        RANK() OVER (
            ORDER BY rating_engagement_score DESC
        ) AS performance_rank

    FROM title_performance
)

SELECT
    title,
    type,
    release_year,
    genre,
    imdb_score,
    imdb_votes,

    ROUND(
        rating_engagement_score,
        2
    ) AS rating_engagement_score,

    performance_rank

FROM ranked_performance

WHERE performance_rank <= 20

ORDER BY performance_rank;



--Q10. Which titles beat their genre average on both rating and engagement?


WITH genre_benchmarks AS (

    SELECT
        genre,

        AVG(imdb_score) AS avg_genre_rating,

        AVG(imdb_votes) AS avg_genre_votes

    FROM titles

    WHERE
        genre IS NOT NULL
        AND imdb_score IS NOT NULL
        AND imdb_votes IS NOT NULL

    GROUP BY genre
),

title_comparison AS (

    SELECT
        t.title,
        t.type,
        t.release_year,
        t.genre,
        t.imdb_score,
        t.imdb_votes,

        g.avg_genre_rating,
        g.avg_genre_votes,

        CASE
            WHEN t.imdb_score > g.avg_genre_rating
            THEN 1
            ELSE 0
        END AS above_rating_benchmark,

        CASE
            WHEN t.imdb_votes > g.avg_genre_votes
            THEN 1
            ELSE 0
        END AS above_engagement_benchmark

    FROM titles t

    JOIN genre_benchmarks g
        ON t.genre = g.genre

    WHERE
        t.imdb_score IS NOT NULL
        AND t.imdb_votes IS NOT NULL
),

high_performers AS (

    SELECT
        *,
        
        (
            above_rating_benchmark
            +
            above_engagement_benchmark
        ) AS performance_score

    FROM title_comparison
)

SELECT
    title,
    type,
    release_year,
    genre,
    ROUND(imdb_score, 2) AS imdb_score,
    ROUND(avg_genre_rating, 2) AS avg_genre_rating,
    imdb_votes,
    ROUND(avg_genre_votes, 0) AS avg_genre_votes,

    performance_score,

    RANK() OVER (
        ORDER BY
            performance_score DESC,
            imdb_score DESC,
            imdb_votes DESC
    ) AS performance_rank

FROM high_performers

WHERE performance_score = 2

ORDER BY
    performance_rank;
