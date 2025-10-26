SELECT * FROM customers_clean LIMIT 10;
SELECT COUNT(*) AS totale_clienti FROM customers_clean;
SELECT 
    AVG(annual_income) AS reddito_medio,
    AVG(spending_score) AS spesa_media,
    MIN(Age) AS eta_minima,
    MAX(Age) AS eta_massima
FROM customers_clean;