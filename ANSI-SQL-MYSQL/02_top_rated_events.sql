-- Exercise 2: Top Rated Events
-- Events with highest average rating
-- Only events with at least 10 feedback submissions

SELECT
    e.title,
    COUNT(f.feedback_id)    AS total_feedback,
    ROUND(AVG(f.rating), 2) AS average_rating
FROM Events e
JOIN Feedback f ON e.event_id = f.event_id
GROUP BY e.event_id, e.title
HAVING COUNT(f.feedback_id) >= 10
ORDER BY average_rating DESC;