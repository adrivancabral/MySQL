
-- ** 1 - Relacionameto 1:1 (Um para um) :
-- Uma linha de uma tabela se relaciona com, no máximo, uma linha de outra tabela, e vice-versa

-- Uma pessoa possuí um passaporte, e cada passaporte pertence somente a uma única pessoa.
-- Para garantir isso no banco, a coluna pessoa_id da tabela passaporte tambpem precisa ter uma restrição unique.


-- ** 2 - Relacionamento 1:N (Um para muitos) :
-- Uma linha de uma tabela pode se relacionar com várias linhas de outra tabela, mas cada linha da segunda tabela pertence a apenas uma linha da primeira.

-- Exemplo entre proprietário e veiculo. um proprietário pode ter vários veículos porém um veículo pode ter somente um proprietário
-- A chave estrangeira proprietario_id fica na tabela veiculos, pois é o lado que pode ter vários registros


-- ** 3 - Relacionamento N:M (Muitos para muitos) :
-- Várias linhas de uma tabela podem se relacionar com várias linhas de outra tabela

-- Exemplo de Alunos e cursos. Um aluno pode participar de vários cursos e um curso pode ter vários alunos 
-- É implementado utilizando uma tablea intermediária, que possui as duas chaves estrangeiras

CREATE TABLE aluno_curso (
    aluno_id INT,
    curso_id INT,
    Foreign Key (aluno_id) REFERENCES alunos(id),
    Foreign Key (curso_id) REFERENCES cursos(id),
    PRIMARY KEY (aluno_id, curso_id)
);
-- A chave primária composta impede que a mesma associação entre aluno e curso seja cadastrada duas vezes.


-- Relacionamento	Significado	        Exemplo

-- 1:1	            Um para um	        Pessoa e passaporte
-- 1:N	            Um para muitos	    Proprietário e veículos
-- N:M	            Muitos para muitos	Alunos e cursos

