import os
import re
import textwrap
import mysql.connector

from PIL import Image, ImageDraw, ImageFont

DB_HOST = "localhost"
DB_USER = "root"
DB_PASSWORD = "manoj"
DB_NAME = "book_recommendation"

OUTPUT_DIR = r"C:\Bookora\src\main\resources\static\images\covers"

WIDTH = 600
HEIGHT = 900

os.makedirs(OUTPUT_DIR, exist_ok=True)


def safe_filename(book_id):
    return f"book_{book_id}.jpg"


def get_font(size, bold=False):
    fonts = []

    if bold:
        fonts.extend([
            r"C:\Windows\Fonts\arialbd.ttf",
            r"C:\Windows\Fonts\calibrib.ttf",
            r"C:\Windows\Fonts\segoeuib.ttf"
        ])
    else:
        fonts.extend([
            r"C:\Windows\Fonts\arial.ttf",
            r"C:\Windows\Fonts\calibri.ttf",
            r"C:\Windows\Fonts\segoeui.ttf"
        ])

    for font_path in fonts:
        if os.path.exists(font_path):
            return ImageFont.truetype(font_path, size)

    return ImageFont.load_default()


TITLE_FONT = get_font(48, True)
AUTHOR_FONT = get_font(27, False)
GENRE_FONT = get_font(23, True)
BOOKORA_FONT = get_font(20, True)
YEAR_FONT = get_font(22, False)


GENRE_THEMES = {
    "Fantasy": {
        "top": (22, 18, 60),
        "bottom": (95, 45, 125),
        "accent": (224, 190, 105),
        "symbol": "✦"
    },

    "Fiction": {
        "top": (23, 47, 66),
        "bottom": (72, 91, 108),
        "accent": (223, 194, 135),
        "symbol": "◈"
    },

    "Technology": {
        "top": (4, 28, 45),
        "bottom": (8, 99, 112),
        "accent": (84, 231, 214),
        "symbol": "⌘"
    },

    "Mystery": {
        "top": (12, 14, 22),
        "bottom": (65, 30, 42),
        "accent": (205, 164, 92),
        "symbol": "?"
    },

    "Romance": {
        "top": (65, 25, 50),
        "bottom": (145, 65, 90),
        "accent": (245, 190, 190),
        "symbol": "♡"
    },

    "Self-Help": {
        "top": (25, 50, 45),
        "bottom": (65, 115, 85),
        "accent": (226, 196, 110),
        "symbol": "↑"
    }
}


def interpolate_color(start, end, factor):
    return tuple(
        int(start[i] + (end[i] - start[i]) * factor)
        for i in range(3)
    )


def draw_gradient(image, top_color, bottom_color):
    draw = ImageDraw.Draw(image)

    for y in range(HEIGHT):
        factor = y / HEIGHT

        color = interpolate_color(
            top_color,
            bottom_color,
            factor
        )

        draw.line(
            [(0, y), (WIDTH, y)],
            fill=color
        )


def wrap_title(title):
    return textwrap.wrap(
        title,
        width=18
    )[:5]


