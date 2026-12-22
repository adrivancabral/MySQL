
-- DDL : Data Difinition Language (Linguagem de Definição de Dados)
-- É um conjunto de comandos SQL utilizado para definir e modificar a estrutura de um banco de dados.

-- CREATE DATABASE - Criando um banco de dados

CREATE DATABASE concessionaria; -- Cria um banco chamado concessionaria

USE concessionaria; -- Seleciona o banco de dados concessionaria, a partir daí pode ser executado comandos dentro do banco.

CREATE DATABASE IF NOT EXISTS concessionaria; -- Dessa forma ele verifica se o banco já existe antes de executar o comando.COMMENT

SELECT DATABASE(); -- Mostra qual banco de dados está selecionado.

-- CREATE TABLE - Criando tabelas

CREATE TABLE nome_da_tabela (
    coluna1 Tipo_de_dado,
    coluna2 Tipo_de_dado,
    coluna3 Tipo_de_dado
);

CREATE TABLE veiculos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    marca VARCHAR(50),
    modelo VARCHAR(100),
    ano INT,
    placa VARCHAR(10),
    valor DECIMAL(10,2)
);

SHOW TABLES; -- Exibe as tabelas existentes

DESCRIBE veiculos; -- Visualiza a estrutura de uma tabela

DESC veiculos; -- Tambem visualiza a estrutura de uma tabela

-- DROP - Excluindo bancos e tabelas :

DROP TABLE veiculos; -- Exclui a tabela veiculos e todos os registros que estavam armazenados nela

DROP DATABASE concessionaria; -- Exclui todo os banco de dados, incluindo tabelas e dados armazenados nelas

DROP TABLE IF EXISTS veiculos; -- Dessa forma se a tabela não existir, o MySQL não apresentará erro.

-- ALTER TABLE - Modificando tabelas : 

ALTER TABLE veiculos  -- Adiciona uma coluna a uma tabela já existente.
ADD cor VARCHAR(30);

ALTER TABLE veiculos -- Modifica uma coluna da tabela.
MODIFY marca VARCHAR(100);

ALTER TABLE veiculos -- Modifica o nome de uma coluna preservando os seus dados.
RENAME COLUMN ano to ano_fabricacao;

ALTER TABLE veiculos -- Exclui uma coluna e também os dados armazenados nela 
DROP COLUMN cor;



--  Comando	            Finalidade

--  CREATE DATABASE	    Criar banco de dados
--  USE	                Selecionar banco
--  CREATE TABLE	    Criar tabela
--  SHOW TABLES	        Listar tabelas
--  DESCRIBE	        Visualizar estrutura
--  DROP DATABASE	    Excluir banco
--  DROP TABLE      	Excluir tabela
--  ALTER TABLE	        Modificar tabela
--  ADD	                Adicionar coluna
--  MODIFY	            Modificar coluna
--  RENAME COLUMN	    Renomear coluna
--  DROP COLUMN	        Excluir coluna