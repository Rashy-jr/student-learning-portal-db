# SLP Database – PostgreSQL Backend

This directory contains the physical database model, PostgreSQL scripts and testing documentation for the Student Learning Portal (SLP). The database is the backend for the Python/PyQt6 desktop application developed for PROG211 OOP 1.

## Directory structure

```text
database/
├── physical_model/
│   └── SLP_Physical_ERD.md
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_insert_sample_data.sql
│   ├── 04_crud_queries.sql
│   ├── 05_advanced_features.sql
│   ├── 06_transactions.sql
│   └── 07_database_tests.sql
├── testing/
│   └── TEST_RESULTS_TEMPLATE.md
└── README.md
```

## Database overview

The schema contains 14 main tables:

1. `users`
2. `students`
3. `lecturers`
4. `administrators`
5. `departments`
6. `academic_terms`
7. `courses`
8. `enrollments`
9. `learning_materials`
10. `assignments`
11. `submissions`
12. `results`
13. `announcements`
14. `notifications`

Primary keys identify records, foreign keys define relationships, and UNIQUE and CHECK constraints help protect data integrity.

## Main database features

- User accounts and role-based access data for students, lecturers and administrators
- Student, lecturer and administrator profiles
- Department, academic-term and course management
- Student course enrolment
- Learning material and assignment records
- Student assignment submissions
- Results and lecturer feedback
- Announcements and notifications
- CRUD SQL queries
- `vw_course_details` view
- Seven database indexes
- `fn_student_average_marks` function
- `sp_record_result` stored procedure
- `trg_validate_result_marks` trigger
- Transaction examples using `BEGIN`, `COMMIT` and `ROLLBACK`

## PostgreSQL setup instructions

Use PostgreSQL 18 or a compatible supported version. Run the scripts in the following order.

1. Open pgAdmin or `psql` and connect to the PostgreSQL maintenance database, normally `postgres`.
2. Run [`sql/01_create_database.sql`](sql/01_create_database.sql) once to create `student_learning_portal`.
3. Connect to the newly created `student_learning_portal` database.
4. Run [`sql/02_create_tables.sql`](sql/02_create_tables.sql) to create the 14 tables and their constraints.
5. Run [`sql/03_insert_sample_data.sql`](sql/03_insert_sample_data.sql) to insert the demonstration records.
6. Run [`sql/05_advanced_features.sql`](sql/05_advanced_features.sql) to create the view, indexes, function, trigger and stored procedure.
7. Run [`sql/04_crud_queries.sql`](sql/04_crud_queries.sql) to demonstrate retrieval and CRUD query examples. Uncomment optional INSERT, UPDATE or DELETE examples only when you intend to execute them.
8. Run [`sql/06_transactions.sql`](sql/06_transactions.sql) to demonstrate transaction handling.
9. Run [`sql/07_database_tests.sql`](sql/07_database_tests.sql) and record the actual outputs in [`testing/TEST_RESULTS_TEMPLATE.md`](testing/TEST_RESULTS_TEMPLATE.md).

**Important:** `CREATE DATABASE` must be executed while connected to a different database. PostgreSQL does not allow `CREATE DATABASE` inside a transaction block.

## Demo account password setup

The sample-data SQL file uses placeholder values for `password_hash`. These are not valid login passwords. After importing the sample records, use the group's existing `scripts/set_demo_passwords.py` script in the Python project environment to generate valid PBKDF2 password hashes for the demonstration accounts. Do not add plain-text passwords or real account credentials to GitHub.

## How the database supports the OOP 1 application

The PyQt6 application connects to PostgreSQL through the root-level `database.py` module using `psycopg2`.

- `services/auth_services.py` handles password hashing, password verification and user authentication.
- `services/dashboard_service.py` contains the database operations used by the student, lecturer and administrator dashboards.
- The user interface calls these service functions to retrieve records and perform permitted create, update and delete operations.
- Successful database changes are committed, while failed operations are rolled back.

This separation allows the GUI to focus on user interaction while the service layer handles database access.

## Sample data

The supplied sample-data script is intended to insert 54 demonstration rows:

| Table | Rows |
|---|---:|
| users | 6 |
| students | 3 |
| lecturers | 2 |
| administrators | 1 |
| departments | 5 |
| academic_terms | 3 |
| courses | 4 |
| enrollments | 6 |
| learning_materials | 4 |
| assignments | 4 |
| submissions | 4 |
| results | 4 |
| announcements | 3 |
| notifications | 5 |
| **Total** | **54** |

File paths in sample learning materials and submissions are demonstration metadata. The corresponding files must exist in the application's file-storage folders if they are to be opened from the interface.

## Physical model

The physical model is stored in [`physical_model/SLP_Physical_ERD.md`](physical_model/SLP_Physical_ERD.md). GitHub can render the Mermaid ER diagram in that Markdown file.

Before submission, compare the ERD and SQL scripts against the final live PostgreSQL database. Update the files if the actual database contains different columns, data types, constraints or relationships.

## Database testing and evidence

The test script provides queries for checking table existence, sample record counts, referential integrity, the course view, the average marks function, indexes, trigger and stored procedure definitions, and result-mark integrity.

The SQL test script does not automatically prove that all tests passed. Execute the queries, inspect the results, capture screenshots from pgAdmin and complete the testing evidence log with the actual outcomes.

## Security and repository guidance

- Never commit database passwords or other secrets.
- Never commit plain-text user passwords or private student records.
- Keep local database credentials outside version control.
- Use parameterized SQL in Python.
- Verify that the SQL scripts can recreate the submitted database.
- Ensure the ERD, SQL files and test evidence correspond to the same final schema.

**Group members:** [Add group member names]

**Database Systems lecturer:** Sheik Umar Kanu
