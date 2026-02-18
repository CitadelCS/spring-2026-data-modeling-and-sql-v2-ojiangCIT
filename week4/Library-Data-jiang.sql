SET search_path to library;

-- PUBLISHER
INSERT INTO PUBLISHER (name, address, phone) VALUES
('Penguin Random House', '1745 Broadway, New York, NY 10019', '212-782-9000'),
('HarperCollins', '195 Broadway, New York, NY 10007', '212-207-7000'),
('Simon & Schuster', '1230 Avenue of the Americas, New York, NY 10020', '212-698-7000');

-- LIBRARY_BRANCH
INSERT INTO LIBRARY_BRANCH (Branch_name, Address) VALUES
('Central Library', '101 Main St, Cityville'),
('Westside Branch', '456 West Ave, Westtown'),
('Eastside Branch', '789 East Blvd, Eastburg');

-- BORROWER
INSERT INTO BORROWER (Name, Address, Phone) VALUES
('John Doe', '123 Maple St, Cityville', '555-0101'),
('Jane Smith', '456 Oak St, Westtown', '555-0102'),
('Alice Johnson', '789 Pine St, Eastburg', '555-0103');

-- BOOK
INSERT INTO BOOK (title, publisher_name) VALUES
('The Great Gatsby', 'Simon & Schuster'),
('To Kill a Mockingbird', 'HarperCollins'),
('1984', 'Penguin Random House');

-- BOOK_AUTHORS
INSERT INTO BOOK_AUTHORS (book_id, author_name) VALUES
(1, 'F. Scott Fitzgerald'),
(2, 'Harper Lee'),
(3, 'George Orwell');

-- BOOK_COPIES
INSERT INTO BOOK_COPIES (Book_id, Branch_id, No_of_copies) VALUES
(1, 1, 5),
(2, 2, 3),
(3, 3, 4);

-- BOOK_LOANS
INSERT INTO BOOK_LOANS (Book_id, Branch_id, Card_no, Date_out, Due_date) VALUES
(1, 1, 1, '2023-10-01', '2023-10-15'),
(2, 2, 2, '2023-10-05', '2023-10-19'),
(3, 3, 3, '2023-10-10', '2023-10-24');
