# Student Performance & Attendance Tracker

## Project Description

The Student Performance & Attendance Tracker is a MySQL database project used to manage student details, faculty information, courses, enrollments, attendance and grades.

This project helps educational institutions store student records and analyze their academic performance and attendance using SQL queries.

## Objectives

- Manage student and faculty information.
- Store department and course details.
- Track student course enrollments.
- Maintain daily attendance records.
- Store and analyze student marks.
- Generate useful reports using SQL queries.

## Technologies Used

- MySQL
- MySQL Workbench
- SQL

## Database Name

`Student_Tracker1`

## Database Tables

This project contains 7 tables:

| Table Name | Description |
|---|---|
| Dept | Stores department details |
| Student | Stores student information |
| Faculty | Stores faculty information |
| Courses | Stores course details |
| Enrollments | Stores student course enrollments |
| Attendance | Stores daily attendance |
| Grade | Stores student marks and grades |

## Table Relationships

- Each student belongs to a department.
- Each faculty member belongs to a department.
- Each course is assigned to a faculty member.
- Students can enroll in multiple courses.
- Attendance records are maintained for each student and course.
- Grades are stored for each student and course.

## SQL Concepts Used

The following SQL concepts are implemented in this project:

1. **CRUD Operations**
   - INSERT
   - UPDATE
   - DELETE
   - SELECT

2. **SQL Clauses**
   - WHERE
   - HAVING
   - LIMIT
   - ORDER BY
   - GROUP BY

3. **SQL Operators**
   - AND
   - OR
   - NOT

4. **Aggregate Functions**
   - COUNT()
   - SUM()
   - AVG()
   - MIN()
   - MAX()

5. **Keys and Constraints**
   - Primary Key
   - Foreign Key
   - UNIQUE Constraint

6. **SQL Joins**
   - INNER JOIN
   - LEFT JOIN
   - RIGHT JOIN
   - FULL OUTER JOIN alternative using UNION

7. **Subqueries**

8. **Date and Time Functions**
   - MONTH()
   - CURDATE()
   - TIMESTAMPDIFF()
   - DATE_FORMAT()

9. **String Functions**
   - UPPER()
   - TRIM()
   - COALESCE()

10. **Window Functions**
    - RANK()
    - SUM() OVER()
    - COUNT() OVER()

11. **CASE Expressions**

## Project Features

- Add, update and delete student records.
- Manage faculty and department details.
- Maintain course and enrollment information.
- Track student attendance.
- Calculate attendance percentages.
- Find students with low attendance.
- Calculate average, highest and lowest marks.
- Rank students based on total marks.
- Identify student performance levels.
- Generate academic reports.

## How to Run the Project

1. Install MySQL Workbench.
2. Open MySQL Workbench.
3. Create a new SQL query tab.
4. Open the project SQL file.
5. Execute the SQL script.
6. The database and tables will be created automatically.
7. Run individual queries to view the results.

## Sample Database Records

| Table | Number of Records |
|---|---:|
| Departments | 5 |
| Students | 10 |
| Faculty | 5 |
| Courses | 7 |
| Enrollments | 14 |
| Attendance | 20 |
| Grades | 14 |

## Project Learning Outcomes

Through this project, I practised:

- Creating relational databases.
- Creating tables with primary and foreign keys.
- Inserting and managing records.
- Writing SQL queries.
- Using joins and subqueries.
- Working with aggregate and window functions.
- Generating reports from database records.

## Author

**Jay Shah**

B.Sc. Information Technology

## Conclusion

This project helped me understand how SQL databases work and how student academic information can be managed using MySQL. I also practised different SQL concepts through practical queries and database operations.
