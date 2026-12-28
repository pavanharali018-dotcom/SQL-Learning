# SQL WHERE Clause

## 1. What is the WHERE Clause?

The `WHERE` clause is used to filter records based on a specified condition.

It returns only those rows that satisfy the given condition.

### Syntax

```sql
SELECT column1, column2
FROM table_name
WHERE condition;
```

### Example

```sql
SELECT *
FROM student
WHERE age > 20;
```

This returns only students whose age is greater than 20.

## 2. WHERE with Comparison Operators

SQL supports the following comparison operators:

| Operator | Meaning |
|---|---|
| `=` | Equal to |
| `!=` | Not equal to |
| `<>` | Not equal to |
| `>` | Greater than |
| `<` | Less than |
| `>=` | Greater than or equal to |
| `<=` | Less than or equal to |

### Examples

```sql
SELECT * FROM student WHERE age = 20;

SELECT * FROM student WHERE age != 20;

SELECT * FROM student WHERE age > 19;

SELECT * FROM student WHERE age <= 21;
```

## 3. WHERE with AND

The `AND` operator returns records only when **all specified conditions are true**.

### Example

```sql
SELECT *
FROM student
WHERE age > 19 AND age < 22;
```

Returns students whose age is greater than 19 and less than 22.

## 4. WHERE with OR

The `OR` operator returns records when **at least one condition is true**.

### Example

```sql
SELECT *
FROM student
WHERE age = 19 OR age = 21;
```

Returns students aged 19 or 21.

## 5. WHERE with NOT

The `NOT` operator reverses a condition.

### Example

```sql
SELECT *
FROM student
WHERE NOT age = 20;
```

Returns students whose age is not 20.

Equivalent:

```sql
SELECT *
FROM student
WHERE age != 20;
```

## 6. BETWEEN Operator

`BETWEEN` filters values within a specified range.

It is inclusive, meaning both the lower and upper boundaries are included.

### Example

```sql
SELECT *
FROM student
WHERE age BETWEEN 19 AND 21;
```

Returns students aged 19, 20 or 21.

Equivalent:

```sql
SELECT *
FROM student
WHERE age >= 19 AND age <= 21;
```

## 7. IN Operator

`IN` checks whether a value matches any value in a specified list.

### Example

```sql
SELECT *
FROM student
WHERE age IN (19, 21);
```

Returns students whose age is either 19 or 21.

Equivalent:

```sql
SELECT *
FROM student
WHERE age = 19 OR age = 21;
```

## 8. LIKE Operator

`LIKE` is used to search for patterns in text values.

It uses two important wildcard characters:

| Wildcard | Meaning |
|---|---|
| `%` | Matches zero or more characters |
| `_` | Matches exactly one character |

### Examples

```sql
-- Names starting with P
SELECT * FROM student
WHERE name LIKE 'P%';

-- Names ending with a
SELECT * FROM student
WHERE name LIKE '%a';

-- Names containing av
SELECT * FROM student
WHERE name LIKE '%av%';

-- Names with exactly 5 characters
SELECT * FROM student
WHERE name LIKE '_____';
```

## 9. IS NULL Operator

`IS NULL` checks whether a column contains NULL values.

### Example

```sql
SELECT *
FROM student
WHERE city IS NULL;
```

Returns students whose city is NULL.

To find records where city is not NULL:

```sql
SELECT *
FROM student
WHERE city IS NOT NULL;
```

**Important:** Never use `= NULL` or `!= NULL` to check NULL values. Use `IS NULL` or `IS NOT NULL`.

## 10. Combining Conditions

Multiple conditions can be combined using `AND`, `OR` and `NOT`.

### Example

```sql
SELECT *
FROM student
WHERE age >= 20 AND name LIKE 'P%';
```

Returns students who are at least 20 years old and whose names start with P.

Use parentheses when combining AND and OR to make the intended logic clear.

```sql
SELECT *
FROM student
WHERE age = 19 OR (age = 21 AND name LIKE 'R%');
```

## 11. Important Points

- `WHERE` filters rows based on conditions.
- It can be used with SELECT, UPDATE and DELETE.
- `AND` requires all conditions to be true.
- `OR` requires at least one condition to be true.
- `BETWEEN` includes both boundaries.
- `IN` checks multiple possible values.
- `LIKE` searches text patterns.
- `%` matches multiple characters; `_` matches one character.
- `IS NULL` checks for missing values.

## Summary

The WHERE clause is one of the most important SQL features because it allows us to retrieve, update or delete specific records instead of affecting the entire table.

# SQL ORDER BY and LIMIT

## 1. ORDER BY Clause

`ORDER BY` sorts records based on a specified column.

### Syntax
```sql
SELECT *
FROM table_name
ORDER BY column_name ASC;
```

- `ASC` – Ascending order (default)
- `DESC` – Descending order

