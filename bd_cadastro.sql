-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 04/12/2026 às 00:32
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
(2, 'Eliana Ribeiro', 21, 'F', 'Avenida Brasil, 1500', '03600-010', 'Penha', '(11) 99700-9104', 'Solteira', '48.993.520-5', '897.031.563-21'),
(3, 'Miguel Silva', 30, 'M', 'Avenida Brasil, 1500', '08200-130', 'Itaquera', '(11) 98161-8302', 'Casado', '48-993.520-5', '118.140.116-09'),
(4, 'Robson Tomaz', 25, 'M', 'Trav. Esperança, 700', '03600-020', 'Penha', '(11) 97003-7631', 'Solteiro', '41.526.925-8', '107.938.036-16'),
(5, 'Sidney Sheldon', 40, 'M', 'Rua Santa Efigênia, 21', '01000-250', 'Sé', '(11) 96155-6236', 'Casado', '32.294.863-0', '114.340.396-76'),
(6, 'Maria Rodrigues', 50, 'F', 'Avenida Iguaçi, 3478', '08100-500', 'Itaim Paulista', '(11) 92134-9876', 'Casada', '34.749.966-1', '340.211.298-12'),
(7, 'Victor Melo', 20, 'M', 'Avenida Marechal Tito, 1200', '08000-200', 'São Miguel', '(11) 98765-5432', 'Solteiro', '32.566.578-3', '6438.587.061-10'),
(8, 'Anderson Simas', 35, 'M', 'Rua Iguape Fonseca, 90', '05400-001', 'Pinheiros', '(11) 91980-1221', 'Solteiro', '30.903.005-5', '942.643.468-80'),
(9, 'Paula França', 22, 'F', 'Avenida Santos Dumond, 137', '05000-123', 'Lapa', '(11) 94377-1313', 'Solteira', '41.884.404-5', '120.245.581-65'),
(10, 'Fátima Santos', 28, 'F', 'Rua Silvério Fontes, 44', '08000-300', 'São Miguel', '(11) 99751-1514', 'Casada', '40.956.561-1', '115.964.776-36'),
(11, 'Ana Carolina Santos', 47, 'F', 'Rua Álvaro de Mendonça, 200', '08200-170', 'Itaquera', '(11) 97618-2855', 'Casada', '41.795.250-8', '110.649.926-33'),
(12, 'Jeferson Gonçalves', 18, 'M', 'Rua Iguape Fonseca, 90', '05400-001', 'Pinheiros', '(11) 91980-1221', 'Solteiro', '26.366.228-7', '116.923.356-22');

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
-- Despejando dados para a tabela `td_fornecedores`
--

INSERT INTO `td_fornecedores` (`Id_Fornecedor`, `Nome_Empresa`, `Tipo_Fornecedor`, `Nome_Representante`, `Cargo_do_Representante`, `Celular_do_Representante`) VALUES
(1, 'Mais Água', 'Água', 'Rafael', 'Compras', '(11) 93618-285'),
(2, 'Ecolimp', 'Limpeza', 'Simone', 'Assistente', '(11) 91132-311'),
(3, 'WebTec', 'Informática', 'André', 'Analista', '(11) 98155-723'),
(4, 'Levesa', 'Água', 'Fábio', 'Gestor', '(11) 97261-230'),
(5, 'MegaMix', 'Informática', 'Marta', 'Vendas', '(11) 99400-510'),
(6, 'Barreto', 'Bebidas', 'Marcos', 'Administrador', '(11) 93003-163'),
(7, 'Futura', 'Eletrónicos', 'Paulo', 'Assistente', '(11) 92244-687'),
(8, 'MegaData', 'Informática', 'Neide', 'Compras', '(11) 96980-242'),
(9, 'Vinny', 'Doces', 'Vanessa', 'Analista', '(11) 93377-451'),
(10, 'Boi do Povo', 'Carnes', 'Gabriel', 'Gestor', '(11) 98631-293'),
(11, 'Doce Preço', 'Pães', 'Rosa', 'Vendas', '(11) 97751-751'),
(12, 'Frescarini', 'Massas', 'Ana', 'Compras', '(11) 99369-397'),
(13, 'Jandaia', 'Escritório', 'Miguel', 'Administrador', '(11) 91698-423'),
(14, 'Select', 'Descartáveis', 'Ricardo', 'Compras', '(11) 92601-957');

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
-- Índices de tabela `td_fornecedores`
--
ALTER TABLE `td_fornecedores`
  ADD PRIMARY KEY (`Id_Fornecedor`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `tb_cliente`
--
ALTER TABLE `tb_cliente`
  MODIFY `id_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT de tabela `td_fornecedores`
--
ALTER TABLE `td_fornecedores`
  MODIFY `Id_Fornecedor` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
