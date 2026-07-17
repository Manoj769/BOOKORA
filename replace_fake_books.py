import json
import os
import time
import urllib.parse
import urllib.request
import urllib.error

import mysql.connector


DB_HOST = "localhost"
DB_USER = "root"
DB_PASSWORD = "manoj"
DB_NAME = "book_recommendation"

TARGET_NEW_BOOKS = 300
TARGET_PER_GENRE = 50

COVER_DIR = (
    r"C:\Bookora\src\main\resources"
    r"\static\images\covers"
)

SEARCH_URL = "https://openlibrary.org/search.json"

USER_AGENT = (
    "BookoraCollegeProject/1.0 "
    "(educational student project)"
)


GENRE_QUERIES = {
    "Fantasy": [
        "subject:fantasy",
        "subject:magic",
        "subject:dragons",
        "subject:fantasy fiction",
        "subject:epic fantasy",
        "subject:fairy tales"
    ],

    "Fiction": [
        "subject:fiction",
        "subject:novels",
        "subject:literary fiction",
        "subject:classic literature",
        "subject:historical fiction",
        "subject:contemporary fiction"
    ],

    "Technology": [
        "subject:computers",
        "subject:computer science",
        "subject:programming",
        "subject:artificial intelligence",
        "subject:machine learning",
        "subject:software engineering",
        "subject:data science"
    ],

    "Mystery": [
        "subject:mystery",
        "subject:detective fiction",
        "subject:crime fiction",
        "subject:thrillers",
        "subject:murder",
        "subject:suspense fiction"
    ],

    "Romance": [
        "subject:romance",
        "subject:love stories",
        "subject:romantic fiction",
        "subject:contemporary romance",
        "subject:historical romance",
        "subject:romance fiction"
    ],

    "Self-Help": [
        "subject:self-help",
        "subject:personal development",
        "subject:success",
        "subject:motivation",
        "subject:habits",
        "subject:leadership",
        "subject:psychology"
    ]
}


def api_get(url, retries=4):

    for attempt in range(1, retries + 1):

        request = urllib.request.Request(
            url,
            headers={
                "User-Agent": USER_AGENT,
                "Accept": "application/json"
            }
        )

        try:

            with urllib.request.urlopen(
                    request,
                    timeout=60) as response:

                return json.loads(
                    response.read().decode("utf-8")
                )

        except Exception as error:

            print(
                f"API attempt {attempt}/{retries} failed:",
                error
            )

            if attempt < retries:
                time.sleep(attempt * 2)

    return None


def search_books(query, page=1, limit=100):

    params = urllib.parse.urlencode({
        "q": query,
        "fields": (
            "key,title,author_name,"
            "first_publish_year,cover_i,"
            "edition_count,subject"
        ),
        "page": page,
        "limit": limit
    })

    url = SEARCH_URL + "?" + params

    print(
        f"Searching: {query} | page {page}"
    )

    data = api_get(url)

    if not data:
        return []

    return data.get("docs", [])


def clean_text(value, max_length):

    if value is None:
        return ""

    value = " ".join(
        str(value).split()
    )

    return value[:max_length]


def build_description(
        title,
        author,
        genre,
        subjects):

    useful_subjects = []

    for subject in subjects or []:

        subject = clean_text(
            subject,
            60
        )

        if subject:
            useful_subjects.append(subject)

        if len(useful_subjects) == 3:
            break

    if useful_subjects:

        topic_text = ", ".join(
            useful_subjects
        )

        description = (
            f"{title} by {author} is a "
            f"{genre.lower()} book associated "
            f"with {topic_text}. Discover this "
            f"title through the BOOKORA "
            f"recommendation library."
        )

    else:

        description = (
            f"{title} by {author} is a published "
            f"{genre.lower()} title selected for "
            f"the BOOKORA recommendation library."
        )

    return description[:500]


def make_rating(
        edition_count,
        cover_id):

    score = (
        int(edition_count or 0)
        + int(cover_id or 0)
    )

    return round(
        4.0 + ((score % 10) / 10),
        1
    )


def is_jpeg(image_data):

    if not image_data:
        return False

    return image_data.startswith(
        b"\xff\xd8\xff"
    )


