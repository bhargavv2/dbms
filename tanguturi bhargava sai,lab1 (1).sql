create database EliteVideo

CREATE TABLE Membership (
    Mem_num INT PRIMARY KEY,
    Mem_Fname VARCHAR(30),
    Mem_Lname VARCHAR(30),
    Mem_street VARCHAR(100),
    Mem_city VARCHAR(50),
    Mem_state CHAR(2),
    Mem_zip CHAR(5),
    Mem_balance REAL
);
CREATE TABLE Rental (
    Rent_num INT PRIMARY KEY,
    Rent_date DATE,
    Mem_num INT,
    FOREIGN KEY (Mem_num) REFERENCES Membership(Mem_num)
);

CREATE TABLE Price (
    Price_code CHAR(1) PRIMARY KEY,
    Price_description VARCHAR(50),
    Price_rentfee REAL,
    Price_dailylatefee REAL
);

CREATE TABLE Movie (
    Movie_num INT PRIMARY KEY,
    Movie_title VARCHAR(50),
    Movie_year INT,
    Movie_cost DECIMAL(6,2),
    Movie_genre CHAR(15),
    Price_code CHAR(1),
    FOREIGN KEY (Price_code) REFERENCES Price(Price_code)
);

CREATE TABLE Video (
    Vid_num INT PRIMARY KEY,
    Vid_indate DATE,
    Movie_num INT,
    FOREIGN KEY (Movie_num) REFERENCES Movie(Movie_num)
);

CREATE TABLE DetailRental (
    Rent_num INT,
    Vid_num INT,
    Detail_fee REAL,
    Detail_duedate DATE,
    Detail_return_date DATE,
    Detail_dailyfee REAL,
    PRIMARY KEY (Rent_num, Vid_num),
    FOREIGN KEY (Rent_num) REFERENCES Rental(Rent_num),
    FOREIGN KEY (Vid_num) REFERENCES Video(Vid_num)
);

INSERT INTO Membership VALUES
(102,'Tami','Dawson','2632 Takli Circle','Norene','TN','37136',11),
(103,'Curt','Knight','4025 Cornell Court','Flatgap','KY','41219',6),
(104,'Jamal','Melendez','788 East 145th Avenue','Quebeck','TN','38579',0),
(105,'Iva','Mcclain','6045 Musket Ball Circle','Summit','KY','42783',15),
(106,'Miranda','Parks','4469 Maxwell Place','Germantown','TN','38183',0);

INSERT INTO Price VALUES
('1','Standard',2,1),
('2','New Release',3.5,3),
('3','Discount',1.5,1),
('4','Weekly Special',1,0.5);

INSERT INTO Movie VALUES
(1234,'The Cesar Family Christmas',2024,39.95,'FAMILY','2'),
(1235,'Smokey Mountain Wildlife',2021,59.95,'ACTION','1'),
(1236,'Richard Goodhope',2020,59.95,'DRAMA','2'),
(1237,'Beatnik Fever',2024,29.95,'COMEDY','2'),
(1239,'Where Hope Dies',2005,25.49,'DRAMA','3');

INSERT INTO Video VALUES
(54321,'2023-06-18',1234),
(54324,'2023-06-18',1234),
(34341,'2024-01-22',1235),
(34342,'2024-01-22',1235),
(34366,'2020-03-02',1236);

INSERT INTO Rental VALUES
(1001,'2024-03-01',103),
(1002,'2024-03-01',105),
(1003,'2024-03-02',102),
(1004,'2024-03-02',104),
(1005,'2024-03-02',106);

INSERT INTO DetailRental VALUES
(1001,34342,2,'2024-03-04','2024-03-02',1),
(1002,54321,2,'2024-03-04','2024-03-03',1),
(1003,54324,3.5,'2024-03-05','2024-03-05',3),
(1004,34341,2,'2024-03-06',NULL,1),
(1005,34366,3.5,'2024-03-07',NULL,3);

SELECT * FROM Membership;
SELECT * FROM Price;
SELECT * FROM Movie;
SELECT * FROM Video;
SELECT * FROM Rental;
SELECT * FROM DetailRental;
