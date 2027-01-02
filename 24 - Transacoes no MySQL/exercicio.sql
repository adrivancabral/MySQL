
SELECT *
FROM veiculos
WHERE id = 7;
START TRANSACTION;
UPDATE veiculos
SET km = 99245
WHERE id = 7;
UPDATE veiculos
SET cor = 'Prata'
WHERE id = 7;
COMMIT;
ROLLBACK;
