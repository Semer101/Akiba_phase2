
import os
from pathlib import Path

import psycopg
from dotenv import load_dotenv


# Load the .env file from the project root.
PROJECT_ROOT = Path(__file__).resolve().parent.parent
load_dotenv(PROJECT_ROOT / ".env")


def connect_to_database():
    """Connect to PostgreSQL using environment configuration."""

    try:
        connection = psycopg.connect(
            host=os.getenv("DB_HOST"),
            port=os.getenv("DB_PORT"),
            dbname=os.getenv("DB_NAME"),
            user=os.getenv("DB_USER"),
            password=os.getenv("DB_PASSWORD"),
        )

        print("Successfully connected to PostgreSQL.")
        return connection

    except psycopg.Error as error:
        print(f"Database connection failed: {error}")
        return None


def execute_queries(connection):
    """Execute analytical SQL queries and display their results."""

    queries_file = PROJECT_ROOT / "database" / "queries.sql"

    with open(queries_file, "r", encoding="utf-8") as file:
        sql_content = file.read()

    # Each analytical query ends with a semicolon.
    queries = [
        query.strip()
        for query in sql_content.split(";")
        if query.strip()
    ]

    try:
        with connection.cursor() as cursor:

            for number, query in enumerate(queries, start=1):

                print(f"\n--- Analytical Query {number} ---")

                cursor.execute(query)

                column_names = [
                    description.name
                    for description in cursor.description
                ]

                print(" | ".join(column_names))

                rows = cursor.fetchall()

                for row in rows:
                    print(" | ".join(str(value) for value in row))

                print(f"Total rows returned: {len(rows)}")

    except psycopg.Error as error:
        print(f"Query execution failed: {error}")


def main():
    """Run the database connection and analytical queries."""

    connection = connect_to_database()

    if connection is None:
        return

    try:
        execute_queries(connection)

    finally:
        connection.close()
        print("\nDatabase connection closed.")


if __name__ == "__main__":
    main()
