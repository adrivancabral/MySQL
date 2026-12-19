
-- ** 1 **  - VARCHAR (Textos de tamanho variável):
-- É utlizado para armazenar textos de tamanho variável.

CREATE TABLE veiculos (
    marca VARCHAR(50), -- O numero entre parênteses representa a quantidade máxima de caracteres permitida (Ele não armazena o espaço de 50 caracteres, só armazena o texto conforme o seu tamanho).
    modelo VARCHAR(100),
    placa VARCHAR(10)
);

-- Quando utilizar? 
-- Utilizar para textos relativamente curtos e com tamanho variável.

-- __________________________________________________________________________________________________________________________________________________________________

-- ** 2 ** - INT (Números inteiros):
-- É utilizado para armazenar numeros inteiros, positivos, negativos ou zero.

CREATE TABLE veiculos (
    id INT, 
    ano INT,
    quilometragem INT
);

-- Quando utilizar?
-- Quando precisamos armazenar números inteiros sem casas decimais.

-- __________________________________________________________________________________________________________________________________________________________________


-- ** 3 ** DECIMAL (Números com casas decimais):
-- É utilizado para armazenar números inteiros com casas decimais com precisão exata dentro dos limites definidos.

CREATE TABLE produtos (
    id INT,
    nome VARCHAR(100),
    preco DECIMAL(10,2) -- 10 = número máximo de digitos. 2 = quantos digitos ficam depois da "virgula"(no sql é ponto).
);

INSERT INTO produtos (id, nome, preco)
VALUES (1, 'Notebook', 3500.90);

-- Por que não utilizar FLOAT?
-- Porque FLOAT utiliza representação aproximada de números, o DECIMAL trabalha com precisão, ideal para valores financeiros.


-- __________________________________________________________________________________________________________________________________________________________________

-- ** 4 ** - DATE (Datas):
-- É utilizado para armazenar datas sem informações de horário. 
-- AAAA-MM-DD

CREATE TABLE funcionarios (
    id INT,
    nome VARCHAR(100),
    data_nascimento DATE
);

-- Para inserir informações 

INSERT INTO funcinarios (id, nome, data_nascimento)
VALUES (1, 'Carlos', '1996-08-15'); -- 15 de agosto de 1996 Formato norte americano.

-- Quando utilizar DATE? 
-- Quando precisamos armazenar somente uma data.

-- __________________________________________________________________________________________________________________________________________________________________

-- ** 5 ** - DATETIME (Data e horário)
-- É utilizado quando é preciso armazenar uma data e um horario também.
-- AAAA-MM-DD HH:MM:SS

CREATE TABLE pedidos (
    id INT,
    descricao VARCHAR(100),
    data_pedido DATETIME
);

INSERT INTO pedidos (id, descricao, data_pedido)
VALUES (1, 'Compra de notebook', '2026-12-19 14:30:00' );

-- Não converte o horário conforme o fuso horario da conexão.

-- __________________________________________________________________________________________________________________________________________________________________

-- ** 6 ** - TEXT (Textos longos):
-- É utilizado para armazenar textos maiores

CREATE TABLE produtos (
    id INT,
    nome VARCHAR(100),
    descricao TEXT
);

INSERT INTO produtos (id, nome, descricao)
VALUES (
    1, 'Notebook', 'Notebook com processador Intel Core i7, 16 GB de RAM, SSD de 512 GB e tela de 15 polegadas.'
)

-- Utilizar quando o conteudo for maior do que o normalmente armazenado em um VARCHAR.