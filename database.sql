CREATE DATABASE IF NOT EXISTS book_recommendation
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE book_recommendation;

CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS books (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(200) NOT NULL,
    genre VARCHAR(100) NOT NULL,
    rating DECIMAL(2,1) NOT NULL,
    description TEXT NOT NULL,
    cover_image VARCHAR(500) NOT NULL,
    published_year INT NOT NULL
);

CREATE TABLE IF NOT EXISTS wishlist (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    book_id BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_wishlist_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_wishlist_book
        FOREIGN KEY (book_id)
        REFERENCES books(id)
        ON DELETE CASCADE,

    CONSTRAINT unique_user_book
        UNIQUE (user_id, book_id)
);

INSERT INTO books
(title, author, genre, rating, description, cover_image, published_year)
VALUES

(
'The Hobbit',
'J.R.R. Tolkien',
'Fantasy',
4.9,
'Bilbo Baggins joins a company of dwarves on an extraordinary journey to reclaim their mountain home and treasure from the dragon Smaug.',
'https://covers.openlibrary.org/b/isbn/9780547928227-L.jpg',
1937
),

(
'Harry Potter and the Philosopher''s Stone',
'J.K. Rowling',
'Fantasy',
4.8,
'A young boy discovers that he is a wizard and begins an unforgettable magical journey at Hogwarts School of Witchcraft and Wizardry.',
'https://covers.openlibrary.org/b/isbn/9780747532699-L.jpg',
1997
),

(
'The Fellowship of the Ring',
'J.R.R. Tolkien',
'Fantasy',
4.8,
'Frodo Baggins begins a dangerous journey across Middle-earth to destroy the powerful One Ring.',
'https://covers.openlibrary.org/b/isbn/9780547928210-L.jpg',
1954
),

(
'A Game of Thrones',
'George R.R. Martin',
'Fantasy',
4.7,
'Noble families struggle for power and survival in a vast kingdom filled with political intrigue and ancient dangers.',
'https://covers.openlibrary.org/b/isbn/9780553593716-L.jpg',
1996
),

(
'The Alchemist',
'Paulo Coelho',
'Fiction',
4.7,
'A young shepherd follows his dream across the desert in search of treasure and discovers the importance of following his personal legend.',
'https://covers.openlibrary.org/b/isbn/9780061122415-L.jpg',
1988
),

(
'To Kill a Mockingbird',
'Harper Lee',
'Fiction',
4.8,
'A powerful story of justice, compassion and childhood told through the eyes of Scout Finch in the American South.',
'https://covers.openlibrary.org/b/isbn/9780061120084-L.jpg',
1960
),

(
'1984',
'George Orwell',
'Fiction',
4.7,
'A chilling dystopian novel about surveillance, totalitarianism and one man''s struggle against an oppressive government.',
'https://covers.openlibrary.org/b/isbn/9780451524935-L.jpg',
1949
),

(
'The Great Gatsby',
'F. Scott Fitzgerald',
'Fiction',
4.5,
'A portrait of ambition, wealth and lost love during the glamorous Jazz Age in America.',
'https://covers.openlibrary.org/b/isbn/9780743273565-L.jpg',
1925
),

(
'Clean Code',
'Robert C. Martin',
'Technology',
4.7,
'A practical guide to writing readable, maintainable and professional software through proven clean coding principles.',
'https://covers.openlibrary.org/b/isbn/9780132350884-L.jpg',
2008
),

(
'Introduction to Algorithms',
'Cormen, Leiserson, Rivest and Stein',
'Technology',
4.6,
'A comprehensive guide to modern algorithms covering design techniques, data structures and algorithm analysis.',
'https://covers.openlibrary.org/b/isbn/9780262046305-L.jpg',
2022
),

(
'The Pragmatic Programmer',
'Andrew Hunt and David Thomas',
'Technology',
4.8,
'A classic software development book offering practical techniques for becoming a more effective and thoughtful programmer.',
'https://covers.openlibrary.org/b/isbn/9780135957059-L.jpg',
1999
),

(
'Code Complete',
'Steve McConnell',
'Technology',
4.7,
'A detailed guide to software construction techniques and professional programming practices.',
'https://covers.openlibrary.org/b/isbn/9780735619678-L.jpg',
2004
),

(
'The Silent Patient',
'Alex Michaelides',
'Mystery',
4.5,
'A psychotherapist becomes obsessed with discovering why a famous painter suddenly stopped speaking after a shocking crime.',
'https://covers.openlibrary.org/b/isbn/9781250301697-L.jpg',
2019
),

(
'The Da Vinci Code',
'Dan Brown',
'Mystery',
4.4,
'A symbologist follows mysterious clues hidden in famous works of art while uncovering an ancient secret.',
'https://covers.openlibrary.org/b/isbn/9780307474278-L.jpg',
2003
),

(
'Gone Girl',
'Gillian Flynn',
'Mystery',
4.6,
'A psychological mystery exploring a troubled marriage after a woman mysteriously disappears.',
'https://covers.openlibrary.org/b/isbn/9780307588371-L.jpg',
2012
),

(
'Murder on the Orient Express',
'Agatha Christie',
'Mystery',
4.7,
'Detective Hercule Poirot investigates a mysterious murder aboard a luxurious train filled with suspicious passengers.',
'https://covers.openlibrary.org/b/isbn/9780062693662-L.jpg',
1934
),

(
'Pride and Prejudice',
'Jane Austen',
'Romance',
4.7,
'Elizabeth Bennet and Mr. Darcy navigate pride, misunderstanding and social expectations in this timeless romantic classic.',
'https://covers.openlibrary.org/b/isbn/9780141439518-L.jpg',
1813
),

(
'The Notebook',
'Nicholas Sparks',
'Romance',
4.5,
'A deeply emotional love story about devotion, memory and a romance that survives the passage of time.',
'https://covers.openlibrary.org/b/isbn/9780446605236-L.jpg',
1996
),

(
'Me Before You',
'Jojo Moyes',
'Romance',
4.6,
'An unexpected relationship transforms the lives of two people and challenges their understanding of love and happiness.',
'https://covers.openlibrary.org/b/isbn/9780143124542-L.jpg',
2012
),

(
'The Fault in Our Stars',
'John Green',
'Romance',
4.7,
'Two teenagers form a powerful connection and discover love, courage and meaning during an unforgettable journey.',
'https://covers.openlibrary.org/b/isbn/9780525478812-L.jpg',
2012
),

(
'Atomic Habits',
'James Clear',
'Self-Help',
4.9,
'A practical guide to building good habits, breaking bad ones and achieving remarkable results through small daily improvements.',
'https://covers.openlibrary.org/b/isbn/9780735211292-L.jpg',
2018
),

(
'The 7 Habits of Highly Effective People',
'Stephen R. Covey',
'Self-Help',
4.7,
'A principle-centered approach to personal effectiveness, leadership and meaningful long-term success.',
'https://covers.openlibrary.org/b/isbn/9781982137274-L.jpg',
1989
),

(
'Think and Grow Rich',
'Napoleon Hill',
'Self-Help',
4.6,
'A classic personal development book exploring mindset, persistence and principles associated with achievement.',
'https://covers.openlibrary.org/b/isbn/9781585424337-L.jpg',
1937
),

(
'The Power of Habit',
'Charles Duhigg',
'Self-Help',
4.7,
'An exploration of how habits work and how understanding their patterns can transform individuals and organizations.',
'https://covers.openlibrary.org/b/isbn/9780812981605-L.jpg',
2012
);

SELECT COUNT(*) AS total_books
FROM books;