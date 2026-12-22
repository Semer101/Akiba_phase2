
erDiagram
    USERS ||--o{ DOCUMENTS : creates
    CATEGORIES ||--o{ DOCUMENTS : contains
    DOCUMENTS ||--o{ DOCUMENT_TAGS : has
    TAGS ||--o{ DOCUMENT_TAGS : assigned_to

    USERS {
        int id PK
        varchar username UK
        varchar email UK
        varchar full_name
        text password_hash
        boolean is_active
        timestamp created_at
    }

    CATEGORIES {
        int id PK
        varchar name UK
        text description
        timestamp created_at
    }

    DOCUMENTS {
        int id PK
        varchar title
        varchar slug UK
        text content
        varchar summary
        varchar status
        int user_id FK
        int category_id FK
        timestamp created_at
        timestamp updated_at
        timestamp deleted_at
    }

    TAGS {
        int id PK
        varchar name UK
        timestamp created_at
    }

    DOCUMENT_TAGS {
        int document_id PK, FK
        int tag_id PK, FK
    }

