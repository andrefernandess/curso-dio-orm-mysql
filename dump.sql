-- Script dump.sql
-- Criação do banco de dados
CREATE DATABASE IF NOT EXISTS `orm.mysql`;
USE `orm.mysql`;

-- Criação da tabela clientes
CREATE TABLE IF NOT EXISTS clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL
);

-- Criação da tabela fornecedor
CREATE TABLE IF NOT EXISTS fornecedor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cnpj VARCHAR(18) UNIQUE NOT NULL,
    telefone VARCHAR(15) NOT NULL
);

-- Inserção de 10 registros na tabela clientes
INSERT INTO clientes (nome, cpf) VALUES
('João Silva', '123.456.789-01'),
('Maria Santos', '234.567.890-12'),
('Pedro Oliveira', '345.678.901-23'),
('Ana Costa', '456.789.012-34'),
('Carlos Pereira', '567.890.123-45'),
('Juliana Rodrigues', '678.901.234-56'),
('Fernando Alves', '789.012.345-67'),
('Amanda Lima', '890.123.456-78'),
('Ricardo Souza', '901.234.567-89'),
('Patrícia Martins', '012.345.678-90');

-- Inserção de 10 registros na tabela fornecedor
INSERT INTO fornecedor (nome, cnpj, telefone) VALUES
('Tech Solutions Ltda', '12.345.678/0001-90', '(11) 9999-8888'),
('Alimentos S.A.', '23.456.789/0001-01', '(11) 7777-6666'),
('ConstruMarket', '34.567.890/0001-12', '(11) 5555-4444'),
('FarmaVida', '45.678.901/0001-23', '(11) 3333-2222'),
('AutoPeças Express', '56.789.012/0001-34', '(11) 1111-0000'),
('Moda Trend', '67.890.123/0001-45', '(21) 8888-7777'),
('EletroPlus', '78.901.234/0001-56', '(21) 6666-5555'),
('Office Supply', '89.012.345/0001-67', '(21) 4444-3333'),
('AgroFertil', '90.123.456/0001-78', '(31) 2222-1111'),
('PetLove', '01.234.567/0001-89', '(31) 9999-8888');