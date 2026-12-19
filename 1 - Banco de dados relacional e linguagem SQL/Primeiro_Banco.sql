CREATE DATABASE concessionaria; -- Cria um Banco de dados

USE concessionaria; -- Coloca o banco em uso

CREATE TABLE veiculos ( -- Cria uma tabela com as caracteristicas
    id INT,
    marca VARCHAR(50),
    modelo VARCHAR(50)
);

INSERT INTO veiculos (id, marca, modelo) -- Insere um item na tabela com todas as caracteristicas
VALUES (1, 'Hyundai', 'HB20');
 
SELECT * FROM veiculos; -- mostra a tabela 

UPDATE veiculos -- Muda uma caracteristica de um item ja criado na tabela 
SET modelo = 'HB20s'
WHERE id = 1;

DELETE FROM veiculos -- Deleta um item especifico da tabela
WHERE id = 1;

