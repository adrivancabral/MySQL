
-- Exercício 1 :
SELECT *
FROM veiculos
WHERE ano BETWEEN 2010 AND 2020
ORDER BY ano DESC;

SELECT *
FROM veiculos
WHERE ano >= 2018;

-- Exercício 2 :
SELECT *
FROM veiculos
ORDER BY km DESC;

SELECT * 
FROM veiculos
ORDER BY ano ASC;

SELECT *
FROM veiculos
ORDER BY km DESC
LIMIT 3;

-- Exercicio 3 : 
SELECT 
    marca,
    modelo,
    ano,
    km
FROM veiculos
WHERE ano BETWEEN 2015 AND 2022
ORDER BY km DESC
LIMIT 5;