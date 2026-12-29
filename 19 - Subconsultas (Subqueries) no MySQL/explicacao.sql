
-- Subqueries :
-- É uma consulta SQL executada dentro de outra consulta SQL

-- Colsutar quais veículos tem ano acima da média.
SELECT AVG(ano)
FROM veiculos;

-- consulta manual :
SELECT *
FROM veiculos
WHERE ano > 2016.5;

-- Consulta de forma mais interessante (Subquerie): 
SELECT *
FROM veiculos
WHERE ano > (
    SELECT AVG(ano) -- Calcula a média dos anos de fabricação e depois exibe quais veiculos cadastrados tem o ano maior que a média
    FROM veiculos
);

-- Subqueries com IN :
SELECT *
FROM veiculos 
WHERE proprietario_id IN ( -- Consulta externa procura veículos cujo proprietario_id esteja nessa lista (IN verifica se um valor pertence ao conjunto retornado)
    SELECT id -- Consulta interna retorna os IDs dos proprietários
    FROM proprietario
);

-- Subqueries com comparações : 

SELECT *
FROM veiculos
WHERE ano > ( -- Consulta retorna todos os veiculos que tem ano acima do veiculo mais antigo
    SELECT MIN(ano) -- Consulta retorna o veiculo mais antigo
    FROM veiculos
);

