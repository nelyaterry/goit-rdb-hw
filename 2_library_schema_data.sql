USE LibraryManagement;

-- Authors
INSERT INTO authors (author_name) VALUES
('Joe Abercrombie'),
('Pavlo Derevianenko');

-- Genres
INSERT INTO genres (genre_name) VALUES
('Mystery'),
('Fantasy');

-- Users
INSERT INTO users (username, email) VALUES
('Terry', 'terry@mail.co'),
('Nelya','nelya@mail.co');

-- Books
INSERT INTO books (title, publication_year, author_id, genre_id) VALUES
('Half a King', 2014, 1, 1),
('Half the World', 2015, 1, 1),
('Half a War', 2015, 1, 1),
('Litopys Siroho Ordenu - Arkan vovkiv', 2019, 2, 2),
('Litopys Siroho Ordenu - Teneta viiny', 2020, 2, 2),
('Litopys Siroho Ordenu - Pisnia dibrov', 2025, 2, 2);

-- Borrowed books
INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date) VALUES
(1, 1, '2024-01-01', '2024-01-15'),
(2, 1, '2025-01-01', NULL), 
(4, 2, '2024-02-01', '2024-01-16'),
(5, 2, '2025-02-01', NULL);