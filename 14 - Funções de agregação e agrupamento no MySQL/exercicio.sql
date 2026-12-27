SELECT COUNT(*)
FROM veiculos;

SELECT COUNT(*)
FROM proprietario;

SELECT COUNT(*)
FROM proprietario;

SELECT SUM(km)
FROM veiculos;

SELECT COUNT(km), SUM(km)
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

SELECT marca, AVG(km)
FROM veiculos
GROUP BY marca;

SELECT marca, SUM(km)
FROM veiculos
GROUP BY marca;

SELECT marca, MAX(km)
FROM veiculos
GROUP BY marca;

SELECT marca, MIN(km)
FROM veiculos
GROUP BY marca;

SELECT 
    marca,
    COUNT(*) AS quantidade,
    SUM(km) AS km_total,
    AVG(km) as km_medio,
    MAX(km) AS maior_km,
    MIN(km) AS menor_km
FROM veiculos
GROUP BY marca;

SELECT marca, COUNT(*)
FROM veiculos
GROUP BY marca;