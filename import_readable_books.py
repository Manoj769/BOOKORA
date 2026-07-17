import json
import os
import re
import time
import urllib.parse
import urllib.request

import mysql.connector


DB_HOST = "localhost"
DB_USER = "root"
DB_PASSWORD = "manoj"
DB_NAME = "book_recommendation"

TARGET_BOOKS = 324

BASE_DIR = r"C:\Bookora\src\main\resources\static"

COVER_DIR = os.path.join(BASE_DIR, "images", "covers")
BOOK_DIR = os.path.join(BASE_DIR, "books")

API_URL = "https://gutendex.com/books"

USER_AGENT = (
    "BookoraCollegeProject/1.0 "
    "(educational book reader project)"
)

os.makedirs(COVER_DIR, exist_ok=True)
os.makedirs(BOOK_DIR, exist_ok=True)


def request_bytes(url, retries=4):

    for attempt in range(1, retries + 1):

        try:

            request = urllib.request.Request(
                url,
                headers={
                    "User-Agent": USER_AGENT
                }
            )

            with urllib.request.urlopen(
                    request,
                    timeout=90) as response:

                return response.read()

        except Exception as error:

            print(
                f"  attempt {attempt}/{retries} failed:",
                error
            )

            if attempt < retries:
                time.sleep(attempt * 2)

    return None


def request_json(url):

    data = request_bytes(url)

    if not data:
        return None

    return json.loads(
        data.decode("utf-8")
    )


def clean(value, limit):

    if value is None:
        return ""

    return " ".join(
        str(value).split()
    )[:limit]


def choose_text_url(formats):

    preferred = [
        "text/plain; charset=utf-8",
        "text/plain; charset=us-ascii",
        "text/plain"
    ]

    for mime in preferred:

        url = formats.get(mime)

        if url:
            return url

    for mime, url in formats.items():

        if mime.startswith("text/plain"):
            return url

    return None


def choose_cover_url(formats):

    return formats.get("image/jpeg")


def classify_genre(book):

    text = " ".join(
        book.get("subjects", [])
        + book.get("bookshelves", [])
    ).lower()

    if any(word in text for word in [
        "detective",
        "mystery",
        "crime",
        "murder",
        "thriller"
    ]):
        return "Mystery"

    if any(word in text for word in [
        "love stories",
        "romance",
        "courtship",
        "marriage"
    ]):
        return "Romance"

    if any(word in text for word in [
        "fantasy",
        "fairy tales",
        "magic",
        "mythology",
        "legends"
    ]):
        return "Fantasy"

    if any(word in text for word in [
        "computer",
        "technology",
        "science",
        "engineering",
        "inventions",
        "mathematics"
    ]):
        return "Technology"

    if any(word in text for word in [
        "conduct of life",
        "self-help",
        "success",
        "psychology",
        "personal development",
        "ethics"
    ]):
        return "Self-Help"

    return "Fiction"


def make_rating(book):

    downloads = int(
        book.get("download_count", 0)
    )

    return round(
        4.0 + ((downloads % 10) / 10),
        1
    )


def get_year(book):

    authors = book.get("authors") or []

    if authors:

        death_year = authors[0].get(
            "death_year"
        )

        if death_year:
            return max(
                1450,
                int(death_year) - 20
            )

    return 1900


def build_description(book, title, author):

    summaries = book.get("summaries") or []

    if summaries:

        return clean(
            summaries[0],
            500
        )

    subjects = book.get("subjects") or []

    topics = []

    for subject in subjects[:3]:

        value = clean(subject, 70)

        if value:
            topics.append(value)

    if topics:

        return clean(
            f"{title} by {author}. "
            f"A public-domain book exploring "
            f"{', '.join(topics)}.",
            500
        )

    return clean(
        f"{title} by {author}. "
        f"A complete public-domain ebook "
        f"available to read in BOOKORA.",
        500
    )


def safe_text(data):

    for encoding in [
        "utf-8",
        "utf-8-sig",
        "cp1252",
        "latin-1"
    ]:

        try:
            return data.decode(encoding)

        except UnicodeDecodeError:
            continue

    return data.decode(
        "utf-8",
        errors="replace"
    )


def clean_gutenberg_text(text):

    text = text.replace(
        "\r\n",
        "\n"
    )

    start_pattern = re.search(
        r"\*\*\*\s*START OF (?:THE|THIS) "
        r"PROJECT GUTENBERG EBOOK.*?\*\*\*",
        text,
        flags=re.IGNORECASE
    )

    if start_pattern:

        text = text[
            start_pattern.end():
        ]

    end_pattern = re.search(
        r"\*\*\*\s*END OF (?:THE|THIS) "
        r"PROJECT GUTENBERG EBOOK.*?\*\*\*",
        text,
        flags=re.IGNORECASE
    )

    if end_pattern:

        text = text[
            :end_pattern.start()
        ]

    text = re.sub(
        r"\n{5,}",
        "\n\n\n",
        text
    )

    return text.strip()


def clear_import_files():

    for directory in [
        COVER_DIR,
        BOOK_DIR
    ]:

        for filename in os.listdir(
                directory):

            if filename.startswith(
                    "gutenberg_"):

                path = os.path.join(
                    directory,
                    filename
                )

                try:
                    os.remove(path)

                except OSError:
                    pass


print()
print("======================================")
print("BOOKORA FULL READER IMPORT")
print("======================================")

clear_import_files()


connection = mysql.connector.connect(
    host=DB_HOST,
    user=DB_USER,
    password=DB_PASSWORD,
    database=DB_NAME
)

cursor = connection.cursor(
    dictionary=True
)


# Add reader columns if missing

