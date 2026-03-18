-- 아무 것도 없으면 에러나기 때문에 넣은 SQL 문장
SELECT 1;

-- 2024-01-18
-- 테이블 컬럼 추가
SET @dbname = "SHEG";
SET @tablename = "WORKSHOP_INFRA";
SET @columnname = "UPDOWN_VALUE";
SET @typename = "INT";
SET @defaultename = "DEFAULT 0";
SET @preparedStatement = (SELECT IF(
  (
    SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS
    WHERE
      (table_name = @tablename)
      AND (table_schema = @dbname)
      AND (column_name = @columnname)
  ) > 0,
  "SELECT 1",
  CONCAT("ALTER TABLE ", @tablename, " ADD ", @columnname, " ", @typename, " ", @defaultename, " ;")
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

ALTER TABLE WORKSHOP_INFRA MODIFY COLUMN UPDOWN_VALUE INT COMMENT "전원값";

-- 2023-11-12
-- 테이블 컬럼 추가
SET @dbname = "SHEG";
SET @tablename = "WORKSHOP_INFRATRANS";
SET @columnname = "SORT_ORDER";
SET @typename = "INT";
SET @defaultename = "DEFAULT 1";
SET @preparedStatement = (SELECT IF(
  (
    SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS
    WHERE
      (table_name = @tablename)
      AND (table_schema = @dbname)
      AND (column_name = @columnname)
  ) > 0,
  "SELECT 1",
  CONCAT("ALTER TABLE ", @tablename, " ADD ", @columnname, " ", @typename, " ", @defaultename, " ;")
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

ALTER TABLE WORKSHOP_INFRATRANS MODIFY COLUMN SORT_ORDER INT COMMENT "정렬순서";

-- 2023-10-24
-- WORKSHOP_INFRATRANS 테이블 컬럼 WORKSHOP_INFRA_NO NOT NULL 해제
ALTER TABLE SHEG.WORKSHOP_INFRATRANS MODIFY COLUMN WORKSHOP_INFRA_NO VARCHAR(8);

-- 2023-10-13
-- 테이블 컬럼 추가
SET @dbname = "SHEG";
SET @tablename = "WORKSHOP_INFRA";
SET @columnname = "CBA_SEQ";
SET @typename = "INT";
SET @defaultename = "DEFAULT -1";
SET @preparedStatement = (SELECT IF(
  (
    SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS
    WHERE
      (table_name = @tablename)
      AND (table_schema = @dbname)
      AND (column_name = @columnname)
  ) > 0,
  "SELECT 1",
  CONCAT("ALTER TABLE ", @tablename, " ADD ", @columnname, " ", @typename, " ", @defaultename, " ;")
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

ALTER TABLE WORKSHOP_INFRA MODIFY COLUMN CBA_SEQ INT COMMENT "세병에어 작업회수 시퀀스";


-- 2023-09-12
-- https://stackoverflow.com/questions/24571611/mysql-alter-table-if-column-not-exists
-- 테이블 컬럼 추가
SET @dbname = "SHEG";
SET @tablename = "WORKSHOP_INFRA";
SET @columnname = "PRDCTN_QNTT";
SET @typename = "INT";
SET @defaultename = "DEFAULT 0";
SET @preparedStatement = (SELECT IF(
  (
    SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS
    WHERE
      (table_name = @tablename)
      AND (table_schema = @dbname)
      AND (column_name = @columnname)
  ) > 0,
  "SELECT 1",
  CONCAT("ALTER TABLE ", @tablename, " ADD ", @columnname, " ", @typename, " ", @defaultename, " ;")
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;


SET @dbname = "SHEG";
SET @tablename = "WORKSHOP_INFRA";
SET @columnname = "DETECTION_QNTT";
SET @typename = "INT";
SET @defaultename = "DEFAULT 0";
SET @preparedStatement = (SELECT IF(
  (
    SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS
    WHERE
      (table_name = @tablename)
      AND (table_schema = @dbname)
      AND (column_name = @columnname)
  ) > 0,
  "SELECT 1",
  CONCAT("ALTER TABLE ", @tablename, " ADD ", @columnname, " ", @typename, " ", @defaultename, " ;")
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

ALTER TABLE WORKSHOP_INFRA MODIFY COLUMN PRDCTN_QNTT INT COMMENT "생산수량";
ALTER TABLE WORKSHOP_INFRA MODIFY COLUMN DETECTION_QNTT INT COMMENT "검출수량";

-- m/s 추가
INSERT INTO CODE(CODE_NO, CODE_NM, CODE_ENG_NM, CODE_SEQ, CODE_GROUP_NO, SORT_ORDER, CODE_DESC, OPTION_1_INFO, OPTION_2_INFO, OPTION_3_INFO, OPTION_4_INFO, OPTION_5_INFO, BGNG_YMD, END_YMD, ETC_INFO, USE_YN, REGER_ID, REGER_IP, REG_YMD, REG_HMS, MDFR_ID, MDFR_IP, MDFCN_YMD, MDFCN_HMS) VALUES('1016040', '100m/s', '100m/s', '006', '1016', 3, '시간단위 밀리세컨드', '1012040', NULL, NULL, 'Y', 'TM', NULL, NULL, NULL, 'Y', 'smarthaccp', '127.0.0.1', '20210915', '082144', '127.0.0.1', '127.0.0.1', '20210915', '082144') ON DUPLICATE KEY UPDATE USE_YN = 'Y';