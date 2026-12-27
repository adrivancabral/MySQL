
-- Funções de agregação : São funções que realizam cálculos sobre um conjunto de registros e retornam um resultado

-- COUNT() - Contar registros :

SELECT COUNT(*) -- Conta todas as linhas da tabela 
FROM veiculos;

SELECT COUNT(marca) -- Dessa forma ele mostra quantas linhas tem um valor não nulo na coluna marca
FROM veiculos;

-- SUM() - Somar :
-- Calcula a soma dos valores de uma coluna numérica

SELECT SUM(km)  -- Soma a quilometragem de todos os carros cadastrados
FROM veiculos;

-- AVG() - Calcular a média :
-- Calcula a média aritmética dos valores de uma coluna numérica

SELECT AVG(km)
FROM veiculos;

-- MAX() e MIN() - Maior e menor valor :
-- Identificam os extremos da coluna 

SELECT MAX(ano)
FROM veiculos;

SELECT MIN(ano)
FROM veiculos;

-- GROUP BY - Agrupar registros :

SELECT marca, COUNT(*)
FROM veiculos
GROUP BY marca; -- Mostra quantos veiculos de cada marca estao cadastrados

-- Descobrir a quilometragem média de cada marca 
SELECT marca, AVG(km)
FROM veiculos
GROUP BY marca;

-- Descobrir o veiculo com maior ano de fabricação de cada marca

SELECT marca, MAX(ano)
FROM veiculos
GROUP BY marca;

