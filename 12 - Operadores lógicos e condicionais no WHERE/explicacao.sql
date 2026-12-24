-- AND :
-- Todas as condições precisam ser verdadeiras
-- Permite combinar duas ou mais condições 

SELECT *
FROM veiculos
WHERE marca = 'Toyota'
AND ano >= 2015;

-- Se apenas umas das condições forem verdadeiras o registro não será exibido 

-- OR :
-- Pelo menos uma condição precisa ser verdadeira
-- Permite retornar registros quando uma ou outra condição for atendida

SELECT *
FROM veiculos
WHERE marca = 'Toyota'
OR marca = 'Hyundai';
 
-- Nesse caso será exibido veiculos toyota ou hyundai 

-- LIKE :
-- Buscar padrões de texto
-- Permite pesquisar informações utilizando pradrões

-- Trabalha com dois caracteres especiais 
-- % representa zero ou mais caracteres
-- _ representa exatamente um caractere

SELECT *
FROM veiculos
WHERE modelo LIKE 'Fro%'; -- Busca oq começar com essa palavra 

SELECT *
FROM veiculos
WHERE modelo LIKE '%s'; -- Busca oq terminar dessa forma 

SELECT *
FROM veiculos
WHERE modelo LIKE '%a%'; -- Busca oq tiver esses caracteres em algum lugar da coluna modelo, em qualquer posição 

SELECT *
FROM veiculos
WHERE modelo LIKE 'Fronti_r';

-- BETWEEN : 
-- Filtrar intervalos
-- Permite buscar valores dentro de um intervalo

SELECT * 
FROM veiculos
WHERE ano BETWEEN 2020 AND 2024; -- retornará veiculos frabricados entre 2020 e 2024 (os dois extremos são incluidos 2020 e 2024)

SELECT *
FROM veiculos
WHERE valor BETWEEN 50000 and 100000; -- Buscará veiculos de valor entre 50 mil e 100 mil reais

-- IN :
-- Filtrar utilizando uma lista de valores 
-- Permite verificar se determinado campo corresponde a algum dos valores informados 

SELECT *
FROM veiculos
WHERE marca IN ('Toyota', 'Nissan', 'Hyundai'); -- O resultado será o mesmo do q se tivesse usado OR porem de uma forma mais simples de ser escrita 

-- Combinando operadores :

SELECT *
FROM veiculos
WHERE marca IN ('Toyota', 'Hyundai')
AND ano BETWEEN 2013 AND 2022
AND km >= 150000;

-- O registro precisa atender a todas as condições 

-- Quando utilizamos AND e OR juntos o mysql executa primeiro o AND

SELECT * 
FROM veiculos
WHERE (marca = 'Toyota' or marca = 'Hyundai')
AND ano <= 2020;

