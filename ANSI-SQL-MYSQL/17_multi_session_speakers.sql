--Exercise 17
-- speakers who are taking more than one session
-- across all events -- let's find the busy ones!

SELECT
    speaker_name,
    COUNT(session_id)  AS total_sessions
FROM Sessions
GROUP BY speaker_name
HAVING COUNT(session_id) > 1
ORDER BY total_sessions DESC;