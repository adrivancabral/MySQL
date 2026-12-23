CREATE DATABASE concessionaria;

USE concessionaria;

CREATE TABLE proprietario (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome varchar(100),
    email varchar(100),
    telefone varchar(20)
);

CREATE TABLE veiculos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    marca VARCHAR(50),
    modelo VARCHAR(100),
    ano INT,
    km INT,
    cor VARCHAR(50),
    proprietario_id INT,
    FOREIGN KEY (proprietario_id)
    REFERENCES proprietario(id)
);

INSERT INTO proprietario (nome, email, telefone)
VALUES ('Maria','maria@gmail.com','22999889988');

INSERT INTO veiculos (marca, modelo, ano, km, cor, proprietario_id)
VALUES ('Hyundai', 'HB20s', 2014, 158900, 'Preto', 1);

SELECT * FROM veiculos;