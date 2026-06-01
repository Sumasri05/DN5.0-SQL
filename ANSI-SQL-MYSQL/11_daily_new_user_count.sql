-- Exercise 11: Daily New User Count
-- Number of users registered each day
-- in the last 7 days

SELECT
    registration_date        AS register_date,
    COUNT(user_id)           AS new_users
FROM Users
WHERE registration_date >= DATE_SUB(CURDATE(), INTERVAL 7 DAY)
GROUP BY registration_date
ORDER BY registration_date ASC;