
-- ** 1 ** - PRIMARY KEY - Chave primaria :

-- É a coluna ou combinação de colunas que identifica exclusivamente cada registro de uma tabela.

CREATE TABLE veiculos (
    id INT PRIMARY KEY, -- id será o identificador único de cada veiculo.
    marca VARCHAR(50),
    modelo VARCHAR(100),
    ano_fabricacao INT
);

-- ** 2 ** - AUTO_INCREMENT - Incremento automático : 

-- Ele faz com que o MySQL gere automaticamente um número sequencial para cada novo registro.

CREATE TABLE veiculos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    marca VARCHAR(50),
    modelo VARCHAR(100),
    ano_fabricacao INT
);

INSERT INTO veiculos (marca, modelo, ano_fabricacao)
VALUES ('Hyundai', 'HB20s', 2014);

INSERT INTO veiculos (marca, modelo, ano_fabricacao)
VALUES ('Honda', 'Civic', 2020);

SELECT * FROM veiculos;

DROP TABLE veiculos;

-- ** 3 ** - FOREIGN KEY - Chave estrangeira :

-- Estabelece uma relação entre duas tabelas.

CREATE TABLE propietarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100)
);

CREATE TABLE veiculos (
    id int PRIMARY KEY AUTO_INCREMENT,
    marca VARCHAR(50),
    modelo VARCHAR(100),
    ano_fabricacao INT,
    propietario_id INT,
    FOREIGN KEY (propietario_id) 
    REFERENCES propietarios(id)
);

INSERT INTO propietarios (nome)
VALUES ('Adrivan');

INSERT INTO veiculos (marca, modelo, ano_fabricacao, propietario_id)
VALUES ('Hyundai', 'Elantra', 2018, 1);

DROP TABLE propietarios;


-- Conceito	        Função

-- PRIMARY KEY	    Identifica exclusivamente um registro.
-- AUTO_INCREMENT	Gera automaticamente valores numéricos sequenciais.
-- FOREIGN KEY	    Estabelece um relacionamento entre tabelas e ajuda a garantir a integridade dos dados.