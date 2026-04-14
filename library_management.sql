CREATE DATABASE IF NOT EXISTS `goit-rdb-hw-04`;
USE `goit-rdb-hw-04`;

DROP TABLE IF EXISTS borrowed_books;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS authors;
DROP TABLE IF EXISTS genres;

CREATE TABLE authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    author_name VARCHAR(255) NOT NULL
);

CREATE TABLE genres (
    genre_id INT AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(100) NOT NULL
);

CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    publication_year YEAR,
    author_id INT NOT NULL,
    genre_id INT NOT NULL,
    CONSTRAINT fk_books_author
        FOREIGN KEY (author_id) REFERENCES authors(author_id),
    CONSTRAINT fk_books_genre
        FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL
);

CREATE TABLE borrowed_books (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    user_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    return_date DATE,
    CONSTRAINT fk_borrowed_books_book
        FOREIGN KEY (book_id) REFERENCES books(book_id),
    CONSTRAINT fk_borrowed_books_user
        FOREIGN KEY (user_id) REFERENCES users(user_id)
);

INSERT INTO authors (author_name)
VALUES
    ('Lina Kostenko'),
    ('George Orwell');

INSERT INTO genres (genre_name)
VALUES
    ('Poetry'),
    ('Dystopian');

INSERT INTO books (title, publication_year, author_id, genre_id)
VALUES
    ('Marusia Churai', 1979, 1, 1),
    ('1984', 1949, 2, 2);

INSERT INTO users (username, email)
VALUES
    ('olena_reader', 'olena@example.com'),
    ('andrii_reader', 'andrii@example.com');

INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date)
VALUES
    (1, 1, '2026-04-10', '2026-04-20'),
    (2, 2, '2026-04-11', NULL);
