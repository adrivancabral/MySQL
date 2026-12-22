CREATE DATABASE concessionaria;

USE concessionaria;

CREATE TABLE veiculos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    marca VARCHAR(50),
    modelo VARCHAR(100),
    ano_fabricacao INT,
    valor DECIMAL(10,2)
);
ALTER TABLE veiculos
ADD cor VARCHAR(30);

ALTER TABLE veiculos
MODIFY marca VARCHAR(100);