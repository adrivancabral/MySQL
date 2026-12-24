
INSERT INTO veiculos (marca, modelo, ano, km, cor, proprietario_id)
VALUES ('Toyota', 'Hilux', 2013, 489541, 'Prata', 9);

SELECT * FROM veiculos;

UPDATE veiculos
SET ano = 2012
WHERE id = 9;

DELETE FROM veiculos
WHERE id = 9;