def download_cover(
        cover_id,
        filename,
        retries=3):

    url = (
        "https://covers.openlibrary.org"
        f"/b/id/{cover_id}-L.jpg"
        "?default=false"
    )

    path = os.path.join(
        COVER_DIR,
        filename
    )

    for attempt in range(
            1,
            retries + 1):

        request = urllib.request.Request(
            url,
            headers={
                "User-Agent": USER_AGENT,
                "Accept": "image/jpeg,image/*"
            }
        )

        try:

            with urllib.request.urlopen(
                    request,
                    timeout=60) as response:

                image_data = response.read()

            if len(image_data) < 5000:

                print(
                    "  Cover too small:",
                    len(image_data),
                    "bytes"
                )

                return False

            if not is_jpeg(image_data):

                print(
                    "  Invalid JPEG response"
                )

                return False

            with open(path, "wb") as file:
                file.write(image_data)

            return True

        except urllib.error.HTTPError as error:

            print(
                f"  HTTP {error.code} "
                f"attempt {attempt}/{retries}"
            )

            if error.code in (404, 403):
                return False

        except Exception as error:

            print(
                f"  Cover attempt "
                f"{attempt}/{retries} failed:",
                error
            )

        if attempt < retries:
            time.sleep(attempt * 2)

    return False


def clear_old_downloads():

    os.makedirs(
        COVER_DIR,
        exist_ok=True
    )

    removed = 0

    for filename in os.listdir(
            COVER_DIR):

        if filename.startswith(
                "real_book_"):

            filepath = os.path.join(
                COVER_DIR,
                filename
            )

            try:
                os.remove(filepath)
                removed += 1

            except OSError:
                pass

    print(
        "Old partial covers removed:",
        removed
    )


connection = mysql.connector.connect(
    host=DB_HOST,
    user=DB_USER,
    password=DB_PASSWORD,
    database=DB_NAME
)

cursor = connection.cursor(
    dictionary=True
)


print()
print("======================================")
print("BOOKORA REAL BOOK IMPORTER")
print("======================================")


# --------------------------------------
# VERIFY ORIGINAL 24
# --------------------------------------

cursor.execute("""
    SELECT id, title, author
    FROM books
    WHERE id <= 24
    ORDER BY id
""")

original_books = cursor.fetchall()

print(
    "Original books preserved:",
    len(original_books)
)

if len(original_books) != 24:

    print()
    print(
        "ERROR: Expected 24 original books."
    )

    print(
        "Database has NOT been modified."
    )

    cursor.close()
    connection.close()

    raise SystemExit(1)


existing_keys = set()

for book in original_books:

    existing_keys.add(
        (
            book["title"]
            .strip()
            .lower(),

            book["author"]
            .strip()
            .lower()
        )
    )


# --------------------------------------
# CLEAR PREVIOUS PARTIAL DOWNLOAD
# --------------------------------------

clear_old_downloads()


# --------------------------------------
# COLLECT AND DOWNLOAD
# --------------------------------------

prepared_books = []

used_cover_ids = set()


