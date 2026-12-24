
-- DELETE FROM : 
-- É o comando SQL utilizado para excluir registros existentes de uma tabela 

SELECT * FROM proprietario
WHERE id = 7;

DELETE FROM proprietario
WHERE id = 7;

-- DELETE FROM: indica que queremos excluir registros.
-- proprietario: tabela de onde os registros serão removidos.
-- WHERE: determina quais registros serão excluídos.
-- id = 7: identifica o registro que queremos remover.

-- Atençao : Não executar DELETE sem o WHERE, dessa forma ele excluirá todos os registros de proprietario do banco

