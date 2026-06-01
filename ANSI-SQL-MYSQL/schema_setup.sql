-- Digital Nurture 5.0 | ANSI SQL using MySQL
-- by Vaddepally Sumasri, Telangana
-- all 25 exercises done
 
 
-- =====================================================================
-- TABLES
-- =====================================================================
 
-- storing all user accounts here, email has to be unique
CREATE TABLE Users (
    user_id           INT PRIMARY KEY AUTO_INCREMENT,
    full_name         VARCHAR(100) NOT NULL,
    email             VARCHAR(100) UNIQUE NOT NULL,
    city              VARCHAR(100) NOT NULL,
    registration_date DATE NOT NULL
);
 
-- each event has a status so we can filter upcoming vs completed easily
CREATE TABLE Events (
    event_id     INT PRIMARY KEY AUTO_INCREMENT,
    title        VARCHAR(200) NOT NULL,
    description  TEXT,
    city         VARCHAR(100) NOT NULL,
    start_date   DATETIME NOT NULL,
    end_date     DATETIME NOT NULL,
    status       ENUM('upcoming','completed','cancelled'),
    organizer_id INT,
    FOREIGN KEY (organizer_id) REFERENCES Users(user_id)
);
 
-- sessions belong to an event, one event can have many sessions
CREATE TABLE Sessions (
    session_id   INT PRIMARY KEY AUTO_INCREMENT,
    event_id     INT,
    title        VARCHAR(200) NOT NULL,
    speaker_name VARCHAR(100) NOT NULL,
    start_time   DATETIME NOT NULL,
    end_time     DATETIME NOT NULL,
    FOREIGN KEY (event_id) REFERENCES Events(event_id)
);
 
-- tracks who signed up for which event
CREATE TABLE Registrations (
    registration_id   INT PRIMARY KEY AUTO_INCREMENT,
    user_id           INT,
    event_id          INT,
    registration_date DATE NOT NULL,
    FOREIGN KEY (user_id)  REFERENCES Users(user_id),
    FOREIGN KEY (event_id) REFERENCES Events(event_id)
);
 
-- rating is 1 to 5 only, enforced with CHECK constraint
CREATE TABLE Feedback (
    feedback_id   INT PRIMARY KEY AUTO_INCREMENT,
    user_id       INT,
    event_id      INT,
    rating        INT CHECK (rating BETWEEN 1 AND 5),
    comments      TEXT,
    feedback_date DATE NOT NULL,
    FOREIGN KEY (user_id)  REFERENCES Users(user_id),
    FOREIGN KEY (event_id) REFERENCES Events(event_id)
);
 
-- resources can be a pdf, image, or a link — nothing else
CREATE TABLE Resources (
    resource_id   INT PRIMARY KEY AUTO_INCREMENT,
    event_id      INT,
    resource_type ENUM('pdf','image','link'),
    resource_url  VARCHAR(255) NOT NULL,
    uploaded_at   DATETIME NOT NULL,
    FOREIGN KEY (event_id) REFERENCES Events(event_id)
);
 
 
-- =====================================================================
-- SAMPLE DATA
-- =====================================================================
 
-- 10 original users + added Meena and Raj who joined this week
-- without them Q11 (daily signups) and Q16 (new but unregistered) would return nothing
INSERT INTO Users VALUES
(1,  'Sumasri',  'suma@example.com',    'Hyderabad', '2026-01-01'),
(2,  'Lakshmi',  'lakshmi@example.com', 'Warangal',  '2026-01-10'),
(3,  'Raju',     'raju@example.com',    'Chennai',   '2026-01-15'),
(4,  'Rani',     'rani@example.com',    'Delhi',     '2026-02-01'),
(5,  'Kalpana',  'kalpana@example.com', 'Bangalore', '2026-02-10'),
(6,  'Arjun',    'arjun@example.com',   'Hyderabad', '2026-02-20'),
(7,  'Priya',    'priya@example.com',   'Warangal',  '2026-03-05'),
(8,  'Vikram',   'vikram@example.com',  'Bangalore', '2026-03-15'),
(9,  'Divya',    'divya@example.com',   'Chennai',   '2026-04-01'),
(10, 'Kiran',    'kiran@example.com',   'Hyderabad', '2026-05-25'),
(11, 'Meena',    'meena@example.com',   'Pune',      '2026-05-29'),
(12, 'Raj',      'raj@example.com',     'Hyderabad', '2026-05-31');
 
 
-- keeping it simple — one completed event, two upcoming ones
INSERT INTO Events VALUES
(1, 'Tech Innovators Meetup',
    'A meetup for tech enthusiasts.',
    'Hyderabad',
    '2026-06-15 10:00:00', '2026-06-15 16:00:00',
    'upcoming', 1),
