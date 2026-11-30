-- MySQL dump 10.13  Distrib 9.7.2, for macos15 (arm64)
--
-- Host: 127.0.0.1    Database: saude_db
-- ------------------------------------------------------
-- Server version	9.7.2

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `saude_db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `saude_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `saude_db`;

--
-- Table structure for table `cadgerrs`
--

DROP TABLE IF EXISTS `cadgerrs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cadgerrs` (
  `CNES` char(7) COLLATE utf8mb4_unicode_ci NOT NULL,
  `CPF_CNPJ` char(14) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `FANTASIA` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `RAZ_SOCI` varchar(85) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `RSOC_MAN` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `LOGRADOU` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `NUM_END` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `COMPLEME` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `BAIRRO` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `COD_CEP` char(8) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `TELEFONE` varchar(13) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `FAX` varchar(13) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `EMAIL` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `REGSAUDE` char(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `MICR_REG` char(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DISTRSAN` char(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DISTRADM` char(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CODUFMUN` char(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `EXCLUIDO` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DATAINCL` date DEFAULT NULL,
  `DATAEXCL` date DEFAULT NULL,
  `NATUREZA` char(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`CNES`),
  KEY `idx_cadgerrs_codufmun` (`CODUFMUN`),
  KEY `idx_cadgerrs_cpf_cnpj` (`CPF_CNPJ`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cbo`
--

DROP TABLE IF EXISTS `cbo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cbo` (
  `CBO` char(6) COLLATE utf8mb4_unicode_ci NOT NULL,
  `DS_CBO` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`CBO`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `DIMTEMPO`
--

DROP TABLE IF EXISTS `DIMTEMPO`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DIMTEMPO` (
  `Id` smallint unsigned NOT NULL AUTO_INCREMENT,
  `di` date NOT NULL,
  `df` date GENERATED ALWAYS AS (last_day(`di`)) STORED,
  `mes` tinyint GENERATED ALWAYS AS (month(`di`)) STORED,
  `mesext` varchar(20) COLLATE utf8mb4_unicode_ci GENERATED ALWAYS AS (date_format(`di`,_utf8mb4'%M')) STORED,
  `ano` smallint GENERATED ALWAYS AS (year(`di`)) STORED,
  `anomes` char(6) COLLATE utf8mb4_unicode_ci GENERATED ALWAYS AS (date_format(`di`,_utf8mb4'%Y%m')) STORED,
  `MAExt` varchar(10) COLLATE utf8mb4_unicode_ci GENERATED ALWAYS AS (concat(date_format(`di`,_utf8mb4'%b'),_utf8mb4'-',date_format(`di`,_utf8mb4'%Y'))) STORED,
  `bimestre` tinyint GENERATED ALWAYS AS ((((month(`di`) - 1) DIV 2) + 1)) STORED,
  `bi_inicio` date GENERATED ALWAYS AS ((makedate(year(`di`),1) + interval (((month(`di`) - 1) DIV 2) * 2) month)) STORED,
  `bi_fim` date GENERATED ALWAYS AS (last_day((`bi_inicio` + interval 1 month))) STORED,
  `biex_t` varchar(20) COLLATE utf8mb4_unicode_ci GENERATED ALWAYS AS (concat((((month(`di`) - 1) DIV 2) + 1),_utf8mb4'º bimestre')) STORED,
  `anobi` char(7) COLLATE utf8mb4_unicode_ci GENERATED ALWAYS AS (concat(year(`di`),_utf8mb4'B',(((month(`di`) - 1) DIV 2) + 1))) STORED,
  `trimestre` tinyint GENERATED ALWAYS AS (quarter(`di`)) STORED,
  `tri_inicio` date GENERATED ALWAYS AS ((makedate(year(`di`),1) + interval ((quarter(`di`) - 1) * 3) month)) STORED,
  `tri_fim` date GENERATED ALWAYS AS (last_day((`tri_inicio` + interval 2 month))) STORED,
  `triex_t` varchar(20) COLLATE utf8mb4_unicode_ci GENERATED ALWAYS AS (concat(quarter(`di`),_utf8mb4'º trimestre')) STORED,
  `anotri` char(7) COLLATE utf8mb4_unicode_ci GENERATED ALWAYS AS (concat(year(`di`),_utf8mb4'T',quarter(`di`))) STORED,
  `semestre` tinyint GENERATED ALWAYS AS ((((month(`di`) - 1) DIV 6) + 1)) STORED,
  `sem_inicio` date GENERATED ALWAYS AS ((makedate(year(`di`),1) + interval (((month(`di`) - 1) DIV 6) * 6) month)) STORED,
  `sem_fim` date GENERATED ALWAYS AS (last_day((`sem_inicio` + interval 5 month))) STORED,
  `semex_t` varchar(20) COLLATE utf8mb4_unicode_ci GENERATED ALWAYS AS (concat((((month(`di`) - 1) DIV 6) + 1),_utf8mb4'º semestre')) STORED,
  `anosem` char(7) COLLATE utf8mb4_unicode_ci GENERATED ALWAYS AS (concat(year(`di`),_utf8mb4'S',(((month(`di`) - 1) DIV 6) + 1))) STORED,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `uq_dimtempo_di` (`di`),
  KEY `ix_anomes` (`anomes`),
  KEY `ix_anobi` (`anobi`),
  KEY `ix_anotri` (`anotri`),
  KEY `ix_anosem` (`anosem`)
) ENGINE=InnoDB AUTO_INCREMENT=204 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Temporary view structure for view `pa_ijui`
--

DROP TABLE IF EXISTS `pa_ijui`;
/*!50001 DROP VIEW IF EXISTS `pa_ijui`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `pa_ijui` AS SELECT 
 1 AS `Ano`,
 1 AS `Mes`,
 1 AS `AnoBimestre`,
 1 AS `AnoTrimestre`,
 1 AS `Estabelecimento`,
 1 AS `Procedimento`,
 1 AS `Ocupacao`,
 1 AS `pa_sexo`,
 1 AS `pa_idade`,
 1 AS `pa_cidpri`,
 1 AS `Diagnostico`,
 1 AS `MunicipioEstabelecimento`,
 1 AS `MunicipioPaciente`,
 1 AS `pa_qtdpro`,
 1 AS `pa_qtdapr`,
 1 AS `pa_valpro`,
 1 AS `pa_valapr`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `pars2608`
--

DROP TABLE IF EXISTS `pars2608`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pars2608` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `PA_CODUNI` varchar(7) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_GESTAO` varchar(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_CONDIC` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_UFMUN` varchar(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_REGCT` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_INCOUT` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_INCURG` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_TPUPS` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_TIPPRE` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_MN_IND` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_CNPJCPF` varchar(14) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_CNPJMNT` varchar(14) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_CNPJ_CC` varchar(14) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_MVM` varchar(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_CMP` varchar(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_PROC_ID` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_TPFIN` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_SUBFIN` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_NIVCPL` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_DOCORIG` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_AUTORIZ` varchar(13) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_CNSMED` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_CBOCOD` varchar(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_MOTSAI` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_OBITO` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_ENCERR` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_PERMAN` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_ALTA` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_TRANSF` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_CIDPRI` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_CIDSEC` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_CIDCAS` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_CATEND` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_IDADE` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `IDADEMIN` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `IDADEMAX` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_FLIDADE` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_SEXO` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_RACACOR` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_MUNPCN` varchar(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_QTDPRO` int DEFAULT NULL,
  `PA_QTDAPR` int DEFAULT NULL,
  `PA_VALPRO` decimal(20,2) DEFAULT NULL,
  `PA_VALAPR` decimal(20,2) DEFAULT NULL,
  `PA_UFDIF` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_MNDIF` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_DIF_VAL` decimal(20,2) DEFAULT NULL,
  `NU_VPA_TOT` decimal(20,2) DEFAULT NULL,
  `NU_PA_TOT` decimal(20,2) DEFAULT NULL,
  `PA_INDICA` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_CODOCO` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_FLQT` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_FLER` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_ETNIA` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_VL_CF` decimal(20,2) DEFAULT NULL,
  `PA_VL_CL` decimal(20,2) DEFAULT NULL,
  `PA_VL_INC` decimal(20,2) DEFAULT NULL,
  `PA_SRV_C` varchar(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_INE` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_NAT_JUR` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_FNTORC` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PA_VL_CRD` decimal(20,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_pars2608_coduni` (`PA_CODUNI`),
  KEY `idx_pars2608_cmp` (`PA_CMP`),
  KEY `idx_pars2608_mvm` (`PA_MVM`),
  KEY `idx_pars2608_cnpjcpf` (`PA_CNPJCPF`),
  KEY `idx_pars2608_autoriz` (`PA_AUTORIZ`),
  KEY `idx_pars2608_proc_id` (`PA_PROC_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=4040364 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `rl_municip_micibge`
--

DROP TABLE IF EXISTS `rl_municip_micibge`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rl_municip_micibge` (
  `CO_MUNICIP` char(6) COLLATE utf8mb4_unicode_ci NOT NULL,
  `CO_MICIBGE` char(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`CO_MUNICIP`,`CO_MICIBGE`),
  KEY `idx_rl_municip_micibge_micibge` (`CO_MICIBGE`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `s_cid`
--

DROP TABLE IF EXISTS `s_cid`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `s_cid` (
  `CD_COD` char(4) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `OPC` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CAT` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `SUBCAT` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CD_DESCR` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `RESTRSEXO` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CAMPOS_RAD` char(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ESTADIO` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `REPETE_RAD` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`CD_COD`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tb_micibge`
--

DROP TABLE IF EXISTS `tb_micibge`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_micibge` (
  `CO_MICIBGE` char(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `CO_STATUS` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DS_NOME` varchar(41) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DS_NOMEPAD` varchar(41) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DS_ABREV` varchar(21) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `NU_ORDEM` tinyint DEFAULT NULL,
  PRIMARY KEY (`CO_MICIBGE`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tb_municip`
--

DROP TABLE IF EXISTS `tb_municip`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_municip` (
  `CO_MUNICIP` char(6) COLLATE utf8mb4_unicode_ci NOT NULL,
  `CO_MUNICDV` char(7) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CO_STATUS` char(7) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CO_TIPO` char(7) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DS_NOME` varchar(48) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DS_NOMEPAD` varchar(48) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DS_OBSERV` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CO_REGIAO` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CO_UF` char(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CO_ALTER` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CO_ALTERDV` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `IN_CAPITAL` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `IN_AMAZLEG` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `IN_SEMIAR` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `IN_FRONTZN` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DT_INSTAL` char(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DT_EXTIN` char(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CO_SUCESS` char(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `NU_ORDEM` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `NU_ORDMAP` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `NU_LATITUD` varchar(19) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `NU_LONGIT` varchar(18) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `NU_ALTITUD` char(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `NU_AREA` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`CO_MUNICIP`),
  KEY `idx_tb_municip_uf` (`CO_UF`),
  KEY `idx_tb_municip_regiao` (`CO_REGIAO`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tb_sigtaw`
--

DROP TABLE IF EXISTS `tb_sigtaw`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_sigtaw` (
  `IP_COD` char(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `IP_DSCR` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`IP_COD`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Current Database: `saude_db`
--

USE `saude_db`;

--
-- Final view structure for view `pa_ijui`
--

/*!50001 DROP VIEW IF EXISTS `pa_ijui`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `pa_ijui` AS select `dt`.`ano` AS `Ano`,`dt`.`mes` AS `Mes`,`dt`.`anobi` AS `AnoBimestre`,`dt`.`anotri` AS `AnoTrimestre`,`ca`.`FANTASIA` AS `Estabelecimento`,`pro`.`IP_DSCR` AS `Procedimento`,`cb`.`DS_CBO` AS `Ocupacao`,`pa`.`PA_SEXO` AS `pa_sexo`,`pa`.`PA_IDADE` AS `pa_idade`,`pa`.`PA_CIDPRI` AS `pa_cidpri`,`cid`.`CD_DESCR` AS `Diagnostico`,`mun_est`.`DS_NOME` AS `MunicipioEstabelecimento`,`mun_pac`.`DS_NOME` AS `MunicipioPaciente`,`pa`.`PA_QTDPRO` AS `pa_qtdpro`,`pa`.`PA_QTDAPR` AS `pa_qtdapr`,`pa`.`PA_VALPRO` AS `pa_valpro`,`pa`.`PA_VALAPR` AS `pa_valapr` from (((((((`pars2608` `pa` left join `cadgerrs` `ca` on((`pa`.`PA_CODUNI` = `ca`.`CNES`))) left join `tb_sigtaw` `pro` on((`pa`.`PA_PROC_ID` = `pro`.`IP_COD`))) left join `cbo` `cb` on((`pa`.`PA_CBOCOD` = `cb`.`CBO`))) left join `s_cid` `cid` on((`pa`.`PA_CIDPRI` = `cid`.`CD_COD`))) left join `tb_municip` `mun_est` on((`pa`.`PA_UFMUN` = `mun_est`.`CO_MUNICIP`))) left join `tb_municip` `mun_pac` on((`pa`.`PA_MUNPCN` = `mun_pac`.`CO_MUNICIP`))) left join `dimtempo` `dt` on((`pa`.`PA_MVM` = `dt`.`anomes`))) where (`pa`.`PA_UFMUN` = '431020') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-30 20:03:07
