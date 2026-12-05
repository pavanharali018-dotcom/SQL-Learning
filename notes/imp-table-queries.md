# Important SQL Table Queries

## 1. Viewing Databases and Tables

### SHOW DATABASES
Displays all databases available in MySQL.

```sql
SHOW DATABASES;
```

### USE
Selects a database to work with.

```sql
USE college;
```

### SHOW TABLES
Displays all tables in the currently selected database.

```sql
SHOW TABLES;
```

---

## 2. Viewing Table Structure

### DESCRIBE
Displays the structure of a table, including column names, data types, keys and other properties.

```sql
DESCRIBE student;
```

### SHOW COLUMNS
Also displays the columns and their properties.

```sql
SHOW COLUMNS FROM student;
```

### SELECT *
Displays all columns and records from a table.

```sql
SELECT * FROM student;
```

---

## 3. ALTER TABLE

`ALTER TABLE` is used to modify the structure of an existing table.

### ADD COLUMN
Adds a new column to a table.

```sql
ALTER TABLE student
ADD COLUMN city VARCHAR(30);
```

### MODIFY COLUMN
Changes the data type or properties of an existing column.

```sql
ALTER TABLE student
MODIFY COLUMN name VARCHAR(50);
```

### RENAME COLUMN
Changes the name of an existing column.

```sql
ALTER TABLE student
RENAME COLUMN city TO location;
```

### DROP COLUMN
Removes a column and all its data from a table.

```sql
ALTER TABLE student
DROP COLUMN location;
```

**Note:** DROP COLUMN permanently removes that column and its stored values.

---

## 4. Renaming a Table

`RENAME TABLE` changes the name of an existing table.

```sql
RENAME TABLE student TO students;
```

To change it back:

```sql
RENAME TABLE students TO student;
```

---

## 5. CREATE TABLE IF NOT EXISTS

Creates a table only if a table with that name does not already exist.

```sql
CREATE TABLE IF NOT EXISTS student (
    roll_no INT,
    name VARCHAR(30),
    age INT
);
```

It prevents an error if the table already exists. It does not modify an existing table's structure.

---

## 6. DELETE vs TRUNCATE vs DROP

These commands have different purposes.

| Command | Purpose |
|---|---|
| DELETE | Removes selected rows or all rows |
| TRUNCATE | Removes all rows but keeps the table |
| DROP | Deletes the entire table, including its structure |

### DELETE
Removes records from a table.

```sql
DELETE FROM student
WHERE roll_no = 101;
```

The `WHERE` condition ensures that only the matching record is deleted.

### TRUNCATE
Removes all records while keeping the table structure.

```sql
TRUNCATE TABLE student;
```

### DROP
Deletes the complete table, including its structure and data.

```sql
DROP TABLE student;
```

**Important:** Be careful with DELETE without WHERE, TRUNCATE and DROP because they can remove large amounts of data.

---

## 7. Important Points to Remember

- `SHOW DATABASES` – Displays databases.
- `USE` – Selects a database.
- `SHOW TABLES` – Displays tables.
- `DESCRIBE` – Displays table structure.
- `SELECT *` – Displays all records and columns.
- `ALTER TABLE` – Modifies table structure.
- `RENAME TABLE` – Renames a table.
- `DELETE` – Removes rows.
- `TRUNCATE` – Removes all rows but keeps the table.
- `DROP` – Deletes the table completely.

**Remember:** SQL commands are generally grouped into categories such as DDL (structure), DML (data modification) and DQL (data retrieval). We'll learn these classifications in more detail as we progress.