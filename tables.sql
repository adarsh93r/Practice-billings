CREATE TABLE invoices (id INT, customer TEXT, amount NUMERIC, due_date DATE, status TEXT);
INSERT INTO invoices VALUES
(1,'Acme',500,'2026-10-05','paid'),
(2,'Acme',700,'2026-11-10','failed'),
(3,'Bolt',300,'2026-12-01','unpaid'),
(4,'Cora',900,'2026-09-15','unpaid'),
(5,'Dune',450,'2026-12-20','failed');
