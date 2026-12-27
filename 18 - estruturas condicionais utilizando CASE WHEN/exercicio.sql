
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