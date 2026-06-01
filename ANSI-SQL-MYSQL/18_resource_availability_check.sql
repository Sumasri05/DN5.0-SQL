-- Exercise 18: Resource Availability Check
-- checking which events have no resources at all
-- useful for admins to know what's missing

SELECT
    e.event_id,
    e.title      AS event_title,
    e.city,
    e.status
FROM Events e
WHERE e.event_id NOT IN (
    SELECT DISTINCT event_id
    FROM Resources
)
ORDER BY e.event_id;