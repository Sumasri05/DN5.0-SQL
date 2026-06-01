-- Exercise 5: Most Active Cities
-- Top 5 cities with highest number of
-- distinct user registrations

SELECT
    u.city,
    COUNT(DISTINCT r.user_id) AS total_registrations
FROM Users u
JOIN Registrations r ON u.user_id = r.user_id
GROUP BY u.city
ORDER BY total_registrations DESC
LIMIT 5;