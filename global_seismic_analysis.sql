USE global_seismic;
-- Q1: Top 10 strongest earthquakes

SELECT
    id,
    place,
    mag,
    depth_km,
    time
FROM earthquakes
ORDER BY mag DESC
LIMIT 10;

-- Q2: Top 10 deepest earthquakes

SELECT
    id,
    place,
    depth_km,
    mag,
    time
FROM earthquakes
ORDER BY depth_km DESC
LIMIT 10;

-- Q3: Shallow earthquakes with magnitude > 7.5

SELECT
    id,
    place,
    mag,
    depth_km,
    time
FROM earthquakes
WHERE depth_km < 50
  AND mag > 7.5
ORDER BY mag DESC;

-- Q4: Average depth per continent

SELECT
    continent,
    ROUND(AVG(depth_km), 2) AS average_depth_km
FROM earthquakes
GROUP BY continent
ORDER BY average_depth_km DESC;

-- Q5: Average magnitude per magnitude type

SELECT
    magType,
    ROUND(AVG(mag), 2) AS average_magnitude
FROM earthquakes
GROUP BY magType
ORDER BY average_magnitude DESC;

-- Q6: Year with the most earthquakes

SELECT
    YEAR(time) AS earthquake_year,
    COUNT(*) AS total_earthquakes
FROM earthquakes
GROUP BY YEAR(time)
ORDER BY total_earthquakes DESC
LIMIT 1;

-- Q7: Month with the highest number of earthquakes

SELECT
    MONTH(time) AS month_number,
    MONTHNAME(time) AS month_name,
    COUNT(*) AS total_earthquakes
FROM earthquakes
GROUP BY MONTH(time), MONTHNAME(time)
ORDER BY total_earthquakes DESC
LIMIT 1;

-- Q8: Day of the week with the most earthquakes

SELECT
    DAYNAME(time) AS day_of_week,
    COUNT(*) AS total_earthquakes
FROM earthquakes
GROUP BY DAYNAME(time)
ORDER BY total_earthquakes DESC
LIMIT 1;

-- Q9: Hour of the day with the most earthquakes

SELECT
    HOUR(time) AS earthquake_hour,
    COUNT(*) AS total_earthquakes
FROM earthquakes
GROUP BY HOUR(time)
ORDER BY total_earthquakes DESC
LIMIT 1;

-- Q10: Network that reported the most earthquakes

SELECT
    net,
    COUNT(*) AS total_earthquakes
FROM earthquakes
GROUP BY net
ORDER BY total_earthquakes DESC
LIMIT 1;

-- Q11: Top 5 places with the highest casualties
-- Not available in the current USGS dataset.
-- The dataset does not contain a casualties column.

-- Q12: Continent-wise total economic loss
-- Not available in the current USGS dataset.
-- The dataset does not contain an economic_loss column.
-- Continent information is also not directly available.

-- Q13: Alert level-wise average economic loss
-- Not available in the current dataset.
-- The selected USGS dataset does not contain
-- economic_loss or alert columns.

-- Q14: Reviewed vs Automatic earthquake count

SELECT
    status,
    COUNT(*) AS total_earthquakes
FROM earthquakes
GROUP BY status
ORDER BY total_earthquakes DESC;

-- Q15: Earthquake count by event type

SELECT
    type,
    COUNT(*) AS total_events
FROM earthquakes
GROUP BY type
ORDER BY total_events DESC;


-- Q16: Count by earthquake data types

SELECT
    types,
    COUNT(*) AS total_count
FROM earthquakes
GROUP BY types
ORDER BY total_count DESC;

-- Q17: Continent-wise Average RMS and GAP
-- Cannot be executed yet because the current USGS dataset
-- does not contain a continent column.

SELECT
    continent,
    ROUND(AVG(rms), 2) AS average_rms,
    ROUND(AVG(gap), 2) AS average_gap
FROM earthquakes
GROUP BY continent;


-- Q18: Top events with highest station coverage

SELECT
    id,
    place,
    mag,
    depth_km,
    nst,
    time
FROM earthquakes
ORDER BY nst DESC
LIMIT 10;

-- Q19: Tsunami-triggering earthquakes by year

SELECT
    YEAR(time) AS earthquake_year,
    COUNT(*) AS tsunami_earthquakes
FROM earthquakes
WHERE tsunami = 1
GROUP BY YEAR(time)
ORDER BY earthquake_year;

-- Q20: Earthquake count by alert level
-- Cannot be executed with the current 26-column dataset
-- because the 'alert' column was not included.

SELECT
    alert,
    COUNT(*) AS total_earthquakes
FROM earthquakes
WHERE alert IS NOT NULL
GROUP BY alert
ORDER BY total_earthquakes DESC;

-- Q21: Top 5 countries with highest average magnitude
-- Cannot be executed accurately because the current dataset
-- does not contain a proper country column.
SELECT
    country,
    ROUND(AVG(mag), 2) AS average_magnitude
FROM earthquakes
GROUP BY country
ORDER BY average_magnitude DESC
LIMIT 5;

