
-- DISTINCT : 
-- É utilizado junto ao select para retornar apenas resultados difrerentes, eliminando as duplicidades da consulta

SELECT * FROM veiculos;

INSERT INTO veiculos (marca, modelo, ano, km, cor, proprietario_id)
VALUES ('Hyundai', 'Elantra', 2018, 98456, 'Prata', 8);

SELECT marca
FROM veiculos

SELECT DISTINCT marca
FROM veiculos; -- Dessa forma o MySQL só retorna valores diferentes, toda informaçao que for repetida só é exibida uma vez e não a quantidade de vezes que ela existe no banco 

INSERT INTO veiculos (marca, modelo, ano, km, cor, proprietario_id)
VALUES ('Hyundai', 'HB20s', 2015, 198456, 'Preto', 6);

SELECT DISTINCT marca, modelo
FROM veiculos; -- Nesse caso a marca e o modelo precisam ser duplicados ao mesmo tempo para ele deixar de mostrar, como a marca é a mesma mas o modelo é diferente ele acaba exibido os dois.