(2, 'AI & ML Conference',
    'Conference on AI and ML advancements.',
    'Chennai',
    '2026-04-20 09:00:00', '2026-04-20 17:00:00',
    'completed', 3),
(3, 'Frontend Development Bootcamp',
    'Hands-on training on frontend tech.',
    'Bangalore',
    '2026-07-01 10:00:00', '2026-07-03 16:00:00',
    'upcoming', 2);
    
    -- event with no resource uploaded yet -- this makes Ex18 show output
INSERT INTO Events VALUES
(4, 'Data Science Workshop',
    'Intro to Data Science.',
    'Hyderabad',
    '2026-08-01 10:00:00', '2026-08-01 16:00:00',
    'upcoming', 1);
 
 
-- session 7 (Cloud Workshop) is deliberately overlapping with sessions 1 and 2
-- that's what makes Q15 actually show conflict rows
INSERT INTO Sessions VALUES
(1, 1, 'Opening Keynote',        'Dr. Sharma', '2026-06-15 10:00:00', '2026-06-15 11:00:00'),
(2, 1, 'Future of Web Dev',      'Sumasri',    '2026-06-15 11:15:00', '2026-06-15 12:30:00'),
(3, 2, 'AI in Healthcare',       'Raju',       '2026-04-20 09:30:00', '2026-04-20 11:00:00'),
(4, 3, 'Intro to HTML5',         'Lakshmi',    '2026-07-01 10:00:00', '2026-07-01 12:00:00'),
(5, 2, 'Machine Learning Basics','Dr. Sharma', '2026-04-20 11:30:00', '2026-04-20 13:00:00'),
(6, 3, 'CSS Advanced',           'Dr. Sharma', '2026-07-01 13:00:00', '2026-07-01 15:00:00'),
(7, 1, 'Cloud Workshop',         'Vikram',     '2026-06-15 10:30:00', '2026-06-15 11:45:00');
 
 
-- rows 11 and 12 are old January registrations for Raju and Rani
-- since today is 31 May 2026, anything before 1 March falls outside the 90-day window
-- so those two will show up in Q3 as inactive users
-- tracks who signed up for which event
-- row 13 is Raju registering for event 2 twice -- makes Ex22 show output
INSERT INTO Registrations VALUES
(1,  1,  1, '2026-05-01'),
(2,  2,  1, '2026-05-02'),
(3,  3,  2, '2026-03-30'),
(4,  4,  2, '2026-03-28'),
(5,  5,  3, '2026-05-15'),
(6,  6,  1, '2026-05-03'),
(7,  7,  1, '2026-05-04'),
(8,  8,  3, '2026-05-16'),
(9,  9,  2, '2026-03-29'),
(10, 10, 1, '2026-05-25'),
(11, 3,  1, '2026-01-20'),
(12, 4,  3, '2026-01-25'),
(13, 3,  2, '2026-04-01');
 
 
-- needed at least 10 feedback rows on event 2 for Q2 to pass the HAVING filter
-- also added two bad ratings (1 and 2) so Q7 actually returns something
INSERT INTO Feedback VALUES
(1,  3,  2, 4, 'Great insights!',          '2026-04-21'),
(2,  4,  2, 5, 'Very informative.',        '2026-04-21'),
(3,  2,  2, 3, 'Could be better.',         '2026-04-22'),
(4,  1,  2, 5, 'Excellent event!',         '2026-04-22'),
(5,  9,  2, 4, 'Really enjoyed it.',       '2026-04-22'),
(6,  3,  2, 4, 'Good sessions.',           '2026-04-23'),
(7,  4,  2, 5, 'Loved it!',                '2026-04-23'),
(8,  5,  2, 3, 'Average experience.',      '2026-04-23'),
(9,  1,  2, 4, 'Well organized.',          '2026-04-24'),
(10, 10, 2, 5, 'Amazing event!',           '2026-04-24'),
(11, 3,  2, 4, 'Would attend again.',      '2026-04-24'),
(12, 4,  2, 5, 'Best event ever!',         '2026-04-25'),
(13, 2,  1, 2, 'Too crowded, poor audio.', '2026-04-25'),
(14, 7,  2, 1, 'Not well organized.',      '2026-04-26');
 
INSERT INTO Resources VALUES
(1, 1, 'pdf',   'https://portal.com/resources/tech_meetup_agenda.pdf', '2026-05-01 10:00:00'),
(2, 2, 'image', 'https://portal.com/resources/ai_poster.jpg',          '2026-03-20 09:00:00'),
(3, 3, 'link',  'https://portal.com/resources/html5_docs',             '2026-05-25 15:00:00');
 

