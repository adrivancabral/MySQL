SELECT COUNT(*)
FROM veiculos;

SELECT AVG(km)
FROM veiculos;

SELECT MAX(ano)
FROM veiculos;

SELECT MIN(ano)
FROM veiculos;

SELECT marca, COUNT(*)
FROM veiculos
GROUP BY marca;

SELECT
    marca,
    COUNT(*) AS quantidade,
    SUM(km) AS soma_km,
    AVG(km) AS km_medio,
    MAX(km) AS km_max,
    MIN(km) AS min_km
FROM veiculos
GROUP BY marca;