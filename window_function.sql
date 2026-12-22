CREATE TABLE Employees (emp_id INT, name VARCHAR(50), dept VARCHAR(50), salary INT);
INSERT INTO Employees VALUES
(1, 'Amit', 'DE', 45000),
(2, 'Raj', 'DE', 52000),
(3, 'Sonia', 'DE', 52000),
(4, 'Priya', 'Support', 35000),
(5, 'Neha', 'Support', 28000),
(6, 'Vikas', 'Analytics', 60000);

WITH Table_with_Rank AS (SELECT *,
ROW_NUMBER() OVER(PARTITION BY dept ORDER BY salary DESC) rn,
RANK() OVER(PARTITION BY dept ORDER BY salary DESC) rk,
DENSE_RANK() OVER(PARTITION BY dept ORDER BY salary DESC) drk
FROM Employees)

SELECT name, dept, salary FROM Table_with_Rank
WHERE drk = 2;
