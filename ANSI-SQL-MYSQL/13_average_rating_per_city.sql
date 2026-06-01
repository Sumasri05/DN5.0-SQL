-- Exercise 13: Average Rating per City
-- Average feedback rating of events
-- conducted in each city

SELECT
    e.city,
    COUNT(f.feedback_id)        AS total_feedback,
    ROUND(AVG(f.rating), 2)     AS average_rating
FROM Events e
JOIN Feedback f ON e.event_id = f.event_id
GROUP BY e.city
ORDER BY average_rating DESC;