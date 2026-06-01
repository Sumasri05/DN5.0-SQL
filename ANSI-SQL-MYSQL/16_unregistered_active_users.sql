-- Exercise 16: Unregistered Active Users
-- Users who joined in last 30 days but
-- haven't registered for any events

SELECT
    u.user_id,
    u.full_name,
    u.email,
    u.city,
    u.registration_date
FROM Users u
WHERE u.registration_date >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
AND u.user_id NOT IN (
    SELECT DISTINCT r.user_id
    FROM Registrations r
)
ORDER BY u.registration_date DESC;