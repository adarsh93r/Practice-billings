-- Failed payments
SELECT * FROM invoices WHERE status = 'failed';

-- Ageing of open invoices
SELECT customer, amount,
       DATE '2026-12-31' - due_date AS days_overdue,
       CASE WHEN DATE '2026-12-31' - due_date <= 30 THEN '0-30'
            WHEN DATE '2026-12-31' - due_date <= 60 THEN '31-60'
            ELSE '60+' END AS bucket
FROM invoices
WHERE status <> 'paid'
ORDER BY days_overdue DESC;

-- Amount outstanding per customer
SELECT customer, SUM(amount) AS outstanding
FROM invoices WHERE status <> 'paid'
GROUP BY customer ORDER BY outstanding DESC;
