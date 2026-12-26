CREATE TABLE Employees (emp_id INT, name VARCHAR(50), salary INT, manager_id INT);
INSERT INTO Employees VALUES
(1, 'Vikram', 90000, NULL),
(2, 'Amit',   55000, 1),
(3, 'Neha',   65000, 1),
(4, 'Raj',    40000, 2),
(5, 'Priya',  35000, 2);


SELECT E.name, E.salary, COALESCE(D.name, "No Manager")
FROM Employees E 
LEFT JOIN Employees D 
ON E.manager_id = D.emp_id
