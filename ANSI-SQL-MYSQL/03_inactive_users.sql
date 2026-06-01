-- Exercise 3: Inactive Users
-- today is 31 May 2026, so 90 days back = 1 March 2026
-- anyone whose most recent registration is before that date is considered inactive
-- Raju and Rani both have only January registrations so they'll appear here
SELECT
    u.user_id,
    u.full_name,
    u.email,
    u.city,
    u.registration_date
FROM Users u
WHERE u.user_id NOT IN (
    SELECT r.user_id
    FROM Registrations r
    WHERE r.registration_date >= DATE_SUB(CURDATE(), INTERVAL 90 DAY)
);