# University Database (MySQL)

Relational database designed, built and queried for the *Database Fundamentals* module (Year 2, TU Dublin).

## What's in it

`university_schema_and_data.sql` creates and populates a university database with five related tables:

| Table | Purpose |
|---|---|
| `UNIVERSITY` | Institution details, opening times, population |
| `DEPARTMENT` | Departments and department heads, linked to a university |
| `COURSE` | Courses with level, degree type, delivery mode and enrolment limits |
| `STUDENT` | Students linked to a course and university (grades, fees, status) |
| `PROFESSOR` | Staff linked to courses and departments |

It uses primary and foreign keys, `UNIQUE` / `NOT NULL` constraints, a view (`student_course_professor`) joining students, courses and professors, and a set of commented example queries: `UPDATE` and `DELETE` with date logic, filtering, sorting and `LIKE` searches.

## Run it

```sql
-- MySQL 8 / MySQL Workbench
CREATE DATABASE university;
-- then run university_schema_and_data.sql
```

## Notes

All data is fictional sample data. The database design (entities, attributes, relationships and business rules) was documented in the original coursework report, which is not included here.
