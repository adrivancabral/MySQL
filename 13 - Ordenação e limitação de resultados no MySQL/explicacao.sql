
-- ORDER BY - Ordenando resultados :
-- Permite organizar os resultados de uma consulta com base em uma ou mais colunas.

SELECT *
FROM veiculos
ORDER BY ano;

-- ASC - Ordem crescente 
-- ASC = Ascending (crescente)

SELECT *
FROM veiculos
ORDER BY ano ASC;

-- Pode ser usando para numeros do menor para o maior, para textos (ordem alfabética) e datas (mais antiga para a mais recente)
-- ASC já é o padrão do ORDER BY

-- DESC - Ordem decrescente
-- DESC = Descending (decrescente)
-- inverso de ASC

SELECT *
FROM veiculos
ORDER BY ano DESC;

-- Utilizado para mostrar valores maiores primeiro, veiculos mais novos primeiro e registros mais recentes primeiro.


-- Ordenando por mais de uma coluna :

SELECT *
FROM veiculos
ORDER BY marca ASC, ano DESC;

-- Primeiro organiza pela marca em ordem alfabética e depois organiza dentro de cada marca em ordem decrescente de ano


-- LIMIT - limitando resultados :

SELECT * 
FROM veiculos
LIMIT 4;

SELECT *
FROM veiculos
ORDER BY ano DESC
LIMIT 5;

-- LIMIT com OFFSET - 
-- começar a exibição a partir de uma determinada posição 

SELECT *
FROM veiculos
LIMIT 5 OFFSET 5; -- Pula os 5 primeiros registros e mostra os 5 proximos

-- Utilizado em sistemas que possuem paginação.

