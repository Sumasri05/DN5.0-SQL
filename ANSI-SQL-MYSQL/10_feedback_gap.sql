-- Exercise 10: Feedback Gap
-- Events that had registrations but no feedback

SELECT
    e.event_id,
    e.title      AS event_title,
    e.city,
    e.status,
    e.start_date
FROM Events e
WHERE e.event_id IN (
    SELECT DISTINCT r.event_id
    FROM Registrations r
)
AND e.event_id NOT IN (
    SELECT DISTINCT f.event_id
    FROM Feedback f
)
ORDER BY e.start_date ASC;