for genre, queries in GENRE_QUERIES.items():

    print()
    print("======================================")
    print("GENRE:", genre)
    print("TARGET:", TARGET_PER_GENRE)
    print("======================================")

    genre_books = []

    candidate_number = 0

    for query in queries:

        if len(genre_books) >= TARGET_PER_GENRE:
            break

        for page in range(1, 4):

            if len(genre_books) >= TARGET_PER_GENRE:
                break

            docs = search_books(
                query,
                page,
                100
            )

            if not docs:
                continue

            for doc in docs:

                if (
                    len(genre_books)
                    >= TARGET_PER_GENRE
                ):
                    break

                title = clean_text(
                    doc.get("title"),
                    255
                )

                authors = (
                    doc.get("author_name")
                    or []
                )

                author = clean_text(
                    authors[0]
                    if authors
                    else "",
                    200
                )

                cover_id = doc.get(
                    "cover_i"
                )

                published_year = doc.get(
                    "first_publish_year"
                )

                edition_count = doc.get(
                    "edition_count",
                    0
                )

                if not title:
                    continue

                if not author:
                    continue

                if not cover_id:
                    continue

                if not published_year:
                    continue

                try:

                    cover_id = int(
                        cover_id
                    )

                    published_year = int(
                        published_year
                    )

                except (
                    TypeError,
                    ValueError
                ):
                    continue

                if cover_id in used_cover_ids:
                    continue

                if published_year < 1450:
                    continue

                if published_year > 2026:
                    continue

                key = (
                    title.lower(),
                    author.lower()
                )

                if key in existing_keys:
                    continue

                candidate_number += 1

                filename = (
                    f"real_book_"
                    f"{len(prepared_books) + 1:03d}_"
                    f"{cover_id}.jpg"
                )

                print(
                    f"[{genre} "
                    f"{len(genre_books) + 1}/"
                    f"{TARGET_PER_GENRE}] "
                    f"Trying: {title}"
                )

                success = download_cover(
                    cover_id,
                    filename
                )

                if not success:

                    print(
                        "  SKIPPED - cover unavailable"
                    )

                    continue

                description = (
                    build_description(
                        title,
                        author,
                        genre,
                        doc.get(
                            "subject",
                            []
                        )
                    )
                )

                book = {
                    "title": title,
                    "author": author,
                    "genre": genre,
                    "rating": make_rating(
                        edition_count,
                        cover_id
                    ),
                    "description": description,
                    "cover_image": (
                        "/images/covers/"
                        + filename
                    ),
                    "published_year": (
                        published_year
                    )
                }

                genre_books.append(book)

                prepared_books.append(book)

                existing_keys.add(key)

                used_cover_ids.add(
                    cover_id
                )

                print(
                    "  COVER OK"
                )

                time.sleep(0.15)

            time.sleep(0.7)

    print()
    print(
        genre,
        "successful books:",
        len(genre_books)
    )

    if (
        len(genre_books)
        < TARGET_PER_GENRE
    ):

        print()
        print(
            "ERROR: Could not collect "
            f"50 valid {genre} books."
        )

        print(
            "Database has NOT been modified."
        )

        cursor.close()
        connection.close()

        raise SystemExit(1)


# --------------------------------------
# FINAL SAFETY CHECK
# --------------------------------------

if len(prepared_books) != 300:

    print()
    print(
        "ERROR: Expected 300 books."
    )

    print(
        "Successfully prepared:",
        len(prepared_books)
    )

    print(
        "Database has NOT been modified."
    )

    cursor.close()
    connection.close()

    raise SystemExit(1)


print()
print("======================================")
print("300 BOOKS + 300 COVERS READY")
print("======================================")


# --------------------------------------
# REPLACE FAKE BOOKS
# --------------------------------------

try:

    connection.commit()

    connection.start_transaction()

    cursor.execute("""
        DELETE FROM wishlist
        WHERE book_id > 24
    """)

    cursor.execute("""
        DELETE FROM books
        WHERE id > 24
    """)

    insert_sql = """
        INSERT INTO books
        (
            title,
            author,
            genre,
            rating,
            description,
            cover_image,
            published_year
        )
        VALUES
        (
            %s,
            %s,
            %s,
            %s,
            %s,
            %s,
            %s
        )
    """

    for number, book in enumerate(
            prepared_books,
            start=1):

        cursor.execute(
            insert_sql,
            (
                book["title"],
                book["author"],
                book["genre"],
                book["rating"],
                book["description"],
                book["cover_image"],
                book["published_year"]
            )
        )

        print(
            f"[{number}/300] Inserted: "
            f"{book['title']}"
        )

    connection.commit()

except Exception as error:

    connection.rollback()

    print()
    print(
        "DATABASE ERROR:",
        error
    )

    print(
        "Changes rolled back."
    )

    cursor.close()
    connection.close()

    raise


# --------------------------------------
# VERIFY DATABASE
# --------------------------------------

cursor.execute("""
    SELECT COUNT(*) AS total
    FROM books
""")

total_books = (
    cursor.fetchone()["total"]
)


cursor.execute("""
    SELECT genre, COUNT(*) AS total
    FROM books
    GROUP BY genre
    ORDER BY genre
""")

genre_counts = cursor.fetchall()


cursor.execute("""
    SELECT COUNT(*) AS total
    FROM books
    WHERE cover_image IS NULL
       OR cover_image = ''
""")

missing_covers = (
    cursor.fetchone()["total"]
)


print()
print("======================================")
print("BOOKORA IMPORT COMPLETE")
print("======================================")

print(
    "TOTAL BOOKS:",
    total_books
)

print(
    "MISSING COVERS:",
    missing_covers
)

print()

for row in genre_counts:

    print(
        row["genre"],
        "=",
        row["total"]
    )


cursor.close()
connection.close()