-- Q22: Countries having both shallow and deep earthquakes
-- Cannot be executed accurately because the current dataset
-- does not contain a proper country column.

-- Q23: Year-over-Year earthquake count growth percentage

WITH yearly_counts AS (
    SELECT
        YEAR(time) AS earthquake_year,
        COUNT(*) AS total_earthquakes
    FROM earthquakes
    GROUP BY YEAR(time)
)

SELECT
    earthquake_year,
    total_earthquakes,
    LAG(total_earthquakes) OVER (
        ORDER BY earthquake_year
    ) AS previous_year_count,

    ROUND(
        (
            (total_earthquakes -
             LAG(total_earthquakes) OVER (ORDER BY earthquake_year))
            /
            LAG(total_earthquakes) OVER (ORDER BY earthquake_year)
        ) * 100,
        2
    ) AS growth_percentage

FROM yearly_counts
ORDER BY earthquake_year;

-- Q24: Top 3 most active regions based on frequency and average magnitude

SELECT
    TRIM(SUBSTRING_INDEX(place, ',', -1)) AS region,
    COUNT(*) AS earthquake_count,
    ROUND(AVG(mag), 2) AS average_magnitude
FROM earthquakes
GROUP BY region
ORDER BY earthquake_count DESC, average_magnitude DESC
LIMIT 3;

-- Q25: Average depth of earthquakes near the equator (±5° latitude) by country
-- Cannot be executed accurately because the current dataset
-- does not contain a proper country column.

-- Q25 Temporary region-based analysis

SELECT
    TRIM(SUBSTRING_INDEX(place, ',', -1)) AS region,
    ROUND(AVG(depth_km), 2) AS average_depth_km,
    COUNT(*) AS earthquake_count
FROM earthquakes
WHERE latitude BETWEEN -5 AND 5
GROUP BY region
ORDER BY average_depth_km DESC;

-- Q26: Countries with highest shallow-to-deep earthquake ratio
-- Cannot be executed accurately because the current dataset
-- does not contain a proper country column.

-- Q26 Temporary region-based analysis

SELECT
    TRIM(SUBSTRING_INDEX(place, ',', -1)) AS region,

    SUM(CASE
        WHEN depth_km < 70 THEN 1
        ELSE 0
    END) AS shallow_count,

    SUM(CASE
        WHEN depth_km > 300 THEN 1
        ELSE 0
    END) AS deep_count,

    ROUND(
        SUM(CASE WHEN depth_km < 70 THEN 1 ELSE 0 END) /
        NULLIF(SUM(CASE WHEN depth_km > 300 THEN 1 ELSE 0 END), 0),
        2
    ) AS shallow_deep_ratio

FROM earthquakes
GROUP BY region
HAVING deep_count > 0
ORDER BY shallow_deep_ratio DESC
LIMIT 10;

-- Q27: Magnitude difference from the previous earthquake

SELECT
    id,
    place,
    time,
    mag,

    LAG(mag) OVER (
        ORDER BY time
    ) AS previous_magnitude,

    ROUND(
        mag - LAG(mag) OVER (ORDER BY time),
        2
    ) AS magnitude_difference

FROM earthquakes
ORDER BY time
LIMIT 100;

-- Q28: Earthquakes with magnitude above their yearly average

SELECT
    e.id,
    e.place,
    e.mag,
    e.depth_km,
    e.time,
    ROUND(y.avg_mag, 2) AS yearly_average_magnitude
FROM earthquakes e
JOIN (
    SELECT
        YEAR(time) AS earthquake_year,
        AVG(mag) AS avg_mag
    FROM earthquakes
    GROUP BY YEAR(time)
) y
ON YEAR(e.time) = y.earthquake_year
WHERE e.mag > y.avg_mag
ORDER BY e.mag DESC;

-- Q27: Average magnitude of tsunami vs non-tsunami earthquakes

SELECT
    CASE
        WHEN tsunami = 1 THEN 'Tsunami'
        ELSE 'Non-Tsunami'
    END AS tsunami_status,
    ROUND(AVG(mag), 2) AS average_magnitude,
    COUNT(*) AS total_earthquakes
FROM earthquakes
GROUP BY tsunami_status;

-- Q28: Low reliability earthquakes using GAP and RMS

SELECT
    id,
    place,
    mag,
    depth_km,
    gap,
    rms,
    time
FROM earthquakes
WHERE gap > 180
  AND rms > 1.0
ORDER BY gap DESC, rms DESC;

-- Q28: Low reliability earthquakes using GAP and RMS

SELECT
    id,
    place,
    mag,
    depth_km,
    gap,
    rms,
    time
FROM earthquakes
WHERE gap > 180
  AND rms > 1.0
ORDER BY gap DESC, rms DESC;

-- Q30: Regions with the most deep-focus earthquakes (>300 km)

SELECT
    TRIM(SUBSTRING_INDEX(place, ',', -1)) AS region,
    COUNT(*) AS deep_focus_earthquakes,
    ROUND(AVG(depth_km), 2) AS average_depth_km
FROM earthquakes
WHERE depth_km > 300
GROUP BY region
ORDER BY deep_focus_earthquakes DESC
LIMIT 10;























