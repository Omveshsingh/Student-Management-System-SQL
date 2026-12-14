# Student Management Database — MySQL

A small relational database project for practising SQL using a student, course, and enrollment system.

## Requirements
- MySQL 8.0 or later
- MySQL Workbench or MySQL command-line client

## Run
1. Open `student_management.sql` in MySQL Workbench.
2. Execute the script.
3. Refresh the Schemas panel and select the `student_management` database.
4. Review the result grids produced by the SELECT statements.

Alternatively, from a terminal:

```bash
mysql -u root -p < student_management.sql
```

## Concepts demonstrated
- Database and table creation
- Primary keys, foreign keys, UNIQUE, NOT NULL and CHECK constraints
- INSERT, SELECT, UPDATE and DELETE
- WHERE, ORDER BY and GROUP BY
- COUNT and AVG aggregate functions
- INNER JOIN and LEFT JOIN
- Subqueries

## Tables
- `students`: student details
- `courses`: course catalogue
- `enrollments`: many-to-many relationship between students and courses, including marks

## Before submitting
Run the script yourself in MySQL Workbench, inspect the outputs, and take screenshots of successful execution. Be prepared to explain the table relationships, keys, joins, grouping, and subquery. This is a practice project; describe it as your work only after you have run and understood it.
