
delimiter $$
DROP PROCEDURE IF EXISTS NewInventory;
CREATE PROCEDURE NewInventory (NewName varchar(200), NewCount int, NewPrice int)
BEGIN
INSERT INTO Inventory (ItemName, Count, Price) values (NewName, NewCount, NewPrice);
END;
$$
delimiter ;
