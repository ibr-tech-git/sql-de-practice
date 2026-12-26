CREATE TABLE Employees (emp_id INT, name VARCHAR(50), salary INT, manager_id INT);
INSERT INTO Employees VALUES
(1, 'Vikram', 90000, NULL),
(2, 'Amit',   55000, 1),
(3, 'Neha',   65000, 1),
(4, 'Raj',    40000, 2),
(5, 'Priya',  35000, 2);


SELECT name,salary,
CASE
    WHEN salary >= 60000 THEN 'HIGH'
    WHEN salary >= 40000 THEN 'MEDIUM'
    ELSE 'LOW'
END AS salary_cat,
DENSE_RANK() OVER(ORDER BY salary DESC) salary_rank
FROM Employees