-- Exercise 19: Completed Events Feedback Summary
-- summary of completed events
-- want to see how many people came and what they thought

SELECT
    e.event_id,
    e.title                         AS event_title,
    e.city,
    COUNT(DISTINCT r.registration_id) AS total_registrations,
    ROUND(AVG(f.rating), 2)           AS average_rating,
    COUNT(DISTINCT f.feedback_id)     AS total_feedback
FROM Events e
LEFT JOIN Registrations r ON e.event_id = r.event_id
LEFT JOIN Feedback f      ON e.event_id = f.event_id
WHERE e.status = 'completed'
GROUP BY e.event_id, e.title, e.city
ORDER BY average_rating DESC;