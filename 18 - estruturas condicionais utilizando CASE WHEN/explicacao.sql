
-- Estrutura do CASE WHEN : 
SELECT
    coluna,
    CASE -- Inicia a estrutura condicional
        WHEN condicao1 THEN 'resultado1' -- define uma condição e defino um resultado caso a condição seja verdadeira
        WHEN condicao2 THEN 'resultado2'
        ELSE 'outro resultado' -- define o resultado caso nenhuma condição anterior seja verdadeira
    END AS classificacao -- encerra o CASE e define o nome da coluna resultante 
FROM tabelas; 

SELECT
    marca,
    modelo,
    ano,
    CASE 
        WHEN ano >= 2020 THEN 'Novo'
        WHEN ano >= 2015 THEN 'Seminovo' 
        ELSE 'Antigo'
    END AS classificacao
FROM veiculos;

-- Mais condições 

-- =
-- >
-- <
-- >=
-- <=
-- BETWEEN
-- AND
-- OR

SELECT
    modelo,
    km,
    CASE 
        WHEN km < 30000 THEN 'Baixa quilometragem'
        WHEN km BETWEEN 30000 AND 100000 THEN 'Quilometragem intermediária'
        ELSE 'Alta quilometragem'
    END AS situacao
FROM veiculos;

