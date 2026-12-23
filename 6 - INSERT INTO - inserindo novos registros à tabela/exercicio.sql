
INSERT INTO proprietario (nome, email, telefone)
VALUES 
('Marcela', 'marcela@hotmail.com', '2254654654'),
('Geovane', 'geovane@gmail.com', '224564564'),
('Pedro', 'pedro@gmail.com', '2245648998');

INSERT INTO veiculos (marca, modelo, ano, km, cor, proprietario_id)
VALUES
('Toyota', 'Corola', 2019, 124568, 'Branco', 2),
('Chevrolet', 'Tracker', 2021, 102365, 'Prata', 3),
('Mitsubish', 'Pajero TR4', 2013, 265487, 'Prata', 5);

SELECT * FROM proprietario;

SELECT * FROM veiculos;