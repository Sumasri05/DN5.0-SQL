-- Exercise 12: Event with Maximum Sessions
-- List event(s) with highest number of sessions

SELECT
    e.event_id,
    e.title            AS event_title,
    e.city,
    COUNT(s.session_id) AS total_sessions
FROM Events e
JOIN Sessions s ON e.event_id = s.event_id
GROUP BY e.event_id, e.title, e.city
HAVING COUNT(s.session_id) = (
    SELECT MAX(session_count)
    FROM (
        SELECT COUNT(session_id) AS session_count
        FROM Sessions
        GROUP BY event_id
    ) AS session_totals
)
ORDER BY e.event_id;