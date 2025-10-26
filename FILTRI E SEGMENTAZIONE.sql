SELECT*
FROM customers_clean
WHERE spending_score > 70
ORDER BY spending_score DESC;

SELECT *
FROM customers_clean
WHERE Age < 35 AND annual_income > 60
ORDER BY spending_score DESC;

SELECT 
    CASE 
        WHEN Age < 30 THEN 'Giovani'
        WHEN Age BETWEEN 30 AND 50 THEN 'Adulti'
        ELSE 'Anziani'
    END AS fascia_eta,
    CASE 
        WHEN annual_income < 40 THEN 'Basso'
        WHEN annual_income BETWEEN 40 AND 70 THEN 'Medio'
        ELSE 'Alto'
    END AS fascia_reddito,
    COUNT(*) AS num_clienti,
    AVG(spending_score) AS spesa_media
FROM customers_clean
GROUP BY fascia_eta, fascia_reddito
ORDER BY fascia_eta, fascia_reddito;