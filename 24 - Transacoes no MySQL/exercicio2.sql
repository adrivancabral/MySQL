START TRANSACTION;
UPDATE veiculos
SET km = 85546
WHERE id = 7;

UPDATE veiculos
set cor = 'Cinza'
WHERE id = 7;

SELECT *
FROM veiculos
WHERE id = 7;
ROLLBACK;