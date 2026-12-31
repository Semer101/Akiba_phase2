
from django.core.management.base import BaseCommand
from django.contrib.auth import get_user_model

from documents.models import Category, Tag, Document


class Command(BaseCommand):
    help = "Seed the database with sample knowledge base data"

    def handle(self, *args, **options):

        User = get_user_model()

        # --------------------------------
        # 1. CREATE CATEGORIES
        # --------------------------------

        categories = [
            "Cybersecurity",
            "Programming",
            "Networking",
            "Database Management",
            "Web Development",
        ]

        for category_name in categories:
            Category.objects.get_or_create(name=category_name)

        self.stdout.write(
            self.style.SUCCESS("Categories created successfully!")
        )

        # --------------------------------
        # 2. CREATE TAGS
        # --------------------------------

        tags = [
            "Django",
            "Python",
            "PostgreSQL",
            "JavaScript",
            "Cybersecurity",
            "Networking",
            "API",
            "Backend",
            "Authentication",
            "Database",
        ]

        for tag_name in tags:
            Tag.objects.get_or_create(name=tag_name)

        self.stdout.write(
            self.style.SUCCESS("Tags created successfully!")
        )

        # --------------------------------
        # 3. CREATE AUTHORS
        # --------------------------------

        for i in range(1, 5):
            username = f"kb_author_{i}"

            User.objects.get_or_create(
                username=username,
                defaults={
                    "email": f"author{i}@example.com",
                    "is_staff": False,
                    "is_superuser": False,
                },
            )

        # Include the superuser as an author.
        authors = list(
            User.objects.filter(username__startswith="kb_author_")
        )

        superuser = User.objects.filter(is_superuser=True).first()

        if superuser:
            authors.append(superuser)

        if not authors:
            raise ValueError(
                "No authors found. Create a superuser first."
            )

        self.stdout.write(
            self.style.SUCCESS(f"{len(authors)} authors available!")
        )

        # --------------------------------
        # 4. GET CATEGORIES AND TAGS
        # --------------------------------

        categories_list = list(Category.objects.all())
        tags_list = list(Tag.objects.all())

        if not categories_list:
            raise ValueError("No categories found.")

        if not tags_list:
            raise ValueError("No tags found.")

        # --------------------------------
        # 5. CREATE 1,000 DOCUMENTS
        # --------------------------------

        created_count = 0

        for i in range(1, 1001):

            document, created = Document.objects.get_or_create(
                slug=f"sample-document-{i}",
                defaults={
                    "title": f"Knowledge Base Document {i}",
                    "body": (
                        f"This is sample technical documentation number {i}. "
                        "It contains information about Django, Python, "
                        "backend development, databases, and cybersecurity."
                    ),
                    "author": authors[(i - 1) % len(authors)],
                    "category": categories_list[
                        (i - 1) % len(categories_list)
                    ],
                    "is_published": i % 2 == 0,
                    "views": i * 3,
                },
            )

            # --------------------------------
            # 6. ASSIGN TAGS TO DOCUMENTS
            # --------------------------------

            if created:
                selected_tags = [
                    tags_list[(i - 1) % len(tags_list)],
                    tags_list[i % len(tags_list)],
                ]

                document.tags.set(selected_tags)
                created_count += 1

        # --------------------------------
        # 7. DISPLAY RESULTS
        # --------------------------------

        self.stdout.write(
            self.style.SUCCESS(
                f"Seeding completed! {created_count} new documents created."
            )
        )

        self.stdout.write(
            self.style.SUCCESS(
                f"Total documents in database: {Document.objects.count()}"
            )
        )
