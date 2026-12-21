CREATE TABLE propietarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    email VARCHAR(100),
    telefone VARCHAR(15)
);

CREATE TABLE veiculos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    marca VARCHAR(100),
    modelo VARCHAR(50),
    ano_fabricacao INT,
    placa VARCHAR(10),
    quilometragem INT,
    valor DECIMAL(10,2),
    data_cadastro DATE,
    descricao TEXT,
    propietario_id INT,
    FOREIGN KEY (propietario_id)
    REFERENCES propietarios(id)
);

INSERT INTO propietarios (nome, email, telefone)
VALUES ('Adrivan', 'adrivan@gmail.com', '22999547895');

INSERT INTO veiculos (marca, modelo, ano_fabricacao, placa, quilometragem, valor, data_cadastro, descricao, propietario_id)
VALUES ('Hyundai', 'HB20s', 2014, 'APQ-2530', 189456, 50000, '2026-12-21', 'Carro muito bom', 1);

SELECT * FROM veiculos;