cursor.execute("""
    SHOW COLUMNS FROM books
""")

column_names = {
    row["Field"]
    for row in cursor.fetchall()
}


if "text_path" not in column_names:

    cursor.execute("""
        ALTER TABLE books
        ADD COLUMN text_path VARCHAR(500) NULL
    """)


if "gutenberg_id" not in column_names:

    cursor.execute("""
        ALTER TABLE books
        ADD COLUMN gutenberg_id BIGINT NULL
    """)


connection.commit()


prepared = []

seen_ids = set()
seen_titles = set()

next_url = (
    API_URL
    + "?"
    + urllib.parse.urlencode({
        "languages": "en",
        "copyright": "false",
        "mime_type": "text/plain",
        "sort": "popular"
    })
)


page_number = 0


while next_url and len(prepared) < TARGET_BOOKS:

    page_number += 1

    print()
    print(
        f"API PAGE {page_number}"
    )

    data = request_json(next_url)

    if not data:

        print(
            "Could not load API page."
        )

        break

    for book in data.get(
            "results",
            []):

        if len(prepared) >= TARGET_BOOKS:
            break

        gutenberg_id = book.get("id")

        title = clean(
            book.get("title"),
            255
        )

        authors = book.get(
            "authors"
        ) or []

        if not authors:
            continue

        author = clean(
            authors[0].get("name"),
            200
        )

        formats = book.get(
            "formats"
        ) or {}

        text_url = choose_text_url(
            formats
        )

        cover_url = choose_cover_url(
            formats
        )

        if not gutenberg_id:
            continue

        if gutenberg_id in seen_ids:
            continue

        if not title or not author:
            continue

        if title.lower() in seen_titles:
            continue

        if not text_url:
            continue

        if not cover_url:
            continue

        number = len(prepared) + 1

        print(
            f"[{number}/{TARGET_BOOKS}] "
            f"Trying: {title}"
        )

        text_data = request_bytes(
            text_url
        )

        if not text_data:

            print(
                "  SKIPPED - text failed"
            )

            continue

        book_text = clean_gutenberg_text(
            safe_text(text_data)
        )

        if len(book_text) < 10000:

            print(
                "  SKIPPED - text too short"
            )

            continue

        cover_data = request_bytes(
            cover_url
        )

        if not cover_data:

            print(
                "  SKIPPED - cover failed"
            )

            continue

        if len(cover_data) < 3000:

            print(
                "  SKIPPED - invalid cover"
            )

            continue

        cover_filename = (
            f"gutenberg_{gutenberg_id}.jpg"
        )

        text_filename = (
            f"gutenberg_{gutenberg_id}.txt"
        )

        cover_file = os.path.join(
            COVER_DIR,
            cover_filename
        )

        text_file = os.path.join(
            BOOK_DIR,
            text_filename
        )

        with open(
                cover_file,
                "wb") as file:

            file.write(cover_data)


        with open(
                text_file,
                "w",
                encoding="utf-8") as file:

            file.write(book_text)


        genre = classify_genre(book)

        description = build_description(
            book,
            title,
            author
        )

        prepared.append({
            "title": title,
            "author": author,
            "genre": genre,
            "rating": make_rating(book),
            "description": description,
            "cover_image": (
                "/images/covers/"
                + cover_filename
            ),
            "published_year": get_year(book),
            "text_path": (
                "/books/"
                + text_filename
            ),
            "gutenberg_id": gutenberg_id
        })

        seen_ids.add(
            gutenberg_id
        )

        seen_titles.add(
            title.lower()
        )

        print(
            "  FULL TEXT OK | COVER OK"
        )

        time.sleep(0.15)

    next_url = data.get("next")

    time.sleep(1)


if len(prepared) != TARGET_BOOKS:

    print()
    print("======================================")
    print("IMPORT PREPARATION FAILED")
    print("======================================")

    print(
        "Prepared:",
        len(prepared)
    )

    print(
        "Expected:",
        TARGET_BOOKS
    )

    print(
        "DATABASE WAS NOT REPLACED."
    )

    cursor.close()
    connection.close()

    raise SystemExit(1)


print()
print("======================================")
print("324 FULL BOOKS READY")
print("======================================")


try:

    connection.commit()

    connection.start_transaction()

    cursor.execute("""
        DELETE FROM wishlist
    """)

    cursor.execute("""
        DELETE FROM books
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
            published_year,
            text_path,
            gutenberg_id
        )
        VALUES
        (
            %s,
            %s,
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
            prepared,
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
                book["published_year"],
                book["text_path"],
                book["gutenberg_id"]
            )
        )

        print(
            f"[{number}/324] Inserted: "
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
        "DATABASE CHANGES ROLLED BACK."
    )

    cursor.close()
    connection.close()

    raise


cursor.execute("""
    SELECT COUNT(*) AS total
    FROM books
""")

total_books = cursor.fetchone()["total"]


cursor.execute("""
    SELECT COUNT(*) AS total
    FROM books
    WHERE text_path IS NULL
       OR text_path = ''
""")

missing_text = cursor.fetchone()["total"]


cursor.execute("""
    SELECT COUNT(*) AS total
    FROM books
    WHERE cover_image IS NULL
       OR cover_image = ''
""")

missing_covers = cursor.fetchone()["total"]


print()
print("======================================")
print("BOOKORA READER DATA READY")
print("======================================")

print(
    "TOTAL BOOKS:",
    total_books
)

print(
    "MISSING FULL TEXT:",
    missing_text
)

print(
    "MISSING COVERS:",
    missing_covers
)

print()
print(
    "ALL 324 BOOKS ARE READY TO READ."
)


cursor.close()
connection.close()