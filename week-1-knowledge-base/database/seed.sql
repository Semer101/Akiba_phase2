
-- =====================================================
-- Sample Data (Seed Script)
-- =====================================================

-- TABLE 1: USERS
INSERT INTO users (username, email, full_name, password_hash)
VALUES
('alice_dev', 'alice@example.com', 'Alice Johnson', 'seed_hash_not_real'),
('bob_backend', 'bob@example.com', 'Bob Smith', 'seed_hash_not_real'),
('carol_db', 'carol@example.com', 'Carol Williams', 'seed_hash_not_real'),
('david_api', 'david@example.com', 'David Brown', 'seed_hash_not_real'),
('emma_admin', 'emma@example.com', 'Emma Davis', 'seed_hash_not_real')
ON CONFLICT (username) DO NOTHING;

-- TABLE 2: CATEGORIES
INSERT INTO categories (name, description)
VALUES
('Python Programming', 'Python language tutorials and best practices'),
('Web Development', 'Web development concepts and frameworks'),
('Database Systems', 'Database design, SQL, and database management'),
('API Development', 'REST APIs, authentication, and backend services'),
('Software Engineering', 'Testing, design patterns, and development practices')
ON CONFLICT (name) DO NOTHING;

-- TABLE 3: TAGS
INSERT INTO tags (name)
VALUES
('Python'),
('Django'),
('PostgreSQL'),
('SQL'),
('REST API'),
('Authentication'),
('Testing'),
('Beginner'),
('Security'),
('Best Practices')
ON CONFLICT (name) DO NOTHING;

-- TABLE 4: DOCUMENTS
INSERT INTO documents
    (title, slug, content, summary, status, user_id, category_id)
SELECT
    v.title,
    v.slug,
    v.content,
    v.summary,
    v.status,
    u.id,
    c.id
FROM (
    VALUES
    (
        'Python Variables and Data Types',
        'python-variables-data-types',
        'Python supports integers, floats, strings, booleans, lists, tuples, sets, and dictionaries. Variables are created through assignment. Understanding data types helps developers write correct and readable programs.',
        'Introduction to Python variables and common data types.',
        'published',
        'alice_dev',
        'Python Programming'
    ),
    (
        'Python Functions and Parameters',
        'python-functions-parameters',
        'Functions are reusable blocks of code defined using def. Parameters allow functions to receive input. Return statements provide output. Functions improve modularity and reduce code duplication.',
        'Learn how to create reusable Python functions.',
        'published',
        'alice_dev',
        'Python Programming'
    ),
    (
        'Python Exception Handling',
        'python-exception-handling',
        'Python uses try, except, else, and finally blocks to handle exceptions. Proper exception handling prevents unexpected failures and allows applications to respond safely to errors.',
        'Handle Python errors safely and effectively.',
        'published',
        'bob_backend',
        'Python Programming'
    ),
    (
        'Python Virtual Environments',
        'python-virtual-environments',
        'Virtual environments isolate project dependencies. Create one using python -m venv .venv and activate it before installing packages. This prevents dependency conflicts between projects.',
        'Manage isolated Python dependencies.',
        'published',
        'alice_dev',
        'Python Programming'
    ),
    (
        'Introduction to Django',
        'introduction-to-django',
        'Django is a Python web framework that provides routing, ORM, templates, authentication, and administrative tools. It follows a model-template-view architectural pattern.',
        'An introduction to Django and its core features.',
        'published',
        'bob_backend',
        'Web Development'
    ),
    (
        'Django Models and ORM',
        'django-models-and-orm',
        'Django models define database structures using Python classes. The ORM translates model operations into SQL queries and supports relationships, filtering, creation, and updates.',
        'Understand Django models and database interaction.',
        'published',
        'bob_backend',
        'Database Systems'
    ),
    (
        'Django URL Routing',
        'django-url-routing',
        'Django URL patterns map incoming HTTP requests to views. Routes can include path parameters and should be organized clearly to maintain application structure.',
        'Connect HTTP requests to Django views.',
        'published',
        'alice_dev',
        'Web Development'
    ),
    (
        'PostgreSQL Database Basics',
        'postgresql-database-basics',
        'PostgreSQL is an open-source relational database management system. It supports SQL, transactions, constraints, indexes, and advanced data types.',
        'Explore the fundamentals of PostgreSQL.',
        'published',
        'carol_db',
        'Database Systems'
    ),
    (
        'SQL Primary and Foreign Keys',
        'sql-primary-foreign-keys',
        'Primary keys uniquely identify rows. Foreign keys enforce relationships between tables and maintain referential integrity. These constraints help keep relational data consistent.',
        'Learn how primary and foreign keys maintain data integrity.',
        'published',
        'carol_db',
        'Database Systems'
    ),
    (
        'Database Normalization and 3NF',
        'database-normalization-3nf',
        'Normalization reduces unnecessary duplication. Third Normal Form requires that non-key attributes depend on the key, the whole key, and nothing but the key. Separate entities into related tables to improve consistency.',
        'Understand relational database normalization.',
        'published',
        'carol_db',
        'Database Systems'
    ),
    (
        'SQL JOIN Operations',
        'sql-join-operations',
        'INNER JOIN returns matching rows from related tables. LEFT JOIN preserves all rows from the left table. JOIN operations allow normalized relational data to be retrieved together.',
        'Combine related records using SQL JOINs.',
        'published',
        'carol_db',
        'Database Systems'
    ),
    (
        'Database Indexes and Performance',
        'database-indexes-performance',
        'Indexes help PostgreSQL locate rows efficiently without scanning an entire table. They can improve read performance but require storage and may increase the cost of inserts and updates.',
        'Understand how indexes affect database performance.',
        'published',
        'carol_db',
        'Database Systems'
    ),
    (
        'REST API Design Principles',
        'rest-api-design-principles',
        'REST APIs expose resources through HTTP endpoints. Common methods include GET, POST, PUT, PATCH, and DELETE. Resource-oriented URLs and consistent response structures improve usability.',
        'Learn practical REST API design principles.',
        'published',
        'david_api',
        'API Development'
    ),
    (
        'HTTP Status Codes',
        'http-status-codes',
        'HTTP status codes describe the result of a request. Common codes include 200 OK, 201 Created, 400 Bad Request, 401 Unauthorized, 403 Forbidden, 404 Not Found, and 500 Internal Server Error.',
        'Understand common HTTP response status codes.',
        'published',
        'david_api',
        'API Development'
    ),
    (
        'JWT Authentication',
        'jwt-authentication',
        'JSON Web Tokens can carry signed claims between a client and server. Applications should validate signatures, expiration, and relevant claims. Tokens must be stored and transmitted securely.',
        'Learn the basics of JWT-based authentication.',
        'published',
        'david_api',
        'API Development'
    ),
    (
        'API Authorization and Permissions',
        'api-authorization-permissions',
        'Authorization determines which resources and operations a user may access. APIs should enforce permissions on the server and check resource ownership to prevent unauthorized access.',
        'Control access to API resources securely.',
        'published',
        'david_api',
        'API Development'
    ),
    (
        'Password Security Best Practices',
        'password-security-best-practices',
        'Passwords should be hashed using dedicated password hashing algorithms such as Argon2id, bcrypt, or scrypt. Applications should avoid plaintext storage and use appropriate authentication protections.',
        'Protect accounts using secure password storage.',
        'published',
        'emma_admin',
        'Software Engineering'
    ),
    (
        'Unit Testing in Python',
        'unit-testing-python',
        'Unit tests verify individual functions and components. Python developers can use unittest or pytest. Small independent tests help detect defects and support safe refactoring.',
        'Introduction to unit testing in Python.',
        'published',
        'alice_dev',
        'Software Engineering'
    ),
    (
        'Git Branching and Collaboration',
        'git-branching-collaboration',
        'Git branches allow developers to work on features independently. Pull requests support code review and collaboration. Clear commit messages and small changes improve project maintainability.',
        'Collaborate effectively using Git and pull requests.',
        'published',
        'emma_admin',
        'Software Engineering'
    ),
    (
        'Secure Software Development',
        'secure-software-development',
        'Secure development includes input validation, access control, dependency management, secure error handling, and testing. Security should be considered throughout the software development lifecycle.',
        'Apply security practices throughout software development.',
        'published',
        'emma_admin',
        'Software Engineering'
    )
) AS v(title, slug, content, summary, status, username, category_name)
JOIN users u ON u.username = v.username
JOIN categories c ON c.name = v.category_name
ON CONFLICT (slug) DO NOTHING;

