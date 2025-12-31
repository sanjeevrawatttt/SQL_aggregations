use world;

-- Question 1 : Count how many cities are there in each country?
-- Answer 1 :

select * from city;
select * from country;

SELECT country_code, country_name, COUNT(city_name) AS total_cities
FROM country c
JOIN city ci ON c.country_code = ci.countrycode
GROUP BY country_code, country_name;

-- Question 2 : Display all continents having more than 30 countries.
-- Answer 2 :

SELECT continent, COUNT(country_code) AS total_country
FROM country
GROUP BY continent
HAVING COUNT(country_code) > 30;

-- Question 3 : List regions whose total population exceeds 200 million.
-- Answer 3 :
SELECT region, SUM(population) AS total_population
FROM country
GROUP BY region
HAVING SUM(population) > 200000000;

-- Question 4 : Find the top 5 continents by average GNP per country.
-- Answer 4 : select * from country;
SELECT continent,AVG(GNP) AS Avg_gnp_per_country
FROM country
GROUP BY continent
ORDER BY avg_gnp_per_country DESC
LIMIT 5;

-- Question 5 : Find the total number of official languages spoken in each continent.
-- Answer 5 :
SELECT c.continent,
COUNT(DISTINCT cl.language) AS total_official_languages,
COUNT(DISTINCT c.country_code) AS total_countries
FROM country c JOIN countrylanguage cl 
ON c.country_code = cl.countrycode
WHERE cl.isofficial = 'T'
GROUP BY c.continent;

-- Question 6 : Find the maximum and minimum GNP for each continent.
-- Answer 6 :
SELECT continent,MAX(gnp) AS max_gnp,MIN(gnp) AS min_gnp FROM country
GROUP BY continent
ORDER BY continent;

-- Question 7 :  Find the country with the highest average city population.
-- Answer 7 :select * from city;
SELECT c.country_name AS country,AVG(ci.city_pop) AS avg_city_population
FROM country c JOIN city ci 
ON c.country_code = ci.countrycode
GROUP BY c.country_name
ORDER BY avg_city_population DESC
LIMIT 1;

-- Question 8 : List continents where the average city population is greater than 200,000.
-- Answer 8 :
SELECT c.continent,AVG(ci.city_pop) AS avg_city_population
FROM country c
JOIN city ci ON c.country_code = ci.countrycode
GROUP BY c.continent
HAVING AVG(ci.city_pop) > 200000
ORDER BY avg_city_population DESC;

-- Question 9 : Find the total population and average life expectancy for each continent, ordered by average life expectancy descending.
-- Answer 9 :
SELECT continent,SUM(population) AS total_population,
AVG(lifeexpectancy) AS avg_life_expectancy
FROM country
GROUP BY continent
ORDER BY avg_life_expectancy DESC;

-- Question 10 : Find the top 3 continents with the highest average life expectancy, but only include those where the total population is over 200 million.
-- Answer 10 :
SELECT continent,AVG(lifeexpectancy) AS avg_life_expectancy,
SUM(population) AS total_population
FROM 
country
GROUP BY continent
HAVING SUM(population) > 200000000
ORDER BY 
avg_life_expectancy DESC 
LIMIT 3;
