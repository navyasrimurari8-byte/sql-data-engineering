# 🗄️ SQL Data Engineering — Queries, CTEs & Triggers

![SQL](https://img.shields.io/badge/MySQL-8.0-blue?logo=mysql)
![Level](https://img.shields.io/badge/Level-Intermediate-yellow)
![Status](https://img.shields.io/badge/Status-Complete-brightgreen)

---

## 📌 Project Overview

A collection of practical SQL scripts demonstrating intermediate-to-advanced MySQL skills — covering data quality operations (duplicate detection and removal), advanced query techniques (CTEs, Window Functions), database automation (Triggers), and analytical queries on the IMDB dataset.

These scripts represent real-world data engineering patterns used in production analytics environments.

---

## 📁 Files

| File | Description |
|---|---|
| `remdup.sql` | Duplicate detection and removal using CTEs + ROW_NUMBER() window function |
| `triggersql.sql` | BEFORE INSERT trigger with conditional validation logic |
| `imdb.sql` | Analytical queries on IMDB dataset — JOINs, subqueries, aggregations |

---

## 🔧 Tools

`MySQL 8.0` · `SQL Workbench / DBeaver`

---

## 📂 Script Details

### `remdup.sql` — Duplicate Removal Pipeline

**Technique used:** CTE + ROW_NUMBER() Window Function with PARTITION BY

```sql
-- Identify duplicates using CTE
WITH duplicate_cte AS (
    SELECT *, ROW_NUMBER() OVER (
        PARTITION BY empid, empname, age
    ) AS row_num
    FROM employee
)
SELECT * FROM duplicate_cte WHERE row_num > 1;
```

**What this does:**
- Uses a Common Table Expression (CTE) to create a temporary result set
- Applies `ROW_NUMBER()` window function partitioned by business key columns
- Any record with `row_num > 1` is a duplicate
- Creates a staging table, inserts with row numbers, deletes duplicates, drops helper column

**Why this matters:** This is the industry-standard approach for duplicate removal in production databases — safer than `DISTINCT` and auditable.

---

### `triggersql.sql` — Data Validation Trigger

**Technique used:** BEFORE INSERT Trigger with Conditional Logic

```sql
CREATE TRIGGER agecheck BEFORE INSERT ON students
FOR EACH ROW
BEGIN
  IF NEW.age < 0 THEN
    SET NEW.age = 0;
  END IF;
END;
```

**What this does:**
- Creates a trigger that fires automatically before every INSERT on the `students` table
- Validates that age cannot be negative — auto-corrects to 0
- Demonstrates database-level data integrity enforcement

**Why this matters:** Triggers enforce business rules at the database layer — no application code can bypass them.

---

### `imdb.sql` — IMDB Dataset Analysis

**Techniques used:** JOINs, Subqueries, GROUP BY, Aggregations, Filtering

Sample queries cover:
- Finding top-rated movies by genre
- Identifying directors with the most films
- Revenue analysis by production company
- Actor filmography queries using multi-table JOINs
- Subquery-based ranking and filtering

---

## 💡 Key SQL Concepts Demonstrated

| Concept | Script |
|---|---|
| Common Table Expressions (CTEs) | remdup.sql |
| Window Functions (ROW_NUMBER, PARTITION BY) | remdup.sql |
| BEFORE INSERT Trigger | triggersql.sql |
| Conditional Logic in Triggers (IF/THEN) | triggersql.sql |
| Multi-table JOINs | imdb.sql |
| Subqueries | imdb.sql |
| GROUP BY + Aggregations | imdb.sql |
| DDL (CREATE TABLE, ALTER TABLE) | remdup.sql |
| DML (INSERT, DELETE, UPDATE) | remdup.sql, triggersql.sql |

---

## 🚀 How to Use

```sql
-- Run in MySQL Workbench or any MySQL 8.0+ client
-- 1. Create your database
CREATE DATABASE analytics_practice;
USE analytics_practice;

-- 2. Run scripts in this order:
--    imdb.sql (creates and populates tables)
--    remdup.sql (duplicate removal demo)
--    triggersql.sql (trigger demo)
```

---

## 👩‍💻 Author

**Navya Sri Murari** | navyasrimurari8@gmail.com | Hyderabad, India
🔗 [Tableau Public](https://public.tableau.com/app/profile/navya.murari/vizzes)
