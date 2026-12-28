# SQL UPDATE and DELETE Commands

## 1. UPDATE Command

The `UPDATE` command is used to modify existing records in a table.

### Syntax

```sql
UPDATE table_name
SET column_name = value
WHERE condition;
```

### Example

```sql
UPDATE students
SET marks = 95
WHERE id = 101;
```

Updates the marks of the student whose ID is 101 to 95.

### Updating Multiple Columns

```sql
UPDATE students
SET marks = 90, city = 'Bangalore'
WHERE id = 101;
```

Updates both marks and city for the specified student.

### UPDATE Without WHERE

```sql
UPDATE students
SET marks = 50;
```

Updates marks to 50 for **every row** in the table.

## 2. DELETE Command

The `DELETE` command is used to remove records from a table.

### Syntax

```sql
DELETE FROM table_name
WHERE condition;
```

### Example

```sql
DELETE FROM students
WHERE id = 101;
```

Deletes the student whose ID is 101.

### DELETE with Multiple Conditions

```sql
DELETE FROM students
WHERE city = 'Bangalore' AND marks < 40;
```

Deletes students from Bangalore whose marks are below 40.

### DELETE Without WHERE

```sql
DELETE FROM students;
```

Deletes **all rows** from the table but keeps its structure.

## 3. UPDATE vs DELETE

| UPDATE | DELETE |
|---|---|
| Modifies existing records | Removes existing records |
| Uses `SET` | Does not use `SET` |
| Changes column values | Deletes entire matching rows |
| Table structure remains | Table structure remains |

## 4. Important Points

- `UPDATE` modifies existing data.
- `DELETE` removes records.
- `WHERE` specifies which rows to affect.
- Without `WHERE`, UPDATE affects all rows.
- Without `WHERE`, DELETE removes all rows.
- Always check your WHERE condition before executing.

## Summary

`UPDATE` changes existing records, while `DELETE` removes records from a table.

