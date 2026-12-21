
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