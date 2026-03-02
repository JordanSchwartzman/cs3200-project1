-- Seed data: Campus Study Group & Session Management
-- MySQL 8.0+ compatible

-- Students (10 rows; student 10 has no membership to test optional participation)
INSERT INTO Student VALUES (1,  'Alice Chen',    'alice@university.edu',   2025);
INSERT INTO Student VALUES (2,  'Bob Martinez',  'bob@university.edu',     2026);
INSERT INTO Student VALUES (3,  'Carol Park',    'carol@university.edu',   2025);
INSERT INTO Student VALUES (4,  'David Kim',     'david@university.edu',   2027);
INSERT INTO Student VALUES (5,  'Eva Nguyen',    'eva@university.edu',     2026);
INSERT INTO Student VALUES (6,  'Frank Liu',     'frank@university.edu',   2025);
INSERT INTO Student VALUES (7,  'Grace Osei',    'grace@university.edu',   2027);
INSERT INTO Student VALUES (8,  'Henry Torres',  'henry@university.edu',   2026);
INSERT INTO Student VALUES (9,  'Iris Patel',    'iris@university.edu',    2025);
INSERT INTO Student VALUES (10, 'Jake Wilson',   'jake@university.edu',    2027);

-- StudyGroups (3 rows; group 3 has NULL courseCode to test optional attribute)
INSERT INTO StudyGroup VALUES (1, 'Algorithms Crew',   'Weekly algo prep for technical interviews', 'CS3000');
INSERT INTO StudyGroup VALUES (2, 'Database Legends',  'Deep dive into relational theory and SQL',  'CS3200');
INSERT INTO StudyGroup VALUES (3, 'Quant Study Hall',  'Finance + math fundamentals study group',   NULL);

-- Rooms (3 rows)
INSERT INTO Room VALUES (1, 'Snell Library',        '220');
INSERT INTO Room VALUES (2, 'Shillman Hall',        '105');
INSERT INTO Room VALUES (3, 'Curry Student Center', 'B12');

-- Topics (5 rows)
INSERT INTO Topic VALUES (1, 'Sorting Algorithms');
INSERT INTO Topic VALUES (2, 'SQL Joins');
INSERT INTO Topic VALUES (3, 'Dynamic Programming');
INSERT INTO Topic VALUES (4, 'Normalization');
INSERT INTO Topic VALUES (5, 'Probability Theory');

-- Sessions (6 rows; startTime < endTime satisfies CHECK constraint)
INSERT INTO Session VALUES (1, 1, 1, 'Big-O Deep Dive',          '2026-02-10 14:00:00', '2026-02-10 16:00:00');
INSERT INTO Session VALUES (2, 1, 2, 'Graph Algorithms Review',  '2026-02-17 13:00:00', '2026-02-17 15:30:00');
INSERT INTO Session VALUES (3, 2, 1, 'JOIN Strategies',          '2026-02-11 10:00:00', '2026-02-11 12:00:00');
INSERT INTO Session VALUES (4, 2, 3, 'BCNF & Normalization',     '2026-02-18 09:00:00', '2026-02-18 11:00:00');
INSERT INTO Session VALUES (5, 3, 2, 'Expected Value Basics',    '2026-02-12 15:00:00', '2026-02-12 17:00:00');
INSERT INTO Session VALUES (6, 3, 3, 'Stochastic Processes 101', '2026-02-19 16:00:00', '2026-02-19 18:00:00');

-- Memberships (12 rows; varied roles including 'leader' and 'member')
INSERT INTO Membership VALUES (1, 1, 'leader', '2026-01-05');
INSERT INTO Membership VALUES (2, 1, 'member', '2026-01-06');
INSERT INTO Membership VALUES (3, 1, 'member', '2026-01-07');
INSERT INTO Membership VALUES (4, 1, 'member', '2026-01-08');
INSERT INTO Membership VALUES (5, 2, 'leader', '2026-01-05');
INSERT INTO Membership VALUES (6, 2, 'member', '2026-01-09');
INSERT INTO Membership VALUES (7, 2, 'member', '2026-01-10');
INSERT INTO Membership VALUES (8, 3, 'leader', '2026-01-05');
INSERT INTO Membership VALUES (9, 3, 'member', '2026-01-11');
INSERT INTO Membership VALUES (1, 3, 'member', '2026-01-12');
INSERT INTO Membership VALUES (3, 2, 'member', '2026-01-13');
INSERT INTO Membership VALUES (6, 1, 'member', '2026-01-14');

-- Attendance (14 rows; present=0 tests absent case; some notes, some NULL)
INSERT INTO Attendance VALUES (1, 1, 1, NULL);
INSERT INTO Attendance VALUES (2, 1, 1, NULL);
INSERT INTO Attendance VALUES (3, 1, 0, 'Had a conflict');
INSERT INTO Attendance VALUES (4, 1, 1, NULL);
INSERT INTO Attendance VALUES (1, 2, 1, NULL);
INSERT INTO Attendance VALUES (2, 2, 0, 'Sick');
INSERT INTO Attendance VALUES (4, 2, 1, 'Came late');
INSERT INTO Attendance VALUES (5, 3, 1, NULL);
INSERT INTO Attendance VALUES (6, 3, 1, NULL);
INSERT INTO Attendance VALUES (7, 3, 1, NULL);
INSERT INTO Attendance VALUES (5, 4, 0, 'Remote');
INSERT INTO Attendance VALUES (6, 4, 1, NULL);
INSERT INTO Attendance VALUES (8, 5, 1, NULL);
INSERT INTO Attendance VALUES (9, 6, 1, NULL);

-- SessionTopics (10 rows; each session has at least one topic; some topics shared across sessions)
INSERT INTO SessionTopic VALUES (1, 1);
INSERT INTO SessionTopic VALUES (1, 3);
INSERT INTO SessionTopic VALUES (2, 1);
INSERT INTO SessionTopic VALUES (2, 3);
INSERT INTO SessionTopic VALUES (3, 2);
INSERT INTO SessionTopic VALUES (4, 2);
INSERT INTO SessionTopic VALUES (4, 4);
INSERT INTO SessionTopic VALUES (5, 5);
INSERT INTO SessionTopic VALUES (6, 5);
INSERT INTO SessionTopic VALUES (6, 3);
