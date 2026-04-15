delimiter $$
DROP PROCEDURE IF EXISTS GetDistances;
CREATE PROCEDURE GetDistances ()
BEGIN

SELECT * FROM Distances;

END;
$$
delimiter ;