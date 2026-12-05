# SQL Constraints

## 1. What are Constraints?

Constraints are rules applied to columns in a table to control the type of data that can be stored.

They help maintain data accuracy, consistency and integrity.

## 2. NULL Constraint

`NULL` represents a missing or unknown value.

It means that a column is allowed to have no value.

Example:

```sql
CREATE TABLE student (
    roll_no INT,
    name VARCHAR(30) NULL
);
```

Here, the `name` column can contain NULL values.

**Important:** NULL is different from 0 or an empty string (`''`).

## 3. NOT NULL Constraint

`NOT NULL` ensures that a column cannot contain NULL values.

Example:

```sql
CREATE TABLE student (
    roll_no INT,
    name VARCHAR(30) NOT NULL
);
```

Here, every student record must have a name.

### Adding NOT NULL to an existing table

```sql
ALTER TABLE student
MODIFY COLUMN name VARCHAR(30) NOT NULL;
```

### Allowing NULL again

```sql
ALTER TABLE student
MODIFY COLUMN name VARCHAR(30) NULL;
```

**Note:** When using MODIFY COLUMN, specify the column's data type and preserve its other required properties.

## 4. UNIQUE Constraint

`UNIQUE` ensures that all values in a column are different.

Duplicate values are not allowed.

Example:

```sql
CREATE TABLE student (
    roll_no INT,
    email VARCHAR(50) UNIQUE
);
```

Here, every student must have a different email address.

### Adding UNIQUE to an existing table

```sql
ALTER TABLE student
ADD CONSTRAINT uq_student_email UNIQUE (email);
```

**Important:**
- Duplicate non-NULL values are not allowed.
- MySQL UNIQUE constraints allow multiple NULL values.
- A table can have multiple UNIQUE constraints.

## 5. DEFAULT Constraint

`DEFAULT` automatically inserts a predefined value when no value is supplied for that column in an INSERT statement.

Example:

```sql
CREATE TABLE student (
    roll_no INT,
    name VARCHAR(30),
    city VARCHAR(30) DEFAULT 'Bangalore'
);
```

If we insert a student without specifying the city:

```sql
INSERT INTO student (roll_no, name)
VALUES (101, 'Pavan');
```

The city will automatically be set to `Bangalore`.

### Adding DEFAULT to an existing table

```sql
ALTER TABLE student
ALTER COLUMN city SET DEFAULT 'Bangalore';
```

### Removing DEFAULT

```sql
ALTER TABLE student
ALTER COLUMN city DROP DEFAULT;
```

**Important:** DEFAULT is used when a column is omitted from an INSERT statement or when the `DEFAULT` keyword is explicitly used. Explicitly inserting NULL does not automatically apply the default.

## 6. Difference Between Constraints

| Constraint | Purpose |
|---|---|
| NULL | Allows missing values |
| NOT NULL | Does not allow missing values |
| UNIQUE | Prevents duplicate non-NULL values |
| DEFAULT | Provides a predefined value when no value is supplied |

## 7. Verifying Constraints

Use the following command to inspect the table structure:

```sql
DESCRIBE student;
```

To see the complete table definition, including constraints:

```sql
SHOW CREATE TABLE student;
```

## Key Takeaways

- Constraints maintain data integrity.
- NULL means a missing or unknown value.
- NOT NULL makes a value mandatory.
- UNIQUE prevents duplicate values.
- DEFAULT supplies a predefined value when one is not provided.
- ALTER TABLE allows us to add or modify constraints in an existing table.