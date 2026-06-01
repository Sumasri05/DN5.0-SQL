-- Q1: User Upcoming Events
-- want to show each user only the upcoming events in their own city
-- ordered by start date so the earliest one comes first
SELECT
    u.full_name,
    e.title      AS event_title,
    e.city       AS event_city,
    e.start_date,
    e.end_date,
    e.status
FROM Users u
JOIN Registrations r ON u.user_id  = r.user_id
JOIN Events e        ON r.event_id = e.event_id
WHERE e.status = 'upcoming'
  AND u.city   = e.city
ORDER BY e.start_date ASC;