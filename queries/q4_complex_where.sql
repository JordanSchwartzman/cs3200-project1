-- Q4: Complex WHERE clause
-- Find sessions that meet either of two conditions:
--   (A) held in 'Snell Library' AND starting after noon, OR
--   (B) belong to the study group named 'Database Legends'
-- Demonstrates multi-condition filtering with AND + OR precedence.

SELECT
    se.sessionId,
    se.title,
    r.buildingName,
    r.roomNumber,
    sg.groupName,
    se.startTime,
    se.endTime
FROM Session    se
JOIN Room       r  ON se.roomId  = r.roomId
JOIN StudyGroup sg ON se.groupId = sg.groupId
WHERE
    (r.buildingName = 'Snell Library' AND se.startTime > '2026-01-01 12:00')
    OR
    (sg.groupName = 'Database Legends')
ORDER BY se.startTime;
