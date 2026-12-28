-- Q1. Hours, songs and artists per year
SELECT year, ROUND(SUM(minutes)/60.0) AS hours,
       COUNT(DISTINCT artist) AS artists
FROM plays GROUP BY year ORDER BY year;

-- Q2. Top 5 artists each year (window function: rank restarts each year)
WITH a AS (
  SELECT year, artist, SUM(minutes)/60.0 AS hours
  FROM plays GROUP BY year, artist
), r AS (
  SELECT *, RANK() OVER (PARTITION BY year ORDER BY hours DESC) AS rnk FROM a
)
SELECT year, rnk, artist, ROUND(hours,1) AS hours FROM r
WHERE rnk <= 5 ORDER BY year, rnk;

-- Q3. Share of each year's listening from artists first heard that year (JOIN)
-- 2023 shows 100 because we start from that year and all are basically new
WITH first_heard AS (
  SELECT artist, MIN(year) AS first_year FROM plays GROUP BY artist
)
SELECT p.year,
  ROUND(100.0*SUM(CASE WHEN f.first_year = p.year THEN p.minutes ELSE 0 END)
        / SUM(p.minutes),1) AS pct_new_artists
FROM plays p JOIN first_heard f ON p.artist = f.artist
GROUP BY p.year ORDER BY p.year;

-- Q4. Listening by hour of day
SELECT hour, ROUND(SUM(minutes)/60.0) AS hours
FROM plays GROUP BY hour ORDER BY hours desc;

-- Q5. Average hours per active day, by weekday
WITH d AS (
  SELECT play_date, weekday, SUM(minutes)/60.0 AS hours
  FROM plays GROUP BY play_date, weekday
)
SELECT weekday, ROUND(AVG(hours),2) AS avg_hours FROM d
GROUP BY weekday ORDER BY avg_hours DESC;

-- Q6. Device share within each hour (window function)
SELECT hour, device,
  ROUND(100.0*SUM(minutes)/SUM(SUM(minutes)) OVER (PARTITION BY hour),1) AS pct
FROM plays GROUP BY hour, device ORDER BY hour, pct DESC;

-- Q7. Skip rate by familiarity
SELECT CASE WHEN prior_plays = 0 THEN '1. First time'
            WHEN prior_plays <= 4 THEN '2. 1-4 earlier plays'
            WHEN prior_plays <= 19 THEN '3. 5-19 earlier plays'
            ELSE '4. 20+ earlier plays' END AS familiarity,
       COUNT(*) AS plays, ROUND(100.0*AVG(is_skip),1) AS skip_pct
FROM plays GROUP BY familiarity ORDER BY familiarity;

-- Q8. Skip rate by shuffle
SELECT shuffle, COUNT(*) AS plays, ROUND(100.0*AVG(is_skip),1) AS skip_pct
FROM plays GROUP BY shuffle;

-- Q9. Skip rate by hour
SELECT hour, COUNT(*) AS plays, ROUND(100.0*AVG(is_skip),1) AS skip_pct
FROM plays GROUP BY hour ORDER BY hour;

-- Q10. Obsessions: a song played 30+ seconds at least 5 times in one day
SELECT play_date, artist, track, COUNT(*) AS plays
FROM plays WHERE minutes >= 0.5
GROUP BY play_date, artist, track HAVING COUNT(*) >= 5
ORDER BY plays DESC LIMIT 15;

-- Q11. Sessions per year and their typical size
WITH s AS (
  SELECT session_id, MIN(year) AS year, SUM(minutes) AS mins, COUNT(*) AS plays
  FROM plays GROUP BY session_id
)
SELECT year, COUNT(*) AS sessions, ROUND(AVG(mins),1) AS avg_minutes,
       ROUND(MAX(mins)/60.0,1) AS longest_hours
FROM s GROUP BY year ORDER BY year;

-- Q12. Album runs: 3+ different songs in a row from one album, shuffle off
-- LAG looks at the previous row, then the running SUM numbers each unbroken run
WITH x AS (
  SELECT *, CASE WHEN album = LAG(album) OVER w AND artist = LAG(artist) OVER w
                  AND session_id = LAG(session_id) OVER w THEN 0 ELSE 1 END AS new_run
  FROM plays WHERE minutes >= 0.5 AND shuffle = 0
  WINDOW w AS (ORDER BY played_at)
), y AS (
  SELECT *, SUM(new_run) OVER (ORDER BY played_at) AS run_id FROM x
), r AS (
  SELECT run_id, artist, album, COUNT(DISTINCT track) AS songs
  FROM y GROUP BY run_id, artist, album HAVING COUNT(DISTINCT track) >= 3
)
SELECT artist, album, COUNT(*) AS runs, SUM(songs) AS songs_heard
FROM r GROUP BY artist, album ORDER BY runs DESC LIMIT 10;

-- Q13. Likely singles versus album releases
SELECT year, ROUND(100.0*SUM(minutes*likely_single)/SUM(minutes),1) AS pct_likely_single
FROM plays GROUP BY year ORDER BY year;