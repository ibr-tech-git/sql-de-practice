CREATE TABLE Users (id INT, email VARCHAR(50), created_at DATE);
INSERT INTO Users VALUES
(1, 'amit@gmail.com', '2026-01-01'),
(2, 'amit@gmail.com', '2026-01-05'),
(3, 'neha@gmail.com', '2026-01-02'),
(4, 'raj@gmail.com',  '2026-01-03'),
(5, 'raj@gmail.com',  '2026-01-03');


WITH dupl_email AS(
SELECT *,
ROW_NUMBER() OVER(PARTITION BY email ORDER BY id) rn
FROM users)

DELETE FROM users WHERE id IN (
SELECT id FROM dupl_email WHERE rn > 1);


SELECT * FROM users;

