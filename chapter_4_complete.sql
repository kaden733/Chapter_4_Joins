--How many rows are in the athletes table? How many distinct athlete ids?
--Rows:4216 
--Distinct athlete id:4215
SELECT DISTINCT(id)
FROM athletes;

--Which years are represented in the summer_games, winter_games, and country_stats tables?
SELECT DISTINCT year
FROM summer_games;

SELECT DISTINCT year
FROM winter_games;

SELECT DISTINCT year
FROM country_stats;

SELECT DISTINCT summer_games.year, winter_games.year, country_stats.year
FROM summer_games
FULL JOIN winter_games
USING(year)
FULL JOIN country_stats
ON winter_games.year = country_stats.year::DATE;

SELECT year
FROM summer_games
UNION
SELECT year
FROM winter_games
UNION
SELECT year::DATE
FROM country_stats;

--How many distinct countries are represented in the countries and country_stats table?
--203
SELECT COUNT(DISTINCT c.id), COUNT(DISTINCT cs.country_id)
FROM countries AS c
INNER JOIN country_stats AS cs
ON c.id = cs.country_id;

--How many distinct events are in the winter_games and summer_games table?
--0 or 127
SELECT COUNT(DISTINCT event)
FROM winter_games
INNER JOIN summer_games
USING (event);

SELECT COUNT(DISTINCT event) AS distinct_events
FROM (
SELECT event FROM winter_games
UNION
SELECT event FROM summer_games);

--Count the number of athletes who participated in the summer games for each country. Your output should have country name and number of athletes in their own columns. Did any country have no athletes?

SELECT country, COUNT(DISTINCT athlete_id) AS total_athletes
FROM countries
LEFT JOIN summer_games 
ON countries.id = summer_games.country_id
GROUP BY country 
ORDER BY total_athletes

SELECT
c.country AS country_name, COUNT(DISTINCT sg.athlete_id) AS number_of_athletes
FROM countries AS c
LEFT JOIN summer_games AS sg
ON c.id = sg.country_id
GROUP BY c.country
ORDER BY number_of_athletes ASC;

--Write a query to list countries by total bronze medals, with the highest totals at the top and nulls at the bottom.
--Adjust the query to only return the country with the most bronze medals

SELECT c.country AS country_name,
SUM(sg.bronze) + SUM(wg.bronze) AS total_bronze
FROM countries AS c
LEFT JOIN winter_games AS wg
ON wg.country_id = c.id
LEFT JOIN summer_games AS sg
ON sg.country_id = c.id
GROUP BY c.country
ORDER BY total_bronze DESC NULLS LAST
LIMIT 1;

--Calculate the average population in the country_stats table for countries in the winter_games. This will require 2 joins.
--First query gives you country names and the average population
--Second query returns only countries that participated in the winter_games

SELECT c.country, ROUND(AVG(CAST(pop_in_millions AS NUMERIC)),3) AS avg_pop
FROM countries AS c
INNER JOIN country_stats AS CS
ON c.id = cs.country_id
GROUP BY c.country
ORDER BY avg_pop DESC NULLs LAST;


SELECT c.country
FROM winter_games AS wg
INNER JOIN countries AS c
ON wg.country_id = c.id
GROUP BY c.country;

SELECT c.country, ROUND(AVG(CAST(pop_in_millions AS NUMERIC)),3) AS avg_pop
FROM winter_games AS wg
INNER JOIN countries AS c
ON wg.country_id = c.id
INNER JOIN country_stats AS CS
ON c.id = cs.country_id
GROUP BY c.country
ORDER BY avg_pop DESC;

--Identify countries where the population decreased from 2000 to 2006.

SELECT country, a.year, a.pop_in_millions, b.year, b.pop_in_millions
FROM country_stats AS a 
JOIN country_stats AS b
ON a.country_id = b.country_id
JOIN countries
ON a.country_id = countries.id
WHERE a.year = '2000-01-01' AND b.year = '2006-01-01'
AND a.pop_in_millions::NUMERIC > b.pop_in_millions::NUMERIC;



















