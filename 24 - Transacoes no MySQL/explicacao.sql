
-- Transações :
-- É um conjunto de operações SQL que devem ser executadas como uma única unidade de trabalho

-- OS TRÊS COMANDOS PRINCIPAIS


-- START TRANSACTION (inicia uma transação) - 
START TRANSACTION;
-- A partir desse momento, as alterações realizadas podem ser comfirmadas ou desfeitas


-- COMMIT (Confirma as alterações realizadas na transação) - 
COMMIT;
-- Depois do commit, as alterações são persistidas no banco de dados


-- ROLLBACK (Desfaz as alterações realizadas desde o início da transação, desde que ainda não tenham sido confirmadas) - 
ROLLBACK;


-- Atualizando quilometragem e alterando cor de veiculo : 

START TRANSACTION;

UPDATE veiculos
SET km = 55012
WHERE id = 3;

UPDATE veiculos
SET cor = 'Vermelho'
WHERE id = 3;

COMMIT;

ROLLBACK;

SELECT *
FROM veiculos;

