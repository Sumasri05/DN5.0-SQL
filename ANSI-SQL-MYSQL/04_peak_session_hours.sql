-- Exercise 4: Peak Session Hours
-- Count sessions scheduled between 10AM to 12PM
-- for each event

SELECT
    e.event_id,
    e.title            AS event_title,
    COUNT(s.session_id) AS sessions_in_peak_hours
FROM Events e
JOIN Sessions s ON e.event_id = s.event_id
WHERE TIME(s.start_time) BETWEEN '10:00:00' AND '12:00:00'
GROUP BY e.event_id, e.title
ORDER BY e.event_id;