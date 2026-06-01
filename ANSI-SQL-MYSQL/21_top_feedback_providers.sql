-- Exercise 21: Top Feedback Providers
-- who gives the most feedback?
-- top 5 most active reviewers on the platform

SELECT
    u.user_id,
    u.full_name,
    u.city,
    COUNT(f.feedback_id) AS total_feedbacks
FROM Users u
JOIN Feedback f ON u.user_id = f.user_id
GROUP BY u.user_id, u.full_name, u.city
ORDER BY total_feedbacks DESC
LIMIT 5;