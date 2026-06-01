-- Exercise 25: Events Without Sessions
-- which events have no sessions planned yet?
-- someone forgot to add sessions to these!

SELECT
    e.event_id,
    e.title      AS event_title,
    e.city,
    e.status,
    e.start_date
FROM Events e
WHERE e.event_id NOT IN (
    SELECT DISTINCT event_id
    FROM Sessions
)
ORDER BY e.start_date ASC;