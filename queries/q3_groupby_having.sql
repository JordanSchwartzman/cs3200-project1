-- Q3: GROUP BY with HAVING
-- Find sessions where at least 3 students were marked present.
-- Demonstrates aggregation with a HAVING filter on the group result.

SELECT
    se.sessionId,
    se.title,
    sg.groupName,
    se.startTime,
    COUNT(a.studentId)    AS total_attendees,
    SUM(a.present)        AS present_count
FROM Session    se
JOIN StudyGroup sg ON se.groupId  = sg.groupId
JOIN Attendance a  ON se.sessionId = a.sessionId
GROUP BY se.sessionId, se.title, sg.groupName, se.startTime
HAVING SUM(a.present) >= 3
ORDER BY present_count DESC;
