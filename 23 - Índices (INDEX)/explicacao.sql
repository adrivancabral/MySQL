

-- Indice - Funciona como um indice de um livro, em vez de procurar página por página, é só colsultar direto no índice para encontrar a localização

-- Criando um indice 
CREATE INDEX idx_marca
ON veiculos (marca);

-- Cosultando os indices existentes 
SHOW INDEX FROM veiculos;

-- Removendo um indice 
DROP INDEX idx_marca
ON veiculos;

-- Indices tem custo : 

-- Ocupam espaço de armazenamento.
-- Podem deixar operações de INSERT mais lentas.
-- Podem deixar operações de UPDATE e DELETE mais lentas, pois os índices também precisam ser atualizados.

-- Por isso, devemos criar índices principalmente nas colunas utilizadas frequentemente em pesquisas, filtros e relacionamentos.

-- indice composto

CREATE INDEX idx_marca_ano
on veiculos (marca, ano);

SELECT *
FROM veiculos
WHERE marca = 'Toyota'
AND ano <= 2020;
