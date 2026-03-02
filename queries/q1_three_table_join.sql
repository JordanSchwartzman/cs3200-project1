-- Q1: Three-table join
-- List every student with their attended sessions and the study group name.
-- Shows: student name, session title, group name, date, and attendance status.

SELECT
    s.name           AS student_name,
    sg.groupName     AS group_name,
    se.title         AS session_title,
    se.startTime     AS session_date,
    CASE a.present
        WHEN 1 THEN 'Present'
        ELSE 'Absent'
    END              AS attendance_status
FROM Student s
JOIN Attendance  a  ON s.studentId  = a.studentId
JOIN Session     se ON a.sessionId  = se.sessionId
JOIN StudyGroup  sg ON se.groupId   = sg.groupId
ORDER BY s.name, se.startTime;
