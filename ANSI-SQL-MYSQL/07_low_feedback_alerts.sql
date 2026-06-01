-- Exercise 7: Low Feedback Alerts
-- Users who gave rating less than 3
-- with their comments and event names

SELECT
    u.full_name        AS user_name,
    e.title            AS event_title,
    f.rating,
    f.comments,
    f.feedback_date
FROM Feedback f
JOIN Users u  ON f.user_id  = u.user_id
JOIN Events e ON f.event_id = e.event_id
WHERE f.rating < 3
ORDER BY f.rating ASC;