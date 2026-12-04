-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: db_techmart
-- ------------------------------------------------------
-- Server version	8.0.45

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `tb_categoria`
--

DROP TABLE IF EXISTS `tb_categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_categoria` (
  `id_categoria` int NOT NULL AUTO_INCREMENT,
  `nome_categoria` varchar(50) NOT NULL,
  PRIMARY KEY (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_categoria`
--

LOCK TABLES `tb_categoria` WRITE;
/*!40000 ALTER TABLE `tb_categoria` DISABLE KEYS */;
INSERT INTO `tb_categoria` VALUES (1,'Hardware & Notebooks'),(2,'Periféricos & Acessórios'),(3,'Redes & Servidores'),(4,'Mobiliário Corporativo'),(5,'Eletrônicos'),(6,'Periféricos'),(7,'Eletrônicos'),(8,'Periféricos');
/*!40000 ALTER TABLE `tb_categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_clientes`
--

DROP TABLE IF EXISTS `tb_clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_clientes` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `nome_cliente` varchar(100) NOT NULL,
  `documento_cliente` varchar(20) DEFAULT NULL,
  `tipo_pessoa` enum('PF','PJ') NOT NULL,
  `cidade` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=109 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_clientes`
--

LOCK TABLES `tb_clientes` WRITE;
/*!40000 ALTER TABLE `tb_clientes` DISABLE KEYS */;
INSERT INTO `tb_clientes` VALUES (101,'Alpha Tech Solutions SA','11.222.333/0001-01','PJ','São Paulo',NULL),(102,'Ana Beatriz Nogueira','123.456.789-00','PF','São Paulo',NULL),(103,'Carlos Eduardo Lopes','234.567.890-11','PF','Rio de Janeiro',NULL),(104,'SulVarejo Comércio LTDA','44.555.666/0001-99','PJ','Curitiba',NULL),(105,'Fernanda Vasconcelos','345.678.901-22','PF','Belo Horizonte',NULL),(106,'Nordeste Digital ME','77.888.999/0001-55','PJ','Recife',NULL),(107,'Ana Silva',NULL,'PF',NULL,'ana@email.com'),(108,'Carlos Souza',NULL,'PF',NULL,'carlos@email.com');
/*!40000 ALTER TABLE `tb_clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_colaboradores`
--

DROP TABLE IF EXISTS `tb_colaboradores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_colaboradores` (
  `id_colaborador` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `email_corporativo` varchar(150) NOT NULL,
  `cargo` varchar(50) DEFAULT NULL,
  `salario` decimal(10,2) DEFAULT NULL,
  `id_supervisor` int DEFAULT NULL,
  `id_filial` int DEFAULT NULL,
  `id_departamento` int DEFAULT NULL,
  PRIMARY KEY (`id_colaborador`),
  UNIQUE KEY `email_corporativo` (`email_corporativo`),
  KEY `id_supervisor` (`id_supervisor`),
  KEY `id_filial` (`id_filial`),
  KEY `id_departamento` (`id_departamento`),
  CONSTRAINT `tb_colaboradores_ibfk_1` FOREIGN KEY (`id_supervisor`) REFERENCES `tb_colaboradores` (`id_colaborador`),
  CONSTRAINT `tb_colaboradores_ibfk_2` FOREIGN KEY (`id_filial`) REFERENCES `tb_filial` (`id_filial`),
  CONSTRAINT `tb_colaboradores_ibfk_3` FOREIGN KEY (`id_departamento`) REFERENCES `tb_departamentos` (`id_departamento`),
  CONSTRAINT `tb_colaboradores_chk_1` CHECK ((`salario` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_colaboradores`
--

LOCK TABLES `tb_colaboradores` WRITE;
/*!40000 ALTER TABLE `tb_colaboradores` DISABLE KEYS */;
INSERT INTO `tb_colaboradores` VALUES (1,'Fernando Silva','fernando@techmart.com','Diretor Geral',12000.00,NULL,10,2),(2,'Roberto Costa','roberto@techmart.com','Líder de TI',8500.00,1,10,1),(3,'Mariana Souza','mariana@techmart.com','Analista de Sistemas',5800.00,2,10,1),(4,'Lucas Oliveira','lucas@techmart.com','Executivo de Vendas',4200.00,1,10,2),(5,'Camilla Rocha','camilla@techmart.com','Gerente Regional',9000.00,1,20,2),(6,'Gabriel Santos','gabriel@techmart.com','Vendedor Pleno',3400.00,5,20,2),(7,'Patricia Melo','patricia@techmart.com','Analista de RH',4600.00,5,30,3),(8,'Diego Ferreira','diego@techmart.com','Trainee Corporativo',2100.00,3,40,NULL);
/*!40000 ALTER TABLE `tb_colaboradores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_departamentos`
--

DROP TABLE IF EXISTS `tb_departamentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_departamentos` (
  `id_departamento` int NOT NULL AUTO_INCREMENT,
  `nome_departamento` varchar(80) NOT NULL,
  PRIMARY KEY (`id_departamento`),
  UNIQUE KEY `nome_departamento` (`nome_departamento`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_departamentos`
--

LOCK TABLES `tb_departamentos` WRITE;
/*!40000 ALTER TABLE `tb_departamentos` DISABLE KEYS */;
INSERT INTO `tb_departamentos` VALUES (2,'Comercial & Vendas'),(4,'Logística & Suprimentos'),(3,'Recursos Humanos'),(1,'TI & Inovação');
/*!40000 ALTER TABLE `tb_departamentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_filial`
--

DROP TABLE IF EXISTS `tb_filial`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_filial` (
  `id_filial` int NOT NULL AUTO_INCREMENT,
  `nome_fllial` varchar(100) DEFAULT NULL,
  `cidade` varchar(100) DEFAULT NULL,
  `id_regiao` int DEFAULT NULL,
  PRIMARY KEY (`id_filial`),
  KEY `id_regiao` (`id_regiao`),
  CONSTRAINT `tb_filial_ibfk_1` FOREIGN KEY (`id_regiao`) REFERENCES `tb_regiao` (`id_regiao`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_filial`
--

LOCK TABLES `tb_filial` WRITE;
/*!40000 ALTER TABLE `tb_filial` DISABLE KEYS */;
INSERT INTO `tb_filial` VALUES (10,'TechMart SP Paulista','São Paulo',1),(20,'TechMart RJ Copacabana','Rio de Janeiro',1),(30,'TechMart PR Curitiba','Curitiba',2),(40,'TechMart PE Recife','Recife',3);
/*!40000 ALTER TABLE `tb_filial` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_itens_pedido`
--

DROP TABLE IF EXISTS `tb_itens_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_itens_pedido` (
  `id_item_pedido` int NOT NULL AUTO_INCREMENT,
  `id_pedido` int NOT NULL,
  `id_produto` int NOT NULL,
  `quantidade` int NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_item_pedido`),
  KEY `id_pedido` (`id_pedido`),
  KEY `id_produto` (`id_produto`),
  CONSTRAINT `tb_itens_pedido_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `tb_pedidos` (`id_pedidos`),
  CONSTRAINT `tb_itens_pedido_ibfk_2` FOREIGN KEY (`id_produto`) REFERENCES `tb_produtos` (`id_produtos`),
  CONSTRAINT `tb_itens_pedido_chk_1` CHECK ((`quantidade` > 0)),
  CONSTRAINT `tb_itens_pedido_chk_2` CHECK ((`preco_unitario` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=5007 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_itens_pedido`
--

LOCK TABLES `tb_itens_pedido` WRITE;
/*!40000 ALTER TABLE `tb_itens_pedido` DISABLE KEYS */;
INSERT INTO `tb_itens_pedido` VALUES (5001,5001,1001,2,6000.00),(5002,5002,1002,2,500.00),(5003,5003,1003,1,200.00),(5004,5004,1004,1,400.00),(5005,5005,1005,2,1500.00),(5006,5006,1006,2,800.00);
/*!40000 ALTER TABLE `tb_itens_pedido` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_tb_pedidos_before_insert` BEFORE INSERT ON `tb_itens_pedido` FOR EACH ROW -- USADO NA CRIAÇÃO DE UMA TRIGGER PARA EXECUTAR UMA VEZ PARA CADA LINHA AFETADA
BEGIN
    DECLARE v_estoque_atual INT;
    DECLARE v_preco_oficial DECIMAL(10,2);

    -- BUSCA O PREÇO E O ESTOQUE ATUAL 
    SELECT estoque, preco
    INTO v_estoque_atual, v_preco_oficial
    FROM produtos
    WHERE id_produto = NEW.id_produto;

    -- BARREIRA CONTRA O FURO NO ESTOQUE 
    IF NEW.quantidade > v_estoque_atual THEN
        SIGNAL SQLSTATE '45000' -- USADO PRA FORÇAR UM ERRO DE FORMA PROPOSITAL
        SET MESSAGE_TEXT = 'ESTOQUE INSUFICIENTE: A quantidade solicitada excede o saldo disponível na prateleira.'; -- MENSAGEM Q VAI APARECER COM O ERRO
    END IF;

    -- PRENCHE AUTOMATICAMENTE SE COLOCAR 0 OU NÃO COLOCAR NADA
    IF NEW.preco_unitario IS NULL OR NEW.preco_unitario <= 0 THEN
        SET NEW.preco_unitario = v_preco_oficial;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_itens_pedido_before_insert` BEFORE INSERT ON `tb_itens_pedido` FOR EACH ROW BEGIN
    DECLARE v_estoque_atual INT;
    DECLARE v_preco_oficial DECIMAL(10,2);

    SELECT estoque, preco
    INTO v_estoque_atual, v_preco_oficial
    FROM tb_produtos -- CORRIGIDO AQUI
    WHERE id_produto = NEW.id_produto;

    IF NEW.quantidade > v_estoque_atual THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'ESTOQUE INSUFICIENTE: A quantidade solicitada excede o saldo disponível na prateleira.';
    END IF;

    IF NEW.preco_unitario IS NULL OR NEW.preco_unitario <= 0 THEN
        SET NEW.preco_unitario = v_preco_oficial;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tb_log_auditoria_operacoes`
--

DROP TABLE IF EXISTS `tb_log_auditoria_operacoes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_log_auditoria_operacoes` (
  `id_log` bigint NOT NULL AUTO_INCREMENT,
  `data_hora_ocorrencia` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `tipo_operacao` varchar(30) NOT NULL,
  `descricao_evento` text NOT NULL,
  `usuario_banco` varchar(100) NOT NULL,
  PRIMARY KEY (`id_log`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_log_auditoria_operacoes`
--

LOCK TABLES `tb_log_auditoria_operacoes` WRITE;
/*!40000 ALTER TABLE `tb_log_auditoria_operacoes` DISABLE KEYS */;
/*!40000 ALTER TABLE `tb_log_auditoria_operacoes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_pedidos`
--

DROP TABLE IF EXISTS `tb_pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_pedidos` (
  `id_pedidos` int NOT NULL AUTO_INCREMENT,
  `data_pedidos` date DEFAULT NULL,
  `id_colaborador` int DEFAULT NULL,
  `id_cliente` int DEFAULT NULL,
  `id_filial` int DEFAULT NULL,
  `valor_total` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id_pedidos`),
  KEY `id_cliente` (`id_cliente`),
  KEY `id_filial` (`id_filial`),
  KEY `id_colaborador` (`id_colaborador`),
  CONSTRAINT `tb_pedidos_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `tb_clientes` (`id_cliente`),
  CONSTRAINT `tb_pedidos_ibfk_2` FOREIGN KEY (`id_filial`) REFERENCES `tb_filial` (`id_filial`),
  CONSTRAINT `tb_pedidos_ibfk_3` FOREIGN KEY (`id_colaborador`) REFERENCES `tb_colaboradores` (`id_colaborador`)
) ENGINE=InnoDB AUTO_INCREMENT=5007 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_pedidos`
--

LOCK TABLES `tb_pedidos` WRITE;
/*!40000 ALTER TABLE `tb_pedidos` DISABLE KEYS */;
INSERT INTO `tb_pedidos` VALUES (5001,'2026-10-01',4,101,10,13000.00),(5002,'2026-10-03',4,102,10,600.00),(5003,'2026-10-05',6,103,20,3000.00),(5004,'2026-10-10',7,104,30,1600.00),(5005,'2026-10-12',4,101,10,1500.00),(5006,'2026-10-15',6,NULL,20,400.00);
/*!40000 ALTER TABLE `tb_pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_produtos`
--

DROP TABLE IF EXISTS `tb_produtos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_produtos` (
  `id_produtos` int NOT NULL AUTO_INCREMENT,
  `nome_produto` varchar(100) NOT NULL,
  `preco` decimal(10,2) DEFAULT NULL,
  `estoque` int NOT NULL,
  `id_categoria` int DEFAULT NULL,
  PRIMARY KEY (`id_produtos`),
  KEY `id_categoria` (`id_categoria`),
  CONSTRAINT `tb_produtos_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `tb_categoria` (`id_categoria`),
  CONSTRAINT `tb_produtos_chk_1` CHECK ((`preco` >= 0)),
  CONSTRAINT `tb_produtos_chk_2` CHECK ((`estoque` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=1011 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_produtos`
--

LOCK TABLES `tb_produtos` WRITE;
/*!40000 ALTER TABLE `tb_produtos` DISABLE KEYS */;
INSERT INTO `tb_produtos` VALUES (1001,'Notebook Pro Workstation',6000.00,20,1),(1002,'SSD NVMe 1TB Ultra',500.00,40,1),(1003,'Mouse Vertical Ergonômico',200.00,60,2),(1004,'Teclado Mecânico RGB',400.00,35,2),(1005,'Switch Gigabit 24 Portas',1500.00,12,3),(1006,'Roteador Wi-Fi 6 Mesh',800.00,25,3),(1007,'Notebook Gamer',5000.00,10,1),(1008,'Mouse Sem Fio',150.00,50,2),(1009,'Notebook Gamer',5000.00,10,1),(1010,'Mouse Sem Fio',150.00,50,2);
/*!40000 ALTER TABLE `tb_produtos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_regiao`
--

DROP TABLE IF EXISTS `tb_regiao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_regiao` (
  `id_regiao` int NOT NULL AUTO_INCREMENT,
  `nome_regiao` varchar(50) NOT NULL,
  PRIMARY KEY (`id_regiao`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_regiao`
--

LOCK TABLES `tb_regiao` WRITE;
/*!40000 ALTER TABLE `tb_regiao` DISABLE KEYS */;
INSERT INTO `tb_regiao` VALUES (1,'Sudeste'),(2,'Sul'),(3,'Nordeste');
/*!40000 ALTER TABLE `tb_regiao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'db_techmart'
--

--
-- Dumping routines for database 'db_techmart'
--
/*!50003 DROP FUNCTION IF EXISTS `fn_classificar_fidelidade_cliente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_classificar_fidelidade_cliente`(p_id_cliente INT) RETURNS varchar(30) CHARSET utf8mb4
    READS SQL DATA
    DETERMINISTIC
BEGIN
    DECLARE v_total_gasto DECIMAL(10,2) DEFAULT 0.00;
    DECLARE v_selo VARCHAR(30);

    SELECT COALESCE(SUM(valor_total), 0.00)
    INTO v_total_gasto
    FROM tb_pedidos -- CORRIGIDO AQUI
    WHERE id_cliente = p_id_cliente;

    IF v_total_gasto > 10000.00 THEN
        SET v_selo = 'DIAMANTE';
    ELSEIF v_total_gasto >= 2000.00 THEN
        SET v_selo = 'OURO';
    ELSEIF v_total_gasto >= 1.00 THEN
        SET v_selo = 'PRATA';
    ELSE
        SET v_selo = 'PROSPECT (SEM COMPRAS)';
    END IF;

    RETURN v_selo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_aplicar_desconto_categoria` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_aplicar_desconto_categoria`(
    IN p_id_categoria INT,
    IN p_percentual DECIMAL(5,2)
)
BEGIN
    DECLARE v_qtd_afetada INT DEFAULT 0;

    IF p_percentual <= 0 OR p_percentual > 50 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'ERRO DE SEGURANÇA: O percentual de desconto deve ser maior que 0% e no máximo 50%.';
    END IF;

    UPDATE tb_produtos
    SET preco = preco - (preco * (p_percentual / 100))
    WHERE id_categoria = p_id_categoria;

    SET v_qtd_afetada = ROW_COUNT();

    INSERT INTO log_auditoria_operacoes (tabela_afetada, operacao, descricao, data_hora)
    VALUES (
        'tb_produtos',
        'UPDATE (PROMOÇÃO)',
        CONCAT('Desconto de ', p_percentual, '% aplicado na categoria ', p_id_categoria, '. Produtos remarcados: ', v_qtd_afetada),
        NOW()
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-04 10:33:29
