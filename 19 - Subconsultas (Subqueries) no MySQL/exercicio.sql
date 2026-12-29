
SELECT *
FROM veiculos
WHERE ano > (
    SELECT AVG(ano)
    FROM veiculos
);

SELECT *
FROM veiculos
WHERE ano = (
    SELECT MAX(ano)
    FROM veiculos
);

SELECT * 
FROM veiculos
WHERE proprietario_id IN (
    SELECT id
    FROM proprietario
);

SELECT * 
FROM veiculos
WHERE ano < (
    SELECT AVG(ano)
    FROM veiculos
);