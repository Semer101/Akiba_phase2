
from documents.models import Document
from django.db import connection
from django.test.utils import CaptureQueriesContext


# Optimized query
with CaptureQueriesContext(connection) as queries:

    documents = (
        Document.objects
        .select_related("author", "category")
        .prefetch_related("tags")
    )

    for document in documents[:100]:
        print(
            document.title,
            document.author.username,
            document.category.name,
            list(document.tags.all())
        )

print("\nOptimized query count:", len(queries))
