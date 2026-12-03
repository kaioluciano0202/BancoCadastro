-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 03/12/2026 às 01:36
-- Versão do servidor: 10.4.28-MariaDB
-- Versão do PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `bd_cadastro`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_cliente`
--

CREATE TABLE `tb_cliente` (
  `id_cliente` int(11) NOT NULL,
  `Nome` varchar(50) NOT NULL,
  `Idade` int(3) NOT NULL,
  `Genero` varchar(20) NOT NULL,
  `Endereco` varchar(100) NOT NULL,
  `Cep` varchar(10) NOT NULL,
  `Bairro` varchar(100) NOT NULL,
  `Celular` varchar(16) NOT NULL,
  `Estado` varchar(50) NOT NULL,
  `Rg` varchar(12) NOT NULL,
  `Cpf` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_cliente`
--

INSERT INTO `tb_cliente` (`id_cliente`, `Nome`, `Idade`, `Genero`, `Endereco`, `Cep`, `Bairro`, `Celular`, `Estado`, `Rg`, `Cpf`) VALUES
(1, 'Kaio Luciano Crispim', 17, 'H', 'Rua Antônio do Reia Crispim, 42', '08490-660', 'Vila Paulista 2', '(11) 97756-0134', 'Solteiro', '00.000.000-0', '544.786.928-58'),
(8, 'Eliana Ribeiro', 21, 'F', 'Avenida Brasil, 1500', '03600-010', 'Penha', '(11) 99700-9104', 'Solteira', '48.993.520-5', '897.031.563-21'),
(10, 'Miguel Silva', 30, 'M', 'Avenida Brasil, 1500', '08200-130', 'Itaquera', '(11) 98161-8302', 'Casado', '48-993.520-5', '118.140.116-09'),
(12, 'Robson Tomaz', 25, 'M', 'Trav. Esperança, 700', '03600-020', 'Penha', '(11) 97003-7631', 'Solteiro', '41.526.925-8', '107.938.036-16'),
(14, 'Sidney Sheldon', 40, 'M', 'Rua Santa Efigênia, 21', '01000-250', 'Sé', '(11) 96155-6236', 'Casado', '32.294.863-0', '114.340.396-76'),
(16, 'Maria Rodrigues', 50, 'F', 'Avenida Iguaçi, 3478', '08100-500', 'Itaim Paulista', '(11) 92134-9876', 'Casada', '34.749.966-1', '340.211.298-12'),
(18, 'Victor Melo', 20, 'M', 'Avenida Marechal Tito, 1200', '08000-200', 'São Miguel', '(11) 98765-5432', 'Solteiro', '32.566.578-3', '6438.587.061-10'),
(20, 'Anderson Simas', 35, 'M', 'Rua Iguape Fonseca, 90', '05400-001', 'Pinheiros', '(11) 91980-1221', 'Solteiro', '26.366.228-7', '942.643.468-80');

-- --------------------------------------------------------

--
-- Estrutura para tabela `td_fornecedores`
--

CREATE TABLE `td_fornecedores` (
  `Id_Fornecedor` int(11) NOT NULL,
  `Nome_Empresa` varchar(100) NOT NULL,
  `Tipo_Fornecedor` varchar(100) NOT NULL,
  `Nome_Representante` varchar(100) NOT NULL,
  `Cargo_do_Representante` varchar(100) NOT NULL,
  `Celular_do_Representante` varchar(14) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `tb_cliente`
--
ALTER TABLE `tb_cliente`
  ADD PRIMARY KEY (`id_cliente`),
  ADD UNIQUE KEY `Rg` (`Rg`),
  ADD UNIQUE KEY `Cpf` (`Cpf`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `tb_cliente`
--
ALTER TABLE `tb_cliente`
  MODIFY `id_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
