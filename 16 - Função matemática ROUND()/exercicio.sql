
SELECT ROUND(15.6789, 2);

SELECT ROUND(AVG(km), 2)
FROM veiculos;

SELECT
    marca,
    ROUND(AVG(km), 1) AS media_km
FROM veiculos
GROUP BY marca;

SELECT
    marca,
    COUNT(*) AS quantidade, 
    ROUND(AVG(km), 2) AS km_medio,
    MAX(km) AS km_max
FROM veiculos
GROUP BY marca;