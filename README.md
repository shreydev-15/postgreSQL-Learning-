# PostgreSQL Learning

A hands-on PostgreSQL learning repository made up of ten SQL files. The lessons build on a shared sample database for employees, departments, products, customers, and orders.

## Lessons

| File | Topics |
| --- | --- |
| [`main.sql`](main.sql) | DDL, tables, columns, constraints, defaults, and `ALTER TABLE` |
| [`main2.sql`](main2.sql) | DML and sample data: `INSERT`, `UPDATE`, and `DELETE` |
| [`main3.sql`](main3.sql) | DQL basics: selecting columns, filtering, sorting, `LIKE`, and pagination |
| [`main4.sql`](main4.sql) | Joins: inner, left, right, full outer, cross, and self joins |
| [`main5.sql`](main5.sql) | Aggregate functions such as `COUNT`, `SUM`, `AVG`, `MIN`, and `MAX` |
| [`main6.sql`](main6.sql) | `GROUP BY`, `WHERE`, and filtering groups with `HAVING` |
| [`main7.sql`](main7.sql) | Subqueries and derived tables |
| [`main8.sql`](main8.sql) | Common table expressions (CTEs) with `WITH` |
| [`main9.sql`](main9.sql) | Window functions, partitions, and ranking |
| [`main10.sql`](main10.sql) | `UNION`, `UNION ALL`, and a basic index example |

## Getting started

1. Install PostgreSQL and open a SQL client such as `psql` or pgAdmin.
2. Create and connect to a **new, empty database** for these exercises.
3. In `main.sql`, uncomment and run the `departments` table creation and sample insert statements at the top. The employee examples depend on those department records.
4. Run the rest of `main.sql`, then proceed through `main2.sql` to `main10.sql` in order. Later files use tables and data created in earlier lessons.

These files are practice material, not a packaged application or a fully automated migration sequence. Run statements or sections as you study them; some examples are independent experiments and may need adjustment to run as one uninterrupted script.

## Notes

- The examples use PostgreSQL syntax and features such as `SERIAL` and `now()`; use PostgreSQL rather than a different SQL dialect.
- Several statements change or delete data. In particular, `main2.sql` contains broad update/delete examples. Use a disposable learning database and review each statement before running it.
- The scripts share table names and sample records. Re-running setup statements in the same database may fail because tables or unique values already exist.
