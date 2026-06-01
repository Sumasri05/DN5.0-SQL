-- Exercise 24: Average Session Duration
-- how long are sessions on average per event?
-- helps organizers plan their schedules better

SELECT
    e.event_id,
    e.title                                                AS event_title,
    COUNT(s.session_id)                                    AS total_sessions,
    ROUND(AVG(TIMESTAMPDIFF(MINUTE, s.start_time, s.end_time)), 2) AS avg_duration_minutes
FROM Events e
JOIN Sessions s ON e.event_id = s.event_id
GROUP BY e.event_id, e.title
ORDER BY avg_duration_minutes DESC;