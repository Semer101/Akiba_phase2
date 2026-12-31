# Knowledge Base / Support Docs API

## Project Overview

This project implements the database foundation of a Knowledge Base / Support Docs API using Django and PostgreSQL.

It allows technical documents to be organized into categories, assigned reusable tags, and associated with authors.

The project demonstrates Django models, database relationships, migrations, Django Admin, ORM queries, database seeding, and query optimization.

## Technologies Used

- Python 3.13
- Django 6.1
- PostgreSQL
- psycopg
- python-dotenv
- Django Debug Toolbar

## Project Features

- Category, Tag, and Document models.
- One-to-many relationships between authors and documents.
- One-to-many relationships between categories and documents.
- Many-to-many relationships between documents and tags.
- Django Admin customization.
- Database migrations.
- Custom management command for seeding sample data.
- ORM filtering, aggregation, annotation, and F expressions.
- Query optimization using `select_related()` and `prefetch_related()`.
- SQL query inspection using Django Debug Toolbar.

## Database Models

### Category
- name
- description
- created_at

### Tag
- name

### Document
- title
- slug
- body
- author
- category
- tags
- is_published
- views
- created_at
- updated_at

## Database Relationships

- A user can author multiple documents.
- A category can contain multiple documents.
- A document can belong to one category.
- A document can have multiple tags.
- A tag can be associated with multiple documents.

## Setup Instructions

### 1. Clone the repository

```bash
git clone https://github.com/Semer101/Akiba_phase2/tree/main/week-2-django-kb-api
cd week-2-django-kb-api
```

### 2. Create a virtual environment

```bash
python -m venv .venv
```

Activate it on Windows:

```powershell
.venv\Scripts\Activate
```

### 3. Install dependencies

```bash
pip install -r requirements.txt
```

### 4. Configure environment variables

Create a `.env` file in the project root.

Add the following variables with your local PostgreSQL credentials:

```env
SECRET_KEY=your-secret-key
DEBUG=True

DB_NAME=knowledge_base_django
DB_USER=postgres
DB_PASSWORD=your-database-password
DB_HOST=localhost
DB_PORT=5432
```

Never commit your `.env` file or real credentials.

### 5. Create the PostgreSQL database

Create a PostgreSQL database named:

```text
knowledge_base_django
```

### 6. Apply migrations

```bash
python manage.py migrate
```

### 7. Create an administrator account

```bash
python manage.py createsuperuser
```

### 8. Seed sample data

```bash
python manage.py seed_data
```

The seed command creates sample categories, tags, authors, and up to 1,000 sample documents. It uses `get_or_create()` to avoid creating duplicate records when rerun.

### 9. Start the development server

```bash
python manage.py runserver 8001
```

Open:

```text
http://127.0.0.1:8001/admin/
```

## ORM Practice

The project demonstrates:

- Retrieving all documents.
- Filtering published and unpublished documents.
- Case-insensitive searches using `icontains`.
- Numeric filtering using `gt`.
- Ordering and slicing QuerySets.
- Filtering through related models.
- Complex queries using `Q`.
- Updating fields using `F`.
- Aggregations using `Avg` and `Sum`.
- Related-object counting using `annotate()` and `Count`.

## Query Optimization

The project demonstrates the N+1 query problem and how to solve it.

### Unoptimized approach

```python
Document.objects.all()

for document in documents[:100]:
    print(
        document.title,
        document.author.username,
        document.category.name,
        list(document.tags.all())
    )
```

**Query count: 301**

### Optimized approach

```python
documents = (
    Document.objects
    .select_related("author", "category")
    .prefetch_related("tags")
)
```

**Query count: 2**

### Results

The optimized implementation reduced the number of database queries from 301 to 2, representing approximately 99.34% fewer queries.

- `select_related()` retrieves foreign-key relationships using SQL JOINs.
- `prefetch_related()` retrieves many-to-many relationships separately and combines the results in Python.

## Django Debug Toolbar

Django Debug Toolbar was configured to inspect SQL queries, query execution times, duplicate queries, and database performance.

The Documents admin page generated 6 queries during inspection.

## Security Considerations

- Database credentials are stored in environment variables.
- Secret keys are not committed to version control.
- Django's built-in authentication system is used for author relationships.
- The author relationship uses `PROTECT` to prevent deleting users who have authored documents.

## Author

Developed as part of the Akiba Technologies Backend Development Bootcamp.

## License

Educational project.
