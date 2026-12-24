-- NULL no MySQL : 
-- Representa a ausência de um valor ou uma informação desconhecida

-- IS NULL : 
-- É utilizado para encontrar registros cujas colunas não possuem valor
INSERT INTO proprietario (nome, email)
VALUES ('Carlos', 'carlos@gmail.com');

SELECT * 
FROM proprietario
WHERE telefone IS NULL; -- Retornará somente os proprietarios sem numero de telefone cadastrado 

-- IS NOT NULL :
-- Utilizado para encontrar registros que possuem algum valor naquela coluna

SELECT * 
FROM proprietario
WHERE telefone IS NOT NULL; -- Retornará somente os proprietarios que tenham um número de telefone cadastrado



