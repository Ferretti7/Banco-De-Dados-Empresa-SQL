-- ============================================================
-- Desafio: Banco de dados Empresa (Funcionarios e Salarios)
-- ============================================================

-- ------------------------------------------------------------
-- 1. Criacao do banco e das tabelas
-- ------------------------------------------------------------
CREATE DATABASE Empresa;
USE Empresa;

CREATE TABLE Funcionarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(50) NOT NULL
);

CREATE TABLE Salarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    funcionario_id INT NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    data_pagamento DATE NOT NULL,
    FOREIGN KEY (funcionario_id) REFERENCES Funcionarios(id)
);

-- ------------------------------------------------------------
-- 2. INSERT: 5 funcionarios e seus salarios
-- ------------------------------------------------------------
INSERT INTO Funcionarios (nome, cargo) VALUES
    ('Bruno Silva', 'Analista'),
    ('Ana Silva', 'Analista'),
    ('Carol Souza', 'Gerente'),
    ('Douglas Souza', 'Desenvolvedor'),
    ('Marcos Oliver', 'Desenvolvedor');

INSERT INTO Salarios (funcionario_id, salario, data_pagamento) VALUES
    (1, 3500.00, '2026-11-05'),
    (2, 3800.00, '2026-11-05'),
    (3, 8500.00, '2026-11-05'),
    (4, 6000.00, '2026-11-05'),
    (5, 6500.00, '2026-11-05');

SELECT * FROM Funcionarios;
SELECT * FROM Salarios;

-- ------------------------------------------------------------
-- 3. UPDATE: atualizar o salario do Bruno Silva
-- ------------------------------------------------------------
UPDATE Salarios
SET salario = 4000.00
WHERE funcionario_id = 1;

SELECT * FROM Salarios;

-- ------------------------------------------------------------
-- 4. DELETE: excluir Marcos Oliver e o respectivo salario
-- (primeiro o salario, depois o funcionario, por causa da FK)
-- ------------------------------------------------------------
DELETE FROM Salarios WHERE funcionario_id = 5;
DELETE FROM Funcionarios WHERE id = 5;

SELECT * FROM Funcionarios;

-- ------------------------------------------------------------
-- 5. SELECT: todos os funcionarios com seus salarios
-- ------------------------------------------------------------
SELECT f.id, f.nome, f.cargo, s.salario, s.data_pagamento
FROM Funcionarios f
JOIN Salarios s ON s.funcionario_id = f.id;

-- ------------------------------------------------------------
-- 6. GROUP BY: salario medio por cargo
-- ------------------------------------------------------------
SELECT f.cargo, AVG(s.salario) AS salario_medio
FROM Funcionarios f
JOIN Salarios s ON s.funcionario_id = f.id
GROUP BY f.cargo;

-- ------------------------------------------------------------
-- 7. JOIN: nome, salario e cargo
-- ------------------------------------------------------------
SELECT f.nome, s.salario, f.cargo
FROM Funcionarios f
INNER JOIN Salarios s ON s.funcionario_id = f.id;
