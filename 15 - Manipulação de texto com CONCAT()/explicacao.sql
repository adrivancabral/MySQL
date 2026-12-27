
-- CONCAT() - Permite juntar dois ou mais textos ou valores em uma única sequência de caracteres.

SELECT CONCAT(nome, ' ', sobrenome)
FROM proprietario;

-- Com várias colunas :
SELECT CONCAT(nome, ' ', sobrenome, ' - ', email, ' - ', telefone)
FROM proprietario;

-- Com textos fixos : 
SELECT CONCAT('Proprietario: ', nome)
FROM proprietario;

-- Com valores NULL basta um dos argumentos serem NULL para que o resultado seja NULL

