CREATE DATABASE bookWorm;

USE bookWorm;

DROP TABLE IF EXISTS loan;
DROP TABLE IF EXISTS bookCopy;
DROP TABLE IF EXISTS title;
DROP TABLE IF EXISTS volunteer;
DROP TABLE IF EXISTS permanentLibrarian;
DROP TABLE IF EXISTS membership;
DROP TABLE IF EXISTS hold;
DROP TABLE IF EXISTS fine;

-- MEMBERSHIP TABLE

CREATE TABLE membership (
    cardNumber INT PRIMARY KEY,
    memberFullName VARCHAR(40) NOT NULL,
    dateOfBirth DATE NOT NULL,
    phoneNumber VARCHAR(15) UNIQUE,
    email VARCHAR(50) UNIQUE,
    membershipStatus ENUM('Active','Expired','Suspended') NOT NULL
);

INSERT INTO membership
(cardNumber, memberFullName, dateOfBirth, phoneNumber, email, membershipStatus)
VALUES
(1001,'Adeyemi Olalekan','1997-05-09','08031234567','olalekanabidemi905@gmail.com','Active'),
(1002,'Avehen Wisdom','1960-06-25','08123456789','justwisdom@gmail.com','Expired'),
(1003,'Michael Johnson','1995-03-18','07098765432','michaeljohnson@yahoo.com','Active'),
(1004,'Alhaja Sidikat','1999-07-09','09012345678','alhajasidikat@email.com','Suspended'),
(1005,'Luchi Stack','1997-01-30','08087654321','luchistack@example.com','Active');


-- PERMANENT LIBRARIAN TABLE

CREATE TABLE permanentLibrarian (
    staffId INT PRIMARY KEY,
    librarianFullName VARCHAR(40) NOT NULL,
    phoneNumber VARCHAR(15) UNIQUE,
    email VARCHAR(50) UNIQUE,
    specialization ENUM('Fiction', 'Reference', 'Children', 'Periodicals') NOT NULL
);

INSERT INTO permanentLibrarian
(staffId, librarianFullName, phoneNumber, email, specialization)
VALUES
(2001,'Majek Olamilekan','08034567891','majekolamilekan@gmail.com','Fiction'),
(2002,'Daniel Okafor','08123456780','danielokafor@gmail.com','Reference'),
(2003,'Korede Nsofor','07098765431','koredensofor@yahoo.com','Children'),
(2004,'Ibrahim Musa','09012345679','ibrahimmusa@gmail.com','Periodicals'),
(2005,'Gbasa Ahmed','08087654322','gbasaahmed@gmail.com','Fiction');

-- VOLUNTEER TABLE

CREATE TABLE volunteer (
    volunteerId INT PRIMARY KEY,
    volunteerFullName VARCHAR(40) NOT NULL,
    phoneNumber VARCHAR(15) UNIQUE,
    email VARCHAR(50) UNIQUE
);

INSERT INTO volunteer
(volunteerId, volunteerFullName, phoneNumber, email)
VALUES
(3001,'Sarah Bello','08011112222','sarahbello@gmail.com'),
(3002,'Emmanuel James','08111112222','emmanueljames@gmail.com'),
(3003,'Faith Adewale','07012345678','faithadewale@gmail.com'),
(3004,'Grace Okon','09098765432','graceokon@gmail.com'),
(3005,'Tunde Ajayi','08076543210','tundeajayi@gmail.com');

-- TITLE TABLE

CREATE TABLE title (
    isbn VARCHAR(20) PRIMARY KEY,
    titleName VARCHAR(100) NOT NULL,
    authorFullName VARCHAR(80) NOT NULL,
    genre VARCHAR(40),
    publicationYear YEAR
);

INSERT INTO title
(isbn, titleName, authorFullName, genre, publicationYear)
VALUES
('978001','Things Fall Apart','Chinua Achebe','Novel',1958),
('978002','Purple Hibiscus','Chimamanda Ngozi Adichie','Novel',2003),
('978003','Rich Dad Poor Dad','Robert Kiyosaki','Finance',1997),
('978004','The Alchemist','Paulo Coelho','Adventure',1988),
('978005','Atomic Habits','James Clear','Self Help',2018);

-- BOOK COPY TABLE

CREATE TABLE bookCopy (
    copyId INT PRIMARY KEY,
    isbn VARCHAR(20) NOT NULL,
    conditionRating ENUM('New', 'Good', 'Worn', 'Damaged') NOT NULL,
    shelfLocation VARCHAR(30),
    FOREIGN KEY (isbn) REFERENCES title(isbn)
);

INSERT INTO bookCopy
(copyId, isbn, conditionRating, shelfLocation)
VALUES
(4001,'978001','New','Shelf A1'),
(4002,'978001','Good','Shelf A2'),
(4003,'978002','Good','Shelf B1'),
(4004,'978003','Worn','Shelf C3'),
(4005,'978005','New','Shelf D2');

-- LOAN TABLE

CREATE TABLE loan (
    loanId INT PRIMARY KEY,
    cardNumber INT NOT NULL,
    copyId INT NOT NULL,
    borrowDate DATE NOT NULL,
    dueDate DATE NOT NULL,
    returnDate DATE,
    FOREIGN KEY (cardNumber) REFERENCES membership(cardNumber),
	FOREIGN KEY (copyId) REFERENCES bookCopy(copyId)
);

INSERT INTO loan
(loanId, cardNumber, copyId, borrowDate, dueDate, returnDate)
VALUES
(5001,1001,4001,'2026-07-01','2026-07-15','2026-07-13'),
(5002,1002,4003,'2026-07-02','2026-07-16',NULL),
(5003,1003,4002,'2026-07-05','2026-07-19','2026-07-18'),
(5004,1004,4005,'2026-07-08','2026-07-22',NULL),
(5005,1005,4004,'2026-07-10','2026-07-24','2026-07-21');

-- HOLD TABLE

CREATE TABLE hold (
    holdId INT PRIMARY KEY,
    cardNumber INT NOT NULL,
    isbn VARCHAR(20) NOT NULL,
    holdDate DATE NOT NULL,
    holdStatus ENUM('Waiting', 'Ready for Pickup', 'Fulfilled', 'Cancelled') NOT NULL,
    FOREIGN KEY (cardNumber) REFERENCES membership(cardNumber),
    FOREIGN KEY (isbn) REFERENCES title(isbn)
);

INSERT INTO hold
(holdId, cardNumber, isbn, holdDate, holdStatus)
VALUES
(6001,1002,'978001','2026-07-12','Waiting'),
(6002,1003,'978005','2026-07-13','Ready for Pickup'),
(6003,1005,'978003','2026-07-15','Fulfilled'),
(6004,1001,'978002','2026-07-18','Cancelled'),
(6005,1004,'978001','2026-07-20','Waiting');

-- FINE TABLE

CREATE TABLE fine (
    fineId INT PRIMARY KEY,
    loanId INT UNIQUE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    assessedDate DATE NOT NULL,
    paymentStatus ENUM('Paid', 'Unpaid') NOT NULL,
    FOREIGN KEY (loanId) REFERENCES loan(loanId)
);

INSERT INTO fine
(fineId, loanId, amount, assessedDate, paymentStatus)
VALUES
(7001,5002,250.00,'2026-07-18','Unpaid'),
(7002,5004,500.00,'2026-07-24','Paid');