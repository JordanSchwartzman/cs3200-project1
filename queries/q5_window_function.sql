-- Q5: Window function
-- Rank each student by how many sessions they attended (present=1) within their study group.
-- Uses ROW_NUMBER() with PARTITION BY groupId to reset rankings per group.

WITH student_group_attendance AS (
    SELECT
        m.groupId,
        sg.groupName,
        s.studentId,
        s.name                          AS student_name,
        COUNT(a.sessionId)              AS sessions_attended
    FROM Membership  m
    JOIN Student     s  ON m.studentId  = s.studentId
    JOIN StudyGroup  sg ON m.groupId    = sg.groupId
    LEFT JOIN Attendance a
           ON a.studentId = m.studentId
          AND a.present   = 1
    LEFT JOIN Session se
           ON se.sessionId = a.sessionId
          AND se.groupId   = m.groupId
    GROUP BY m.groupId, sg.groupName, s.studentId, s.name
)
SELECT
    groupName,
    student_name,
    sessions_attended,
    ROW_NUMBER() OVER (
        PARTITION BY groupId
        ORDER BY sessions_attended DESC
    ) AS rank_in_group
FROM student_group_attendance
ORDER BY groupId, rank_in_group;
