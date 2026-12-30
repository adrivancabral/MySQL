
-- Exercício 1 : 
SELECT
    p.nome,
    v.marca,
    v.modelo
FROM proprietario AS p
INNER JOIN veiculos AS v
ON p.id = v.proprietario_id;

-- Exercício 2 : 
SELECT 
    p.nome,
    v.marca,
    v.modelo
FROM proprietario AS p
LEFT JOIN veiculos AS v
ON p.id = v.proprietario_id;

-- Exercício 3 :
SELECT 
    p.nome,
    v.marca,
    v.modelo
FROM proprietario AS p
RIGHT JOIN veiculos AS v
ON p.id = v.proprietario_id;