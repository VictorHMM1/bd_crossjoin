create database restaurante;

use restaurante;

CREATE TABLE Pratos (
    id_prato INT AUTO_INCREMENT PRIMARY KEY,
    nome_prato VARCHAR(100) NOT NULL,
    categoria VARCHAR(50),
    preco DECIMAL(10,2)
);

CREATE TABLE Bebidas (
    id_bebida INT AUTO_INCREMENT PRIMARY KEY,
    nome_bebida VARCHAR(100) NOT NULL,
    tipo VARCHAR(50),
    preco DECIMAL(10,2)
);

CREATE TABLE Garcons (
    id_garcom INT AUTO_INCREMENT PRIMARY KEY,
    nome_garcom VARCHAR(100) NOT NULL,
    turno VARCHAR(50)
);

CREATE TABLE Turnos (
    id_turno INT AUTO_INCREMENT PRIMARY KEY,
    periodo VARCHAR(50) NOT NULL
);

INSERT INTO Pratos (nome_prato, categoria, preco) VALUES
('Lasanha Bolonhesa', 'Massas', 32.90),
('Risoto de Frango', 'Risotos', 28.50),
('Salada Caesar', 'Saladas', 24.00),
('Filé à Parmegiana', 'Carnes', 35.00);

INSERT INTO Bebidas (nome_bebida, tipo, preco) VALUES
('Suco Natural', 'Sem Álcool', 8.50),
('Refrigerante', 'Sem Álcool', 6.00),
('Vinho Tinto', 'Alcoólica', 59.90),
('Cerveja Artesanal', 'Alcoólica', 18.00);

INSERT INTO Garcons (nome_garcom, turno) VALUES
('Marcos', 'Manhã'),
('Juliana', 'Tarde'),
('Roberto', 'Noite'),
('Fernanda', 'Tarde');

INSERT INTO Turnos (periodo) VALUES
('Manhã'),
('Tarde'),
('Noite');

SELECT * FROM Pratos;
SELECT * FROM Bebidas;
SELECT * FROM Garcons;
SELECT * FROM Turnos;

select * from Pratos cross join Bebidas;
select * from Gracons cross join Turnos;
select * from Pratos cross join Bebidas, Garcons;

select * from Pratos cross join Bebidas;

-- (1) Criar consultas CROSS JOIN entre:
--     • Pratos e Bebidas
--     • Garcons e Turnos
--     • Outras combinações criativas (ex: Pratos, Bebidas e Garcons)
-- (2) Salvar o banco com o nome:
--     restaurante_crossjoin_nomeDaEquipe.sql
-- (3) Gerar um documento com as respostas teóricas solicitadas.