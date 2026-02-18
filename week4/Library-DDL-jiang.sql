CREATE SCHEMA IF NOT EXISTS library;

CREATE TABLE IF NOT EXISTS PUBLISHER (
  name VARCHAR(50) PRIMARY KEY,
  address VARCHAR(100),
  phone VARCHAR(50) UNIQUE
);

CREATE TABLE IF NOT EXISTS LIBRARY_BRANCH (
    Branch_id serial PRIMARY KEY,
    Branch_name VARCHAR(50) NOT NULL UNIQUE,
    Address VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS BORROWER (
    Card_no serial PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Address VARCHAR(50) NOT NULL,
    Phone VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS BOOK (
    book_id serial PRIMARY KEY,
    title VARCHAR(50) NOT NULL,
    publisher_name VARCHAR(50) NOT NULL,
    FOREIGN KEY (publisher_name) REFERENCES PUBLISHER(name)
);

CREATE TABLE IF NOT EXISTS BOOK_AUTHORS (
    book_id INTEGER,
    author_name VARCHAR(50),
    PRIMARY KEY (author_name, book_id),
    FOREIGN KEY (book_id) REFERENCES BOOK (book_id)
);

CREATE TABLE IF NOT EXISTS BOOK_COPIES (
    Book_id INTEGER,
    Branch_id INTEGER,
    No_of_copies INT NOT NULL CHECK (No_of_copies >= 0),
    FOREIGN KEY (Book_id) REFERENCES BOOK(book_id),
    FOREIGN KEY (Branch_id) REFERENCES LIBRARY_BRANCH(Branch_id),
    PRIMARY KEY (Book_id, Branch_id)
);

CREATE TABLE IF NOT EXISTS BOOK_LOANS (
    Book_id INTEGER,
    Branch_id INTEGER,
    Card_no INTEGER,
    Date_out DATE NOT NULL,
    Due_date DATE NOT NULL,
    FOREIGN KEY (Book_id) REFERENCES BOOK(book_id),
    FOREIGN KEY (Branch_id) REFERENCES LIBRARY_BRANCH(Branch_id),
    FOREIGN KEY (Card_no) REFERENCES BORROWER(Card_no),
    PRIMARY KEY (Book_id, Branch_id, Card_no)
);
