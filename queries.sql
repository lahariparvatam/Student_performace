-- 🔹 Query 1: Top scorer in each subject
SELECT sub.subject_name, s.name, m.marks_obtained AS TopScore
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
JOIN Subjects sub ON m.subject_id = sub.subject_id
WHERE m.marks_obtained = (
    SELECT MAX(m2.marks_obtained)
    FROM Marks m2
    WHERE m2.subject_id = m.subject_id
);

-- 🔹 Query 2: Average performance of each student
SELECT s.name, AVG(m.marks_obtained) AS AvgMarks
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
GROUP BY s.name;

-- 🔹 Query 3: Attendance percentage of each student
SELECT s.name,
       SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS AttendancePercentage
FROM Attendance a
JOIN Students s ON a.student_id = s.student_id
GROUP BY s.name;

-- 🔹 Query 4: Student ranking by total marks
SELECT s.name, SUM(m.marks_obtained) AS TotalMarks,
       RANK() OVER (ORDER BY SUM(m.marks_obtained) DESC) AS RankPosition
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
GROUP BY s.name;
