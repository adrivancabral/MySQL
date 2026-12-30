
-- ** 1 - INNER JOIN - Retorna somente os registros que possuem correspondência nas duas tabelas

SELECT *
FROM proprietario
INNER JOIN veiculos -- Combina as tabelas
ON proprietario.id = veiculos.proprietario_id; -- Estabelece a condição de relacionamento

-- ** 2 - LEFT JOIN - Retorna todos os registros da tabela que está à esquerda do JOIN, mesmo que não exista correspondência na tabela da direita :

SELECT *
FROM proprietario
LEFT JOIN veiculos
ON proprietario.id = veiculos.proprietario_id;
-- Quando não existe correpondência, as colunas da tabela da direita recebem NULL

-- ** 3 - RIGHT JOIN - Funciona como LEFT JOIN, mas preserva todos os registros da tabela que está à direita :

SELECT *
FROM proprietario
RIGHT JOIN veiculos
ON proprietario.id = veiculos.proprietario_id;
-- Todos os veiculos aparecem, mesmo que algum deles não tenha um proprietario correspondente (As colunas do proprietario apareceram como NULL)


--JOIN	        O que retorna?

--INNER JOIN    Apenas correspondências
--LEFT JOIN	    Todos da esquerda + correspondências da direita
--RIGHT JOIN	Todos da direita + correspondências da esquerda

-- ** Selecionando colunas específicas :
SELECT
    proprietario.nome,
    veiculos.marca,
    veiculos.modelo,
    veiculos.ano
FROM proprietario
INNER JOIN veiculos
ON proprietario.id = veiculos.proprietario_id;

-- Também pode ser usado apelido :
SELECT
    p.nome,
    v.marca,
    v.modelo
FROM proprietario AS p
INNER JOIN veiculos AS v
ON p.id = v.proprietario_id;