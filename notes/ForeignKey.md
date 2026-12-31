# SQL FOREIGN KEY

## 1. What is a Foreign Key?

A `FOREIGN KEY` is a constraint used to establish a relationship between two tables.

It references a `PRIMARY KEY` or `UNIQUE` key in another table and helps maintain **referential integrity**.

## 2. Example

Consider two tables:

### Parent Table: `department`

```sql
CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);
```

### Child Table: `student`

```sql
CREATE TABLE student (
    id INT PRIMARY KEY,
    name VARCHAR(30),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);
```

Here, `dept_id` in the student table is a foreign key referencing `dept_id` in the department table.

A student can only reference a department that exists in the parent table.

## 3. Adding FOREIGN KEY to an Existing Table

```sql
ALTER TABLE student
ADD CONSTRAINT fk_student_department
FOREIGN KEY (dept_id)
REFERENCES department(dept_id);
```

## 4. Referential Integrity

A foreign key ensures that:
- A child record cannot reference a nonexistent parent record.
- A referenced parent record cannot be deleted or modified in a way that breaks the relationship, unless an appropriate action is specified.

## 5. ON DELETE and ON UPDATE

These options specify what happens when a referenced parent key is deleted or updated.

### CASCADE

Automatically deletes or updates related child records.

```sql
FOREIGN KEY (dept_id)
REFERENCES department(dept_id)
ON DELETE CASCADE
ON UPDATE CASCADE
```

### SET NULL

Sets the child foreign key to NULL when the parent is deleted.

```sql
FOREIGN KEY (dept_id)
REFERENCES department(dept_id)
ON DELETE SET NULL
```

The child column must allow NULL.

### RESTRICT

Prevents deleting or updating a referenced parent key when dependent child records exist.

## 6. Important Points

- Foreign keys establish relationships between tables.
- A foreign key can contain duplicate values.
- A foreign key can contain NULL unless declared NOT NULL.
- The referenced column must be a PRIMARY KEY or UNIQUE key.
- Foreign keys help maintain referential integrity.
- The parent table is referenced; the child table contains the foreign key.

## Summary

A FOREIGN KEY connects two tables and ensures that relationships between records remain valid.