-- TABLE 5: DOCUMENT_TAGS
INSERT INTO document_tags (document_id, tag_id)
SELECT d.id, t.id
FROM (
    VALUES
    ('python-variables-data-types', 'Python'),
    ('python-variables-data-types', 'Beginner'),
    ('python-functions-parameters', 'Python'),
    ('python-functions-parameters', 'Best Practices'),
    ('python-exception-handling', 'Python'),
    ('python-exception-handling', 'Best Practices'),
    ('python-virtual-environments', 'Python'),
    ('python-virtual-environments', 'Beginner'),
    ('introduction-to-django', 'Django'),
    ('introduction-to-django', 'Python'),
    ('django-models-and-orm', 'Django'),
    ('django-models-and-orm', 'PostgreSQL'),
    ('django-url-routing', 'Django'),
    ('django-url-routing', 'Beginner'),
    ('postgresql-database-basics', 'PostgreSQL'),
    ('postgresql-database-basics', 'SQL'),
    ('sql-primary-foreign-keys', 'SQL'),
    ('sql-primary-foreign-keys', 'PostgreSQL'),
    ('database-normalization-3nf', 'SQL'),
    ('database-normalization-3nf', 'Best Practices'),
    ('sql-join-operations', 'SQL'),
    ('sql-join-operations', 'PostgreSQL'),
    ('database-indexes-performance', 'PostgreSQL'),
    ('database-indexes-performance', 'Best Practices'),
    ('rest-api-design-principles', 'REST API'),
    ('rest-api-design-principles', 'Best Practices'),
    ('http-status-codes', 'REST API'),
    ('http-status-codes', 'Beginner'),
    ('jwt-authentication', 'REST API'),
    ('jwt-authentication', 'Authentication'),
    ('api-authorization-permissions', 'REST API'),
    ('api-authorization-permissions', 'Security'),
    ('password-security-best-practices', 'Authentication'),
    ('password-security-best-practices', 'Security'),
    ('unit-testing-python', 'Python'),
    ('unit-testing-python', 'Testing'),
    ('git-branching-collaboration', 'Best Practices'),
    ('git-branching-collaboration', 'Beginner'),
    ('secure-software-development', 'Security'),
    ('secure-software-development', 'Best Practices')
) AS v(slug, tag_name)
JOIN documents d ON d.slug = v.slug
JOIN tags t ON t.name = v.tag_name
ON CONFLICT (document_id, tag_id) DO NOTHING;
