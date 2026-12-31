
CREATE INDEX idx_marca
ON veiculos (marca);

SHOW INDEX FROM veiculos;

SELECT * 
FROM veiculos
WHERE marca = 'Toyota';

CREATE INDEX idx_marca_ano
ON veiculos (marca, ano);

EXPLAIN
SELECT *
FROM veiculos
WHERE marca = 'Toyota';

EXPLAIN
SELECT * 
FROM veiculos
WHERE marca = 'Toyota'
AND ano <= 2020;

EXPLAIN
SELECT *
FROM veiculos
WHERE ano <= 2020;

DROP INDEX idx_marca
ON veiculos;