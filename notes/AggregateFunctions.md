# SQL Aggregate Functions

## 1. What are Aggregate Functions?

Aggregate functions perform calculations on multiple rows and return a **single result**.

## 2. Common Aggregate Functions

| Function | Purpose |
|---|---|
| `COUNT()` | Counts rows or non-NULL values |
| `SUM()` | Calculates the total |
| `AVG()` | Calculates the average |
| `MAX()` | Returns the maximum value |
| `MIN()` | Returns the minimum value |

## 3. Examples

### COUNT()
Counts the number of records.

```sql
SELECT COUNT(*) FROM student;
```

Counts all rows in the table.

```sql
SELECT COUNT(name) FROM student;
```

Counts rows where `name` is not NULL.

### SUM()
Calculates the total of a numeric column.

```sql
SELECT SUM(age) FROM student;
```

### AVG()
Calculates the average value.

```sql
SELECT AVG(age) FROM student;
```

### MAX()
Returns the highest value.

```sql
SELECT MAX(age) FROM student;
```

### MIN()
Returns the lowest value.

```sql
SELECT MIN(age) FROM student;
```

## 4. Aggregate Functions with WHERE

Aggregate functions can be used with `WHERE` to filter records before calculation.

```sql
SELECT AVG(age)
FROM student
WHERE age >= 20;
```

Calculates the average age of students aged 20 or above.

## 5. Important Points

- Aggregate functions calculate results from multiple rows.
- `COUNT(*)` counts all rows.
- `COUNT(column)` ignores NULL values.
- `SUM()` and `AVG()` work with numeric values.
- `MAX()` and `MIN()` find the highest and lowest values.
- Aggregate functions generally ignore NULL values, except `COUNT(*)`, which counts rows regardless of NULLs.

## Summary

Aggregate functions are used to summarize data and perform calculations such as counting, totaling, averaging and finding maximum or minimum values.