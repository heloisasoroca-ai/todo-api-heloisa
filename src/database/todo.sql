-- Script do banco da API de Tarefas
-- Rode este arquivo inteiro no MySQL Workbench (raio ⚡).
-- Ele apaga e recria tudo: pode rodar de novo sempre que quiser começar do zero.

DROP DATABASE IF EXISTS todo;
CREATE DATABASE todo;
USE todo;

CREATE TABLE tarefas (
id INT AUTO_INCREMENT PRIMARY KEY,
titulo VARCHAR(100) NOT NULL,
prioridade VARCHAR(10) NOT NULL,
status VARCHAR(10) NOT NULL
);
INSERT INTO tarefas (id, titulo, prioridade, status) VALUES
(1, 'Estudar para a prova de PBE', 'alta', 'fazendo'),
(2, 'Lavar a louça', 'media', 'feita'),
(3, 'Arrumar o quarto', 'baixa', 'a fazer');

SELECT * FROM tarefas;


-- A tabela categorias vem PRIMEIRO: a tabela tarefas aponta para ela.
CREATE TABLE categorias (
id INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(50) NOT NULL
);
CREATE TABLE tarefas (
id INT AUTO_INCREMENT PRIMARY KEY,
titulo VARCHAR(100) NOT NULL,
prioridade VARCHAR(10) NOT NULL,
status VARCHAR(10) NOT NULL,
categoria_id INT,
FOREIGN KEY (categoria_id) REFERENCES categorias (id)
);
INSERT INTO categorias (id, nome) VALUES
(1, 'Escola'),
(2, 'Casa'),
(3, 'Pessoal');
INSERT INTO tarefas (id, titulo, prioridade, status, categoria_id) VALUES
('Estudar para a prova de PBE', 'alta', 'fazendo', 1),
('Lavar a louça', 'media', 'feita', 3),
('Arrumar o quarto', 'baixa', 'a_fazer', 2);