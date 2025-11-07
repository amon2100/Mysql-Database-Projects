CREATE DATABASE CombinePractice;

USE CombinePractice;

CREATE TABLE Person (
    PersonID INT PRIMARY KEY,
    LastName VARCHAR(100) NOT NULL,
    FirstName VARCHAR(100) NOT NULL
);

CREATE TABLE Address (
    addressID INT PRIMARY KEY,
    PersonID INT,
    City VARCHAR(100) NOT NULL,
    State VARCHAR(100) NOT NULL
);

INSERT INTO Person (PersonID, LastName, FirstName) VALUES
(1, 'Smith', 'John'),
(2, 'Doe', 'Jane');

INSERT INTO Address (addressID, PersonID, City, State) VALUES
(1, 1, 'New York', 'NY'),
(2, 1, 'Los Angeles', 'CA'),
(3, 2, 'Chicago', 'IL');

SELECT * FROM Person;
SELECT * FROM Address;

SELECT
p.FirstName,
p.LastName,
a.City,
a.State
FROM
Person as p
LEFT JOIN
Address as a
ON
p.PersonID = a.PersonID;

