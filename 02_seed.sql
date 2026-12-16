USE college;

INSERT INTO departments (dept_name, hod_name) VALUES
 ('Computer Science', 'Dr. Meena'),
 ('Electronics', 'Dr. Ravi'),
 ('Mechanical', 'Dr. Suresh'),
 ('Civil', 'Dr. Lakshmi'),
 ('Information Technology', 'Dr. Karthik');

INSERT INTO students (name, email, year, cgpa, dept_id) VALUES
 ('Arun Kumar', 'arun@college.edu', 2, 8.40, 1),
 ('Priya S', 'priya@college.edu', 3, 9.10, 1),
 ('Vignesh R', 'vignesh@college.edu', 1, 7.20, 2),
 ('Divya M', 'divya@college.edu', 4, 8.80, 5),
 ('Karthik B', 'karthik@college.edu', 2, 6.90, 3);
