# Task 4 – Install MySQL Server and MySQL Workbench

## What I did
I installed MySQL Community Server and MySQL Workbench from the official MySQL website, checked the install, connected in Workbench, and built a small `college` database with 2 related tables (`departments` and `students`), 5 rows each, and 3 SELECT queries.

## Versions
- MySQL Server: `WRITE VERSION (run: mysql --version)`
- MySQL Workbench: `WRITE VERSION (Help > About)`
- OS: `WRITE YOUR OS, e.g. Windows 11`

## Steps
1. Opened the official site https://dev.mysql.com/downloads/ and downloaded **MySQL Installer** (Windows) or the **MySQL Community Server** package for my OS.
2. Chose **Server only** + **MySQL Workbench**, then installed with the default port `3306`.
3. Set a root password during setup and stored it **outside the repo**.
4. Checked the install in a terminal: `mysql --version`.
5. Logged in from the terminal: `mysql -u root -p`.
6. Opened Workbench, created a connection to `localhost:3306` and tested it.
7. Ran the SQL files in order:
   - `sql/01_schema.sql` creates the database and 2 tables with a foreign key
   - `sql/02_seed.sql` inserts 5 departments and 5 students
   - `sql/03_queries.sql` runs 3 SELECT queries

## Database design
`students.dept_id` is a **foreign key** to `departments.dept_id`. It links each student to a department and stops me from adding a student to a department that does not exist.

## Queries and what they show
| # | Query | What it shows |
|---|---|---|
| 1 | JOIN students with departments | Each student with their department name |
| 2 | `WHERE cgpa > 8 ORDER BY cgpa DESC` | Top students: Priya S (9.10), Divya M (8.80), Arun Kumar (8.40) |
| 3 | `GROUP BY` department with `COUNT` and `AVG` | Students per department and average CGPA (Civil has 0) |

## Screenshots
| What it proves | Screenshot |
|---|---|
| `mysql --version` shows MySQL is installed | ![version](screenshots/1-mysql-version.png) |
| Workbench connected to the local server | ![workbench](screenshots/2-workbench-connected.png) |
| Tables created and 5 rows inserted | ![tables](screenshots/3-tables-data.png) |
| 3 SELECT queries and their results | ![queries](screenshots/4-select-results.png) |

## Problems I faced
`WRITE ONE REAL PROBLEM AND HOW YOU FIXED IT, e.g. "mysql is not recognized" -> added C:\Program Files\MySQL\MySQL Server 8.x\bin to PATH and opened a new terminal.`

## What I learned
- A foreign key links a row to a row in another table and blocks links to rows that do not exist.
- JOIN combines tables, WHERE filters rows, GROUP BY summarises them.
- The root password must stay out of GitHub (local config or environment variable).
- Always download from the official MySQL website.

## Security note
No passwords are committed. See `.env.example`.
