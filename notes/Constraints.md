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


# Primary Key and Foreign Key in SQL

## 1. Primary Key

A **Primary Key** is a column (or combination of columns) that uniquely identifies each row in a table.

### Example

```sql
CREATE TABLE user (
    id INT PRIMARY KEY,
    name VARCHAR(30)
);
```

Here, `id` is the Primary Key.

### Rules of Primary Key

- Every value must be unique.
- Cannot contain NULL values.
- A table can have only one Primary Key constraint.
- A Primary Key can consist of multiple columns (Composite Primary Key).

## 2. Foreign Key

A **Foreign Key** is a column that creates a relationship between two tables by referencing a key in another table.

### Example

```sql
CREATE TABLE post (
    id INT PRIMARY KEY,
    content VARCHAR(50),
    user_id INT,
    FOREIGN KEY (user_id) REFERENCES user(id)
);
```

Here:
- `user_id` is the Foreign Key.
- `user(id)` refers to the `id` column in the `user` table.
- It connects each post to the user who created it.

### Example Data

**User Table**

| id (PK) | name |
|---|---|
| 1 | Pavan |
| 2 | Rahul |

**Post Table**

| id (PK) | content | user_id (FK) |
|---|---|---|
| 101 | Hello World | 1 |
| 102 | Learning SQL | 1 |
| 103 | Good Morning | 2 |

In this example:
- Pavan (`id = 1`) created two posts.
- Rahul (`id = 2`) created one post.

### Rules of Foreign Key

- A Foreign Key references a Primary Key or another eligible unique key in another table.
- It maintains referential integrity.
- It prevents inserting a non-NULL reference value that does not exist in the referenced table.
- It can contain duplicate values.
- It can contain NULL values unless declared NOT NULL.
- A table can have multiple Foreign Keys.

## 3. Primary Key vs Foreign Key

| Primary Key | Foreign Key |
|---|---|
| Uniquely identifies a row | Creates a relationship between tables |
| Must contain unique values | Can contain duplicate values |
| Cannot be NULL | Can be NULL unless restricted |
| One Primary Key constraint per table | Multiple Foreign Key constraints allowed |
| Identifies records | References another table's key |

## 4. Why Do We Need Them?

Consider an Instagram database:

- `user` table stores user information.
- `post` table stores posts.
- Primary Key identifies each user and each post.
- Foreign Key connects each post to its creator.

Without Foreign Keys, a post could refer to a user ID that does not exist, resulting in inconsistent data.

## 5. SQL Syntax

### Creating a Primary Key

```sql
CREATE TABLE user (
    id INT PRIMARY KEY,
    name VARCHAR(30)
);
```

### Creating a Foreign Key

```sql
CREATE TABLE post (
    id INT PRIMARY KEY,
    content VARCHAR(50),
    user_id INT,
    FOREIGN KEY (user_id) REFERENCES user(id)
);
```

### Adding a Primary Key to an Existing Table

```sql
ALTER TABLE user
ADD PRIMARY KEY (id);
```

### Adding a Foreign Key to an Existing Table

```sql
ALTER TABLE post
ADD CONSTRAINT fk_user
FOREIGN KEY (user_id) REFERENCES user(id);
```

## 6. Primary Key vs UNIQUE

```sql
ALTER TABLE user
MODIFY COLUMN id INT UNIQUE;
```

The UNIQUE constraint prevents duplicate values, but it is not the same as a Primary Key.

| PRIMARY KEY | UNIQUE |
|---|---|
| Does not allow NULL | Can allow NULL |
| Prevents duplicate values | Prevents duplicate values |
| Only one PK constraint per table | Multiple UNIQUE constraints allowed |
| Identifies each row | Ensures uniqueness |

**Important:** A Foreign Key can reference a suitable UNIQUE key or Primary Key. Therefore, the `UNIQUE` constraint on `user.id` in our example allows `post.user_id` to reference it.

For a typical user table, `id INT PRIMARY KEY` is generally the better choice.

## Quick Revision

- **Primary Key:** Uniquely identifies a record.
- **Foreign Key:** Connects a record to another table.
- **Referential Integrity:** Ensures relationships between tables remain valid.
- **Composite Primary Key:** A Primary Key made using multiple columns.

//more about PRIMARY KEY AND FOREIGN KEY