### Examples
```sql
-- Sort by age (smallest to largest)
SELECT * FROM student
ORDER BY age ASC;

-- Sort by age (largest to smallest)
SELECT * FROM student
ORDER BY age DESC;
```

## 2. ORDER BY Multiple Columns

Sort by one column, then use another column to break ties.

```sql
SELECT * FROM student
ORDER BY age ASC, name ASC;
```

## 3. LIMIT Clause

`LIMIT` restricts the number of rows returned.

### Syntax
```sql
SELECT *
FROM table_name
LIMIT number;
```

### Example
```sql
SELECT * FROM student
LIMIT 3;
```

Returns at most 3 rows.

## 4. ORDER BY with LIMIT

Used to retrieve specific records based on sorting.

```sql
-- Top 3 oldest students
SELECT * FROM student
ORDER BY age DESC
LIMIT 3;

-- Youngest student
SELECT * FROM student
ORDER BY age ASC
LIMIT 1;
```

## 5. LIMIT with OFFSET

`OFFSET` skips a specified number of rows.

```sql
SELECT * FROM student
LIMIT 2 OFFSET 1;
```

Skips the first row and returns the next 2 rows.

## Quick Summary

| Clause | Purpose |
|---|---|
| ORDER BY | Sorts records |
| ASC | Ascending order |
| DESC | Descending order |
| LIMIT | Restricts rows returned |
| OFFSET | Skips rows |

**Note:** Without ORDER BY, SQL does not guarantee the order of returned rows.

# SQL GROUP BY Clause

## 1. What is GROUP BY?

The `GROUP BY` clause groups rows that have the same values in a specified column.

It is commonly used with aggregate functions such as `COUNT()`, `SUM()`, `AVG()`, `MAX()` and `MIN()`.

## 2. Syntax

```sql
SELECT column_name, AGGREGATE_FUNCTION(column_name)
FROM table_name
GROUP BY column_name;
```

## 3. Example

```sql
SELECT city, AVG(marks)
FROM students
GROUP BY city;
```

This groups students by city and calculates the average marks of each city.

## 4. GROUP BY with COUNT()

```sql
SELECT city, COUNT(*)
FROM students
GROUP BY city;
```

Counts the number of students in each city.

## 5. GROUP BY with ORDER BY

```sql
SELECT city, AVG(marks) AS average_marks
FROM students
GROUP BY city
ORDER BY average_marks ASC;
```

Groups students by city and sorts cities based on their average marks from lowest to highest.

## 6. GROUP BY Multiple Columns

```sql
SELECT city, gender, COUNT(*)
FROM students
GROUP BY city, gender;
```

Creates groups based on unique combinations of city and gender.

## 7. Important Points

- `GROUP BY` combines rows with matching values into groups.
- It is commonly used with aggregate functions.
- Each group produces one result row.
- In standard SQL, selected columns must generally be grouped or aggregated.
- `ORDER BY` sorts the grouped results.
- `WHERE` filters rows before grouping.

## Summary

`GROUP BY` is used to summarize data category-wise using aggregate functions.

# SQL HAVING Clause

## 1. What is HAVING?

The `HAVING` clause is used to filter groups created by the `GROUP BY` clause based on a condition.

It is commonly used with aggregate functions.

## 2. Syntax

```sql
SELECT column_name, AGGREGATE_FUNCTION(column_name)
FROM table_name
GROUP BY column_name
HAVING condition;
```

## 3. Example

```sql
SELECT city, AVG(marks)
FROM students
GROUP BY city
HAVING AVG(marks) > 75;
```

Returns cities whose average student marks are greater than 75.

## 4. HAVING with COUNT()

```sql
SELECT city, COUNT(*)
FROM students
GROUP BY city
HAVING COUNT(*) > 5;
```

Returns cities having more than 5 students.

## 5. WHERE vs HAVING

| WHERE | HAVING |
|---|---|
| Filters individual rows | Filters groups |
| Applied before grouping | Applied after grouping |
| Generally used before GROUP BY | Used after GROUP BY |
| Cannot directly filter aggregate results | Commonly filters aggregate results |

## 6. WHERE and HAVING Together

```sql
SELECT city, AVG(marks)
FROM students
WHERE marks > 40
GROUP BY city
HAVING AVG(marks) > 75;
```

- `WHERE` filters students whose marks are above 40.
- `GROUP BY` groups the remaining students by city.
- `HAVING` filters cities whose average marks are above 75.

## 7. Important Points

- `HAVING` is commonly used with `GROUP BY`.
- It filters grouped results.
- It supports aggregate functions like `AVG()`, `COUNT()` and `SUM()`.
- `WHERE` filters rows; `HAVING` filters groups.

## Summary

`HAVING` is used to filter grouped data based on aggregate conditions.




# SQL General Query Order

## 1. SQL Query Syntax Order

```sql
SELECT column_name, AGGREGATE_FUNCTION(column_name)
FROM table_name
WHERE condition
GROUP BY column_name
HAVING group_condition
ORDER BY column_name ASC
LIMIT number;