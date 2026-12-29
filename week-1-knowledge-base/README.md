# Knowledge Base / Support Docs API

## 1. Project Overview

This project implements the PostgreSQL database foundation for a Knowledge Base / Support Docs API.

It allows users to create technical documents, organize them into categories, and assign reusable tags.

The project uses PostgreSQL, raw SQL, and Python with psycopg to manage and analyze the database.

## 2. Technologies

- PostgreSQL
- pgAdmin 4
- Python
- psycopg
- python-dotenv
- SQL

## 3. Database Design

The database contains five tables:

| Table | Description |
|---|---|
| users | Stores user information. |
| documents | Stores knowledge base articles. |
| categories | Organizes documents into categories. |
| tags | Stores reusable document tags. |
| document_tags | Manages document-tag relationships. |

### Relationships

- One user can create many documents (One-to-Many).
- One category can contain many documents (One-to-Many).
- One document can have many tags.
- One tag can belong to many documents.
- The document_tags table resolves the Many-to-Many relationship between documents and tags.

### Entity Relationship Diagram (ERD)

The following diagram illustrates the database structure, primary keys, foreign keys, and relationships.

![Knowledge Base ERD](docs/erd.png)

### Database Normalization

The database follows Third Normal Form (3NF).

- Each table has a primary key.
- Each non-key attribute depends on the primary key.
- User, category, and tag information is stored separately rather than duplicated across documents.
- The document_tags junction table manages the many-to-many relationship.

This design reduces unnecessary data duplication and improves data consistency.

## 4. Project Structure

```text
week-1-knowledge-base/
├── database/
│   ├── schema.sql
│   ├── seed.sql
│   ├── queries.sql
│   └── indexes.sql
├── scripts/
│   └── connect_db.py
├── docs/
│   ├── erd.png
│   ├── erd.md
│   └── .env.example
├── .gitignore
├── requirements.txt
└── README.md
```

**Note:** The actual `.env` file is created locally and excluded from version control.

## 5. Database Setup

### Prerequisites

- PostgreSQL
- pgAdmin 4
- Python 3
- Git

### Step 1: Create the database

Open pgAdmin and create a database named:

```sql
knowledge_base_db
```

### Step 2: Create the database schema

Open the `knowledge_base_db` database in pgAdmin Query Tool.

Execute:

```text
database/schema.sql
```

This creates the five required tables and their constraints.

### Step 3: Insert sample data

Execute:

```text
database/seed.sql
```

The seed script inserts:

- 5 users
- 5 categories
- 10 tags
- 20 documents
- 40 document-tag relationships

### Step 4: Create database indexes

Execute:

```text
database/indexes.sql
```

This creates an index on the `category_id` column of the documents table.

## 6. Python Environment Setup

Create a Python virtual environment:

```bash
python -m venv .venv
```

Activate it on Windows:

```powershell
.venv\Scripts\Activate.ps1
```

Install the required dependencies:

```bash
pip install -r requirements.txt
```

### Environment Configuration

Create a `.env` file in the project root using the structure provided in `docs/.env.example`.

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=knowledge_base_db
DB_USER=postgres
DB_PASSWORD=your_password
```

Replace the placeholder password with your PostgreSQL password.

**Security:** Never commit `.env` or database credentials to GitHub. The `.gitignore` file excludes the local environment configuration.

## 7. Analytical SQL Queries

The `database/queries.sql` file contains five analytical queries:

1. **Documents per user:** Counts documents created by each user.
2. **Documents per category:** Counts documents belonging to each category.
3. **Most frequently used tags:** Identifies tags with the highest usage.
4. **User document activity:** Finds users who have created more than three documents using GROUP BY and HAVING.
5. **Author and category analysis:** Calculates document counts and average document title lengths for each author and category.

The queries demonstrate JOIN operations, aggregate functions, GROUP BY, and HAVING.

They can be executed using the pgAdmin Query Tool.

## 8. Python Database Connection

The `scripts/connect_db.py` script connects Python to PostgreSQL using credentials stored in `.env`.

It performs the following operations:

- Loads database configuration using python-dotenv.
- Establishes a PostgreSQL connection using psycopg.
- Executes the five analytical SQL queries.
- Displays column names and query results.
- Handles database connection and query errors.
- Closes the database connection after execution.

Run the script from the project root:

```bash
python scripts/connect_db.py
```

## 9. Index Performance Analysis

### Objective

The purpose of this experiment was to investigate how an index affects query execution in PostgreSQL.

### Query Analyzed

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM documents
WHERE category_id = 3;
```

### Index Created

```sql
CREATE INDEX IF NOT EXISTS idx_documents_category_id
ON documents(category_id);
```

The index was created on `documents.category_id` to support category-based filtering and joins.

### Before-and-After Results

| Metric | Before Index | After Index |
|---|---|---|
| Query plan | Sequential Scan | Sequential Scan |
| Rows returned | 6 | 6 |
| Plan node actual time | 0.014–0.015 ms | 0.032–0.034 ms |
| Index used | No | No |

*Note: The actual execution time reported before indexing was 0.027 ms. A complete after-index execution time should be captured separately using EXPLAIN (ANALYZE, BUFFERS) for a direct total-time comparison.*

### Analysis

PostgreSQL continued to use a Sequential Scan after the index was created.

This is expected because the documents table contains only 20 records. For a small table, scanning all rows can be more efficient than accessing an index.

Although the index was successfully created, PostgreSQL's query planner determined that a Sequential Scan was still the more suitable execution plan.

The index may become more useful as the database grows and category-based queries need to process larger amounts of data.

The experiment demonstrates that creating an index does not guarantee that PostgreSQL will use it. The query planner selects an execution strategy based on estimated costs.

## 10. Author

Knowledge Base / Support Docs API

Phase 2 Week 1 Project: Schema Design & Raw SQL
