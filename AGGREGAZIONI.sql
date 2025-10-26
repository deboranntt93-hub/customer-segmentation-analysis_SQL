SELECT 
    Genre,
    COUNT(*) AS num_clienti,
    AVG(annual_income) AS reddito_medio,
    AVG(spending_score) AS spesa_media
FROM customers_clean
GROUP BY Genre;

SELECT 
    CASE 
        WHEN Age < 30 THEN 'Giovani'
        WHEN Age BETWEEN 30 AND 50 THEN 'Adulti'
        ELSE 'Anziani'
    END AS fascia_eta,
    COUNT(*) AS num_clienti,
    AVG(annual_income) AS reddito_medio,
    AVG(spending_score) AS spesa_media
FROM customers_clean
GROUP BY fascia_eta
ORDER BY spesa_media DESC;

SELECT 
    CASE 
        WHEN annual_income < 40 THEN 'Basso'
        WHEN annual_income BETWEEN 40 AND 70 THEN 'Medio'
        ELSE 'Alto'
    END AS fascia_reddito,
    COUNT(*) AS num_clienti,
    AVG(spending_score) AS spesa_media
FROM customers_clean
GROUP BY fascia_reddito
ORDER BY spesa_media DESC;