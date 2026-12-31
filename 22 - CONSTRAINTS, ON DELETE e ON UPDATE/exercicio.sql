
SHOW CREATE TABLE proprietario;

SHOW CREATE TABLE veiculos;

ALTER TABLE proprietario
MODIFY nome VARCHAR(100) NOT NULL;

ALTER TABLE proprietario
MODIFY telefone VARCHAR(20) UNIQUE;

ALTER TABLE proprietario
MODIFY email VARCHAR(100) NOT NULL;

ALTER TABLE proprietario
MODIFY telefone VARCHAR(20) NOT NULL,
MODIFY sobrenome VARCHAR(200) NOT NULL;

SELECT *
FROM proprietario;
UPDATE proprietario
set telefone = '22999454541'
WHERE id = 9;

UPDATE proprietario
set sobrenome = 'Dias'
where id = 6;

UPDATE proprietario
SET sobrenome = 'Carvalho'
WHERE id = 8;

UPDATE proprietario
SET sobrenome = 'Pinto'
WHERE id = 9;

ALTER TABLE veiculos
MODIFY marca VARCHAR(50) NOT NULL,
MODIFY modelo VARCHAR(100) NOT NULL,
MODIFY ano int NOT NULL,
MODIFY km int NOT NULL,
MODIFY cor VARCHAR(50) NOT NULL,
MODIFY proprietario_id int NOT NULL;

ALTER Table veiculos
ADD constraint chk_km
check (km >= 0);

ALTER TABLE veiculos
ADD constraint chk_ano
check (ano >= 1886);

ALTER table veiculos
DROP FOREIGN key fk_proprietario;

SELECT *
FROM veiculos;

ALTER TABLE veiculos
ADD constraint fk_proprietario
FOREIGN KEY (proprietario_id)
REFERENCES proprietario(id)
on delete SET NULL
on update CASCADE;

ALTER TABLE veiculos
MODIFY proprietario_id INT NULL;

DELETE FROM proprietario
WHERE id = 2;

SELECT *
FROM veiculos;

UPDATE proprietario
set id = 12
WHERE id = 1;