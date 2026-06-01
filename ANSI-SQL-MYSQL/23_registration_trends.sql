-- Exercise 23: Registration Trends
-- how are registrations trending month by month?
-- looking at the last 12 months only

SELECT
    DATE_FORMAT(registration_date, '%M %Y') AS month_year,
    YEAR(registration_date)                 AS year_num,
    MONTH(registration_date)                AS month_num,
    COUNT(registration_id)                  AS total_registrations
FROM Registrations
WHERE registration_date >= DATE_SUB(CURDATE(), INTERVAL 12 MONTH)
GROUP BY year_num, month_num, month_year
ORDER BY year_num ASC, month_num ASC;