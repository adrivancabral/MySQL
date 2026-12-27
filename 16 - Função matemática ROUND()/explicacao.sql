
-- ROUND() - Permite arredondar um número, definindo quantas casa decimais manter

SELECT ROUND(125.6789, 2); -- 125.68

SELECT ROUND(125.689); -- 126 - Quando omitimos o segundo parâmetro o MySQL arredonda par ao número inteiro mais próximo

-- ROUND() com outras funções

SELECT ROUND(AVG(km), 2)
FROM veiculos;

SELECT
    marca,
    ROUND(AVG(km), 2) AS km_medio
FROM veiculos
GROUP BY marca;



