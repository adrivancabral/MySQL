
-- CONSTRAINTS : 
-- São restrições aplicadas às colunas ou tabelas para impedir que dados inválidos sejam inseridos ou modificados

-- Principais tipos de CONSTRAINTS : 

-- 1 - PRIMARY KEY :
-- Define a chave primária da tabela. Garante que cada registro tenha um identificador único e que esse identificador não seja NULL
CREATE TABLE veiculos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    marca VARCHAR(50),
    modelo VARCHAR(100)
);

-- 2 - FOREIGN KEY : 
-- Define uma chave estrangeira que conecta uma tabela a outra. Sua principal função é garantir integridade referencial.
CREATE TABLE veiculos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    marca VARCHAR(50),
    proprietario_id INT,
    Foreign Key (proprietario_id)
    REFERENCES proprietario(id)
);
-- Se tentar cadastrar um veículo com proprietario_id = 50, mas nçao existir um proprietario com id = 50, o MySQL impedirá a operação. (evita referências e registros inexistentes)

-- 3 - NOT NULL :
-- Impede que uma coluna receba valores NULL
CREATE TABLE produtos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL
);
-- Não impede uma string vazia ' ', ele impede um valor NULL

-- 4 - UNIQUE :
-- Impede que uma coluna tenha valores duplicados
CREATE TABLE usuarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(100) UNIQUE
);
-- Dois usuários não podem ter o mesmo e-mail


-- 5 - CHECK :
-- Define uma condição que o valor precisa respeitar
CREATE TABLE TESTE (
    id INT PRIMARY KEY AUTO_INCREMENT,
    ano INT check (ano >= 1886),
    km INT check (km >= 0)
);
-- Não aceita ano de fabricação menor que 1886 e não aceita km menor que 0

-- ON DELETE e ON UPDATE

-- ON DELETE RESTRICT - Impede a exclusão do proprietário enquanto existirem veículos relacionados a ele

-- ON DELETE CASCADE - Ao excluir o proprietário, os veículos relacionados também serão excluídos automaticamente
CREATE TABLE veiculos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    marca VARCHAR(50),
    proprietario_id INT,
    FOREIGN KEY (proprietario_id)
    REFERENCES proprietario(id)
    ON DELETE RESTRICT -- Impede de excluir um proprietário que ainda possui veículos relacionados
    ON UPDATE CASCADE -- Se o ID do proprietário foir alterado, o ID correspondente nos veículos será atualizado automaticamente
);


-- Restrição	    Comportamento

-- RESTRICT	        Impede a operação quando há registros relacionados.
-- CASCADE	        Propaga a alteração ou exclusão aos registros relacionados.
-- SET NULL	        Define a FK como NULL quando o registro referenciado é excluído ou atualizado.
-- NO ACTION	    No InnoDB, tem comportamento equivalente ao RESTRICT.

-- Para utilizar SET NULL, a coluna da chave estrangeira precisa aceitar NULL.


-- Como adicionar constraints em tabela existentes :

-- adicionar restrição UNIQUE 
ALTER TABLE proprietario
ADD constraint uk_email UNIQUE (email);

-- Para adicionar uma chave estrangeira 
ALTER TABLE veiculos
ADD constraint fk_proprietario
FOREIGN KEY (proprietario_id)
REFERENCES proprietario(id);


-- Constraint	    Função

-- PRIMARY KEY	    Identificador único e obrigatório.
-- FOREIGN KEY	    Garante referências válidas entre tabelas.
-- NOT NULL	        Impede valores NULL.
-- UNIQUE	        Impede valores duplicados.
-- CHECK	        Valida uma condição.

