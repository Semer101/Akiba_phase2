from documents.models import Document
from documents.models import Category
from django.db.models import Q
from django.db.models import F, Avg, Sum, Count

# 1. Retrieve all documents
all_documents = Document.objects.all()

print("All documents:", all_documents.count())

# 2. Retrieve published documents
published_documents = Document.objects.filter(is_published=True)

print("Published documents:", published_documents.count())


# 3. Retrieve unpublished documents
unpublished_documents = Document.objects.filter(is_published=False)

print("Unpublished documents:", unpublished_documents.count())

# 4. Find documents with "Django" in their title
django_documents = Document.objects.filter(
    title__icontains="Django"
)

print("Documents containing Django:", django_documents.count())


# 5. Find documents with more than 100 views
popular_documents = Document.objects.filter(
    views__gt=100
)

print("Documents with more than 100 views:", popular_documents.count())


# 6. Retrieve the latest 10 documents
latest_documents = Document.objects.order_by(
    "-created_at"
)[:10]

print("Latest 10 documents:")

for document in latest_documents:
    print(document.title, document.created_at)


# 7. Retrieve documents with zero views
zero_view_documents = Document.objects.filter(views=0)

print("Documents with zero views:", zero_view_documents.count())

# 8. Retrieve documents belonging to Cybersecurity
cybersecurity_documents = Document.objects.filter(
    category__name="Cybersecurity"
)

print(
    "Cybersecurity documents:",
    cybersecurity_documents.count()
)


# 9. Retrieve documents with either Django in the title OR Python in the body
search_results = Document.objects.filter(
    Q(title__icontains="Django") |
    Q(body__icontains="Python")
)

print("Django OR Python documents:", search_results.count())

# 10. Safely increment document views

Document.objects.filter(id=1).update(
    views=F("views") + 1
)

print("Document 1 views:", Document.objects.get(id=1).views)

# 11. Count all documents
total_documents = Document.objects.count()

print("Total documents:", total_documents)


# 12. Calculate average document views
average_views = Document.objects.aggregate(
    Avg("views")
)

print("Average views:", average_views)


# 13. Calculate total document views
total_views = Document.objects.aggregate(
    Sum("views")
)

print("Total views:", total_views)

# 14. Count documents belonging to each category

category_statistics = Category.objects.annotate(
    document_count=Count("documents")
)

print("\nDocuments per category:")

for category in category_statistics:
    print(category.name, ":", category.document_count)


# 15. Categories containing more than 5 documents

popular_categories = Category.objects.annotate(
    document_count=Count("documents")
).filter(
    document_count__gt=5
)

print("\nCategories with more than 5 documents:")

for category in popular_categories:
    print(category.name, category.document_count)



