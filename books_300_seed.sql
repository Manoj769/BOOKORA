USE book_recommendation;

DROP PROCEDURE IF EXISTS seed_bookora_books;

DELIMITER $$

CREATE PROCEDURE seed_bookora_books()
BEGIN

    DECLARE i INT DEFAULT 1;
    DECLARE selected_genre VARCHAR(100);
    DECLARE generated_title VARCHAR(255);
    DECLARE generated_author VARCHAR(200);
    DECLARE generated_rating DECIMAL(2,1);
    DECLARE generated_description TEXT;
    DECLARE generated_year INT;

    WHILE i <= 300 DO

        SET selected_genre =
            CASE MOD(i - 1, 6)
                WHEN 0 THEN 'Fantasy'
                WHEN 1 THEN 'Fiction'
                WHEN 2 THEN 'Technology'
                WHEN 3 THEN 'Mystery'
                WHEN 4 THEN 'Romance'
                ELSE 'Self-Help'
            END;

        SET generated_title =
            CASE selected_genre

                WHEN 'Fantasy' THEN
                    CONCAT(
                        CASE MOD(i, 10)
                            WHEN 0 THEN 'The Crystal'
                            WHEN 1 THEN 'Kingdom of'
                            WHEN 2 THEN 'The Last'
                            WHEN 3 THEN 'Chronicles of'
                            WHEN 4 THEN 'The Dragon'
                            WHEN 5 THEN 'Shadow of'
                            WHEN 6 THEN 'The Golden'
                            WHEN 7 THEN 'Realm of'
                            WHEN 8 THEN 'The Forgotten'
                            ELSE 'Legend of'
                        END,
                        ' ',
                        CASE MOD(i * 3, 10)
                            WHEN 0 THEN 'Moon'
                            WHEN 1 THEN 'Empire'
                            WHEN 2 THEN 'Flame'
                            WHEN 3 THEN 'Crown'
                            WHEN 4 THEN 'King'
                            WHEN 5 THEN 'Forest'
                            WHEN 6 THEN 'Sword'
                            WHEN 7 THEN 'Stars'
                            WHEN 8 THEN 'Dragon'
                            ELSE 'Prophecy'
                        END,
                        ' ',
                        i
                    )

                WHEN 'Fiction' THEN
                    CONCAT(
                        CASE MOD(i, 10)
                            WHEN 0 THEN 'Beyond'
                            WHEN 1 THEN 'The Silent'
                            WHEN 2 THEN 'A Thousand'
                            WHEN 3 THEN 'Letters from'
                            WHEN 4 THEN 'The Last'
                            WHEN 5 THEN 'Memories of'
                            WHEN 6 THEN 'Under the'
                            WHEN 7 THEN 'The Broken'
                            WHEN 8 THEN 'Days of'
                            ELSE 'Echoes from'
                        END,
                        ' ',
                        CASE MOD(i * 2, 10)
                            WHEN 0 THEN 'Tomorrow'
                            WHEN 1 THEN 'River'
                            WHEN 2 THEN 'City'
                            WHEN 3 THEN 'Summer'
                            WHEN 4 THEN 'Home'
                            WHEN 5 THEN 'Rain'
                            WHEN 6 THEN 'World'
                            WHEN 7 THEN 'Sky'
                            WHEN 8 THEN 'Road'
                            ELSE 'Past'
                        END,
                        ' ',
                        i
                    )

                WHEN 'Technology' THEN
                    CONCAT(
                        CASE MOD(i, 10)
                            WHEN 0 THEN 'Mastering'
                            WHEN 1 THEN 'Modern'
                            WHEN 2 THEN 'The Future of'
                            WHEN 3 THEN 'Practical'
                            WHEN 4 THEN 'Advanced'
                            WHEN 5 THEN 'Understanding'
                            WHEN 6 THEN 'Building with'
                            WHEN 7 THEN 'Inside'
                            WHEN 8 THEN 'Complete'
                            ELSE 'Engineering'
                        END,
                        ' ',
                        CASE MOD(i * 5, 10)
                            WHEN 0 THEN 'Artificial Intelligence'
                            WHEN 1 THEN 'Machine Learning'
                            WHEN 2 THEN 'Java'
                            WHEN 3 THEN 'Cloud Computing'
                            WHEN 4 THEN 'Cyber Security'
                            WHEN 5 THEN 'Data Science'
                            WHEN 6 THEN 'Neural Networks'
                            WHEN 7 THEN 'Web Development'
                            WHEN 8 THEN 'Robotics'
                            ELSE 'Computer Vision'
                        END,
                        ' ',
                        i
                    )

                WHEN 'Mystery' THEN
                    CONCAT(
                        CASE MOD(i, 10)
                            WHEN 0 THEN 'The Missing'
                            WHEN 1 THEN 'Murder at'
                            WHEN 2 THEN 'The Secret of'
                            WHEN 3 THEN 'Death in'
                            WHEN 4 THEN 'The Silent'
                            WHEN 5 THEN 'Mystery of'
                            WHEN 6 THEN 'The Final'
                            WHEN 7 THEN 'Secrets Beneath'
                            WHEN 8 THEN 'The Unknown'
                            ELSE 'Case of the'
                        END,
                        ' ',
                        CASE MOD(i * 7, 10)
                            WHEN 0 THEN 'Manor'
                            WHEN 1 THEN 'Midnight'
                            WHEN 2 THEN 'Lake'
                            WHEN 3 THEN 'Library'
                            WHEN 4 THEN 'Witness'
                            WHEN 5 THEN 'Village'
                            WHEN 6 THEN 'Room'
                            WHEN 7 THEN 'Forest'
                            WHEN 8 THEN 'Passenger'
                            ELSE 'Clock'
                        END,
                        ' ',
                        i
                    )

                WHEN 'Romance' THEN
                    CONCAT(
                        CASE MOD(i, 10)
                            WHEN 0 THEN 'Love Beyond'
                            WHEN 1 THEN 'The Summer of'
                            WHEN 2 THEN 'Falling for'
                            WHEN 3 THEN 'A Heart in'
                            WHEN 4 THEN 'Forever with'
                            WHEN 5 THEN 'When We'
                            WHEN 6 THEN 'The Promise of'
                            WHEN 7 THEN 'Letters to'
                            WHEN 8 THEN 'One Last'
                            ELSE 'Finding'
                        END,
                        ' ',
                        CASE MOD(i * 4, 10)
                            WHEN 0 THEN 'You'
                            WHEN 1 THEN 'Paris'
                            WHEN 2 THEN 'Us'
                            WHEN 3 THEN 'Love'
                            WHEN 4 THEN 'Summer'
                            WHEN 5 THEN 'Tomorrow'
                            WHEN 6 THEN 'Forever'
                            WHEN 7 THEN 'Her'
                            WHEN 8 THEN 'Him'
                            ELSE 'Home'
                        END,
                        ' ',
                        i
                    )

                ELSE
                    CONCAT(
                        CASE MOD(i, 10)
                            WHEN 0 THEN 'The Power of'
                            WHEN 1 THEN 'Master Your'
                            WHEN 2 THEN 'Think'
                            WHEN 3 THEN 'The Art of'
                            WHEN 4 THEN 'Build Better'
                            WHEN 5 THEN 'Unlock Your'
                            WHEN 6 THEN 'Change Your'
                            WHEN 7 THEN 'The Habit of'
                            WHEN 8 THEN 'Become'
                            ELSE 'Living with'
                        END,
                        ' ',
                        CASE MOD(i * 6, 10)
                            WHEN 0 THEN 'Focus'
                            WHEN 1 THEN 'Mind'
                            WHEN 2 THEN 'Success'
                            WHEN 3 THEN 'Discipline'
                            WHEN 4 THEN 'Habits'
                            WHEN 5 THEN 'Potential'
                            WHEN 6 THEN 'Life'
                            WHEN 7 THEN 'Growth'
                            WHEN 8 THEN 'Confidence'
                            ELSE 'Purpose'
                        END,
                        ' ',
                        i
                    )

            END;

        SET generated_author =
            CONCAT(
                CASE MOD(i, 12)
                    WHEN 0 THEN 'Adrian'
                    WHEN 1 THEN 'Emma'
                    WHEN 2 THEN 'Daniel'
                    WHEN 3 THEN 'Sophia'
                    WHEN 4 THEN 'Ethan'
                    WHEN 5 THEN 'Olivia'
                    WHEN 6 THEN 'Liam'
                    WHEN 7 THEN 'Isabella'
                    WHEN 8 THEN 'Noah'
                    WHEN 9 THEN 'Mia'
                    WHEN 10 THEN 'Alexander'
                    ELSE 'Charlotte'
                END,
                ' ',
                CASE MOD(i * 3, 12)
                    WHEN 0 THEN 'Walker'
                    WHEN 1 THEN 'Morgan'
                    WHEN 2 THEN 'Bennett'
                    WHEN 3 THEN 'Carter'
                    WHEN 4 THEN 'Reed'
                    WHEN 5 THEN 'Brooks'
                    WHEN 6 THEN 'Hayes'
                    WHEN 7 THEN 'Parker'
                    WHEN 8 THEN 'Collins'
                    WHEN 9 THEN 'Foster'
                    WHEN 10 THEN 'Mitchell'
                    ELSE 'Turner'
                END
            );

        SET generated_rating =
            ROUND(
                3.5 + (MOD(i * 17, 15) / 10),
                1
            );

        SET generated_year =
            2000 + MOD(i * 7, 27);

        SET generated_description =
            CASE selected_genre

                WHEN 'Fantasy' THEN
                    'An immersive fantasy adventure filled with ancient kingdoms, forgotten magic, dangerous secrets and heroes whose choices can reshape an entire world.'

                WHEN 'Fiction' THEN
                    'A compelling fictional story exploring human relationships, memories, difficult choices and the unexpected moments that transform ordinary lives.'

                WHEN 'Technology' THEN
                    'A modern technology guide exploring important concepts, practical applications, emerging innovations and the systems shaping the digital future.'

                WHEN 'Mystery' THEN
                    'A suspenseful mystery filled with hidden clues, unexpected suspects and a carefully buried secret waiting to be uncovered.'

                WHEN 'Romance' THEN
                    'An emotional romance about connection, timing, difficult choices and two lives brought together by unexpected circumstances.'

                ELSE
                    'A practical self-development guide focused on improving habits, building discipline, strengthening confidence and creating meaningful personal growth.'

            END;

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
            generated_title,
            generated_author,
            selected_genre,
            generated_rating,
            generated_description,
            CONCAT(
                'https://placehold.co/400x600/101b2b/d6b56f?text=',
                REPLACE(generated_title, ' ', '+')
            ),
            generated_year
        );

        SET i = i + 1;

    END WHILE;

END$$

DELIMITER ;

CALL seed_bookora_books();

DROP PROCEDURE seed_bookora_books;

SELECT COUNT(*) AS total_books
FROM books;

SELECT genre, COUNT(*) AS total
FROM books
GROUP BY genre
ORDER BY genre;