def create_cover(book):
    book_id = book["id"]
    title = book["title"]
    author = book["author"]
    genre = book["genre"]
    year = book["published_year"]

    theme = GENRE_THEMES.get(
        genre,
        GENRE_THEMES["Fiction"]
    )

    image = Image.new(
        "RGB",
        (WIDTH, HEIGHT)
    )

    draw_gradient(
        image,
        theme["top"],
        theme["bottom"]
    )

    draw = ImageDraw.Draw(image)

    accent = theme["accent"]

    # Outer border
    draw.rounded_rectangle(
        (28, 28, WIDTH - 28, HEIGHT - 28),
        radius=22,
        outline=accent,
        width=3
    )

    # Inner glass border
    draw.rounded_rectangle(
        (45, 45, WIDTH - 45, HEIGHT - 45),
        radius=18,
        outline=(255, 255, 255),
        width=1
    )

    # Decorative circles
    for radius in [190, 150, 110]:

        draw.ellipse(
            (
                WIDTH // 2 - radius,
                160 - radius,
                WIDTH // 2 + radius,
                160 + radius
            ),
            outline=accent,
            width=2
        )

    # BOOKORA text
    draw.text(
        (60, 70),
        "BOOKORA ORIGINAL",
        font=BOOKORA_FONT,
        fill=accent
    )

    # Genre
    genre_bbox = draw.textbbox(
        (0, 0),
        genre.upper(),
        font=GENRE_FONT
    )

    genre_width = (
        genre_bbox[2] - genre_bbox[0]
    )

    draw.text(
        (
            WIDTH - genre_width - 60,
            70
        ),
        genre.upper(),
        font=GENRE_FONT,
        fill=(240, 240, 240)
    )

    # Center symbol
    symbol = theme["symbol"]

    symbol_font = get_font(125, True)

    symbol_bbox = draw.textbbox(
        (0, 0),
        symbol,
        font=symbol_font
    )

    symbol_width = (
        symbol_bbox[2] - symbol_bbox[0]
    )

    draw.text(
        (
            (WIDTH - symbol_width) / 2,
            120
        ),
        symbol,
        font=symbol_font,
        fill=accent
    )

    # Decorative divider
    draw.line(
        (90, 340, WIDTH - 90, 340),
        fill=accent,
        width=3
    )

    # Title
    title_lines = wrap_title(title)

    current_y = 390

    for line in title_lines:

        bbox = draw.textbbox(
            (0, 0),
            line,
            font=TITLE_FONT
        )

        text_width = bbox[2] - bbox[0]

        draw.text(
            (
                (WIDTH - text_width) / 2,
                current_y
            ),
            line,
            font=TITLE_FONT,
            fill=(250, 247, 235)
        )

        current_y += 62

    # Author
    author_text = f"BY {author.upper()}"

    author_bbox = draw.textbbox(
        (0, 0),
        author_text,
        font=AUTHOR_FONT
    )

    author_width = (
        author_bbox[2] - author_bbox[0]
    )

    draw.text(
        (
            (WIDTH - author_width) / 2,
            730
        ),
        author_text,
        font=AUTHOR_FONT,
        fill=accent
    )

    # Bottom divider
    draw.line(
        (110, 795, WIDTH - 110, 795),
        fill=accent,
        width=2
    )

    year_text = str(year)

    year_bbox = draw.textbbox(
        (0, 0),
        year_text,
        font=YEAR_FONT
    )

    year_width = year_bbox[2] - year_bbox[0]

    draw.text(
        (
            (WIDTH - year_width) / 2,
            820
        ),
        year_text,
        font=YEAR_FONT,
        fill=(225, 225, 225)
    )

    filename = safe_filename(book_id)

    filepath = os.path.join(
        OUTPUT_DIR,
        filename
    )

    image.save(
        filepath,
        "JPEG",
        quality=92
    )

    return f"/images/covers/{filename}"


connection = mysql.connector.connect(
    host=DB_HOST,
    user=DB_USER,
    password=DB_PASSWORD,
    database=DB_NAME
)

cursor = connection.cursor(
    dictionary=True
)

cursor.execute("""
    SELECT
        id,
        title,
        author,
        genre,
        published_year
    FROM books
    ORDER BY id
""")

books = cursor.fetchall()

print(
    f"Found {len(books)} books."
)

updated = 0

for book in books:

    cover_path = create_cover(book)

    cursor.execute(
        """
        UPDATE books
        SET cover_image = %s
        WHERE id = %s
        """,
        (
            cover_path,
            book["id"]
        )
    )

    updated += 1

    print(
        f"[{updated}/{len(books)}] "
        f"Created cover for: "
        f"{book['title']}"
    )

connection.commit()

cursor.close()
connection.close()

print()
print("--------------------------------")
print("BOOKORA COVER GENERATION COMPLETE")
print("--------------------------------")
print(
    f"Total covers created: {updated}"
)
print(
    f"Cover directory: {OUTPUT_DIR}"
)