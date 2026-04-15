delimiter $$
DROP PROCEDURE IF EXISTS GetDorm;
CREATE PROCEDURE GetDorm (CustomerName varchar(200))
BEGIN

SELECT RoomAddress FROM Student WHERE StudentName=CustomerName;

END;
$$
delimiter ;