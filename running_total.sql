CREATE TABLE DailySales (sale_date DATE, amount INT);
INSERT INTO DailySales VALUES
('2026-12-01', 100),
('2026-12-02', 200),
('2026-12-03', 150),
('2026-12-04', 300);

SELECT sale_date, amount,
SUM(amount) OVER(ORDER BY sale_date) AS daily_sales
FROM DailySales