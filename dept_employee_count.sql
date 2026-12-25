CREATE TABLE Departments (dept_id INT, dept_name VARCHAR(50));
INSERT INTO Departments VALUES (10, 'Data Engineering'), (20, 'Support'), (30, 'Analytics'), (40, 'AI Lab');

CREATE TABLE Employees (emp_id INT, name VARCHAR(50), dept_id INT);
INSERT INTO Employees VALUES (1, 'Amit', 10), (2, 'Raj', 10), (3, 'Priya', 20), (4, 'Sana', NULL);





SELECT D.dept_name, COUNT(E.name) Total_Empolyee
FROM Departments D 
LEFT JOIN Employees E 
ON D.dept_id  = E.dept_id
GROUP BY D.dept_name
ORDER BY COUNT(E.name) DESC