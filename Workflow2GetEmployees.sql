delimiter $$
DROP PROCEDURE IF EXISTS GetEmployees;
CREATE PROCEDURE GetEmployees ()
BEGIN

SELECT * FROM Employee;

END;
$$
delimiter ;