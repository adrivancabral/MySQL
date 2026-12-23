
-- INSERT INTO -

-- É um comando SQL utilizado para adicionar novos registros em uma tabela existente.

INSERT INTO proprietario (nome, email, telefone)
VALUES ('João', 'joao@gmail.com', '2289874562');

SELECT * FROM proprietario;

-- Estrutura do INSERT INTO - 

-- INSERT INTO - Indica que vamos inserir um registro
-- proprietario - nomde da tabela que receberá os dados
-- (nome, email, telefno) - colunas que receberão os valores
-- VALUES - Indica os valores que serão inseridos
-- ('João', 'joao@gmail.com', '2289874562') - Valores correspondentes às colunas.

-- Quando a coluna prossui a propriedade AUTO_INCREMENT no id ele não precisa ser declarado

-- Inserindo vários registros de uma vez - 

INSERT INTO proprietario (nome, email, telefone)
VALUES 
('Ana', 'ana@gmail.com', '2278787454'),
('Roberto', 'roberto@gmail.com', '2289756465'),
('Fernanda', 'fernanda@gmail.com', '22786465489');

-- Inserindo registros em tabelas relacionadas -

INSERT INTO veiculos (marca, modelo, ano, km, cor, proprietario_id)
VALUES ('Nissan', 'Frontier', 2015, 229521, 'Vermelho', 4);

SELECT * FROM veiculos;