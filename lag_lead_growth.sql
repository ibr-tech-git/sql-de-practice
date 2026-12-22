CREATE TABLE MonthlySales (month_no INT, month_name VARCHAR(20), sales INT);
INSERT INTO MonthlySales VALUES
(1, 'Jan', 10000),
(2, 'Feb', 15000),
(3, 'Mar', 12000),
(4, 'Apr', 18000);



select month_name,sales,
LAG(sales,1) OVER(ORDER BY month_no) prev_Sales,
sales - LAG(sales,1) OVER(ORDER BY month_no) growth_Sales
from MonthlySales


