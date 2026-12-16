USE college;

-- Query 1: all students with their department name (JOIN)
SELECT s.name, s.year, d.dept_name
FROM students s
JOIN departments d ON s.dept_id = d.dept_id;

-- Query 2: students with CGPA above 8, highest first (WHERE + ORDER BY)
SELECT name, cgpa
FROM students
WHERE cgpa > 8
ORDER BY cgpa DESC;

-- Query 3: number of students and average CGPA per department (GROUP BY)
SELECT d.dept_name, COUNT(s.student_id) AS total_students, ROUND(AVG(s.cgpa), 2) AS avg_cgpa
FROM departments d
LEFT JOIN students s ON d.dept_id = s.dept_id
GROUP BY d.dept_name;
