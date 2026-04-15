DROP DATABASE IF EXISTS DormDash;

CREATE DATABASE DormDash;

USE DormDash;

CREATE TABLE IF NOT EXISTS Inventory (
ItemName varchar(200)  not null,
Count int not null,
Price int not null,
PRIMARY KEY ( ItemName)
);

INSERT INTO Inventory (ItemName, Count, Price) values ("Sub Sandwich", 5, 5.00);
INSERT INTO Inventory (ItemName, Count, Price) values ("Grape Soda", 12, 1.50);
INSERT INTO Inventory (ItemName, Count, Price) values ("Cheesy Bagel", 6, 3.00);
INSERT INTO Inventory (ItemName, Count, Price) values ("Chocolate Milk", 3, 2.00);
INSERT INTO Inventory (ItemName, Count, Price) values ("Bag of Cookies", 4, 4.00);
INSERT INTO Inventory (ItemName, Count, Price) values ("Eraser", 6, 2.00);
INSERT INTO Inventory (ItemName, Count, Price) values ("Ipad Charger", 1, 12.00);
INSERT INTO Inventory (ItemName, Count, Price) values ("Library book 1", 1, 0);
INSERT INTO Inventory (ItemName, Count, Price) values ("Library book 2", 1, 0);



CREATE TABLE IF NOT EXISTS DormBuilding (
BuildingAddress varchar(200) not null,
PRIMARY KEY (BuildingAddress)
);
	
INSERT INTO DormBuilding (BuildingAddress) values ("Deegan");
INSERT INTO DormBuilding (BuildingAddress) values ("Monican");
INSERT INTO DormBuilding (BuildingAddress) values ("Obrien");

CREATE TABLE IF NOT EXISTS Dorms (
RoomNumber varchar(200) not null,
DormType varchar(200) not null,
DormAddress varchar(200) not null,
PRIMARY KEY (RoomNumber),
FOREIGN KEY (DormAddress) REFERENCES DormBuilding (BuildingAddress)
ON DELETE CASCADE
ON UPDATE CASCADE
);
/* room number format is StreetNumber/Floor/Letter*/
INSERT INTO Dorms (RoomNumber, DormType, DormAddress) values ("11A",  "Room", "Deegan");
INSERT INTO Dorms (RoomNumber, DormType, DormAddress) values ("11B",  "Suite", "Deegan");
INSERT INTO Dorms (RoomNumber, DormType, DormAddress) values ("11C",  "Room", "Deegan");

INSERT INTO Dorms (RoomNumber, DormType, DormAddress) values ("21A",  "Room", "Monican");
INSERT INTO Dorms (RoomNumber, DormType, DormAddress) values ("21B",  "Room", "Monican");
INSERT INTO Dorms (RoomNumber, DormType, DormAddress) values ("21C",  "Room", "Monican");

INSERT INTO Dorms (RoomNumber, DormType, DormAddress) values ("31A",  "Suite", "Obrien");
INSERT INTO Dorms (RoomNumber, DormType, DormAddress) values ("31B",  "Suite", "Obrien");
INSERT INTO Dorms (RoomNumber, DormType, DormAddress) values ("32A",  "Suite", "Obrien");

CREATE TABLE IF NOT EXISTS Student (
StudentName varchar(200) not null,
PhoneNumber varchar(200) not null,
EmailAddress varchar(200) not null,
RoomAddress varchar(200) not null,
PRIMARY KEY (StudentName),
FOREIGN KEY (RoomAddress) REFERENCES Dorms (RoomNumber)
ON DELETE CASCADE
ON UPDATE CASCADE
);

INSERT INTO Student (StudentName, PhoneNumber, EmailAddress, RoomAddress) values ("John Student", "123-456-7890", "jstudent@merrimack.edu", "11B");
INSERT INTO Student (StudentName, PhoneNumber, EmailAddress, RoomAddress) values ("Maia Resident", "222-333-4444", "mresident@merrimack.edu", "21C");


CREATE TABLE IF NOT EXISTS Employee (
EmployeeName varchar(200) not null,
PhoneNumber varchar(200) not null,
EmailAddress varchar(200) not null,
StartTime TIME not null,
EndTime TIME not null,
PRIMARY KEY (EmployeeName)

);

INSERT INTO Employee (EmployeeName, PhoneNumber, EmailAddress, StartTime, EndTime) values ("Alex Employee", "044-404-4040", "aemployee@merrimack.edu", '12:00:00', '14:00:00');
INSERT INTO Employee (EmployeeName, PhoneNumber, EmailAddress, StartTime, EndTime) values ("George Worker", "234-432-5432", "gworker@merrimack.edu", '15:00:00', '17:00:00');

CREATE TABLE IF NOT EXISTS Distances(
EmployeeName varchar(200) not null,
Deegan int not null,
Monican int not null,
OBrien int not null,
Library int not null,
Storehouse int not null,
PRIMARY KEY (Storehouse),
FOREIGN KEY (EmployeeName) REFERENCES Employee (EmployeeName)
ON DELETE CASCADE
ON UPDATE CASCADE
);

INSERT INTO Distances(EmployeeName, Deegan, Monican, OBrien, Library, Storehouse) values ("Alex Employee", 10, 5, 15, 12, 3);
INSERT INTO Distances(EmployeeName, Deegan, Monican, OBrien, Library, Storehouse) values ("George Worker", 5, 10, 12, 15, 6);

delimiter $$
DROP PROCEDURE IF EXISTS NewInventory;
CREATE PROCEDURE NewInventory (NewName varchar(200), NewCount int, NewPrice int)
BEGIN
INSERT INTO Inventory (ItemName, Count, Price) values (NewName, NewCount, NewPrice);
END;
$$
delimiter;

delimiter $$
DROP PROCEDURE IF EXISTS StockInventory;
CREATE PROCEDURE NewInventory (NewName varchar(200), NewAmount int)

BEGIN
DECLARE @OldCount int;
@OldCount = SELECT Count FROM Inventory WHERE ItemName = NewName;

UPDATE Inventory SET Count = @OldCount + Count WHERE ItemName = NewName;
END;
$$
delimiter ;


/*
delimiter $$
DROP PROCEDURE IF EXISTS Test1;
CREATE PROCEDURE Test1 (CustomerName varchar(200))
BEGIN
DECLARE @CustomerLocation varchar 200;
DECLARE @CustomerRoom varchar 200;
@CustomerRoom = SELECT RoomAddress FROM Student WHERE StudentName = CustomerName;
@CustomerLocation = SELECT DormAddress FROM Dorms WHERE RoomNumber = @CustomerRoom;
*/
	