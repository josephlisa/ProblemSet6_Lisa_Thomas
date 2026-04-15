
delimiter $$
DROP PROCEDURE IF EXISTS StockInventory;
CREATE PROCEDURE StockInventory (NewName varchar(200), NewCount int)
BEGIN
UPDATE Inventory SET Count = Count + NewCount WHERE ItemName = NewName;
END;
$$
delimiter ;
