-- Q2: Correlated subquery
-- Find all students who have NEVER attended any session.
-- Uses NOT EXISTS with a correlated subquery referencing the outer Student row.

SELECT
    s.studentId,
    s.name,
    s.email,
    s.gradYear
FROM Student s
WHERE NOT EXISTS (
    SELECT 1
    FROM Attendance a
    WHERE a.studentId = s.studentId
)
ORDER BY s.studentId;
