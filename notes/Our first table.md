# 8. Database Queries

SQL queries are commands used to interact with a database and perform operations on stored data.

## 1. CREATE DATABASE

Creates a new database.

```sql
CREATE DATABASE college;
```

## 2. USE

Selects a database to work with.

```sql
USE college;
```

## 3. CREATE TABLE

Creates a table inside the selected database.

```sql
CREATE TABLE student (
    roll_no INT,
    name VARCHAR(30),
    age INT
);
```

### Data Types Used

- `INT` – Stores integer values.
- `VARCHAR(30)` – Stores variable-length strings with a maximum length of 30 characters.

## 4. INSERT INTO

Inserts records into a table.

**Inserting a single record:**

```sql
INSERT INTO student
VALUES (101, 'Pavan', 20);
```

**Inserting multiple records:**

```sql
INSERT INTO student
VALUES
(101, 'Pavan', 20),
(102, 'Rahul', 21),
(103, 'Ananya', 19);
```

**Inserting data into specific columns:**

```sql
INSERT INTO student (roll_no, name, age)
VALUES (104, 'Kiran', 20);
```

## 5. SELECT

Retrieves data from a table.

**Display all columns and records:**

```sql
SELECT * FROM student;
```

- `SELECT` – Retrieves data.
- `*` – Represents all columns.
- `FROM` – Specifies the table from which data is retrieved.

## Important Points

1. SQL statements generally end with a semicolon (`;`).
2. A table consists of rows and columns.
3. Multiple records can be inserted using one `INSERT INTO` statement.
4. `VARCHAR(n)` specifies the maximum character length.
5. `SELECT *` retrieves all columns from the selected table.