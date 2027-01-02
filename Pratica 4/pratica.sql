CREATE DATABASE motoclube;
USE motoclube;
CREATE TABLE membros (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    sobrenome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefone VARCHAR(50) UNIQUE NOT NULL
);
CREATE TABLE motocicletas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(100) NOT NULL,
    cor VARCHAR(50) NOT NULL,
    ano INT NOT NULL,
    membros_id INT NOT NULL,
    Foreign Key (membros_id) 
    REFERENCES membros(id)
);
INSERT INTO membros (nome, sobrenome, email, telefone) VALUES 
('Ricardo', 'Marquês', 'ricardo@gmail.com', '2245465456'),
('Osvaldo', 'Carvalho', 'osvaldo@gmail.com', '228989998'),
('Marcos', 'Silva', 'marcos@gmail.com', '2254654566'),
('Paulo', 'Azevedo', 'paulo@gmail.com', '2241111126'),
('Jorge', 'Pires', 'jorge@gmail.com', '2299888846');

INSERT INTO membros (nome, sobrenome, email, telefone)
VALUES ('Jose', 'Pedrosa', 'jose@gmail.com', '229887945664' );

SELECT *
FROM membros;
INSERT INTO motocicletas (marca, modelo, cor, ano, membros_id) VALUES
('Harley-Davidson', 'Iron 883', 'Preto Fosco', 2021, 4),
('Honda', 'CB 500X', 'Vermelho', 2023, 2),
('Triumph', 'Bonneville T120', 'Azul e Prata', 2022, 1),
('Yamaha', 'MT-07', 'Cinza', 2024, 3),
('Royal Enfield', 'Meteor 350', 'Amarelo', 2023, 5);
INSERT INTO motocicletas (marca, modelo, cor, ano, membros_id) VALUES
('Kawasaki', 'Vulcan S', 'Verde e Preto', 2024, 1);
SELECT *
FROM motocicletas;
SELECT CONCAT(marca, '  ', modelo, ' - ',nome, ' ', sobrenome, ' - ', email, ' / ', telefone)
FROM motocicletas AS mo
INNER JOIN membros AS me
ON mo.membros_id = me.id;

SELECT *
FROM motocicletas
WHERE membros_id = 3;

SELECT *
FROM membros
WHERE id IN (
    SELECT membros_id
    FROM motocicletas
);
SELECT CONCAT(nome, ' ', sobrenome)
FROM membros;

SELECT membros_id, COUNT(*)
FROM motocicletas
GROUP BY membros_id;

SELECT CONCAT(nome, ' ', sobrenome, ' - ', marca, ' ', modelo, ' / ', ano, ' ', cor)
FROM membros AS me
INNER JOIN motocicletas AS mo
ON mo.membros_id = me.id
ORDER BY mo.ano DESC;
SELECT 
    me.nome,
    me.sobrenome,
    mo.marca,
    mo.modelo
FROM membros AS me
LEFT JOIN motocicletas AS mo
ON me.id = mo.membros_id;
SELECT
    me.id,
    me.nome,
    me.sobrenome,
    COUNT(mo.id) AS quantidade_motocicletas
FROM membros AS me
LEFT JOIN motocicletas AS mo
ON me.id = mo.membros_id
GROUP BY me.id, me.nome, me.sobrenome;