
-- UPDATE :
-- É o comando SQL utilizado para alterar informações de registros existentes em uma tabela

SELECT * FROM proprietario;

UPDATE proprietario -- indica que queremos atualizar registros.
SET email = "marcela01@hotmail.com" -- indica qual coluna receberá o novo valor
WHERE id = 6; -- determina quais registros serão atualizados.

-- Utilizar o where é super importante para evitar que todos os registros email recebam a nova informação, sempre utilizar um SELECT antes : 
SELECT email 
FROM proprietario 
WHERE id = 6;

-- Atualizando mais de uma coluna : 
UPDATE proprietario
SET nome = 'Maria Silva',
    telefone = '22898998989'
WHERE id = 1;

