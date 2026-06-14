-- ============================================================
-- ISO11820 试验数据库初始化脚本 (SQLite)
-- 在 Navicat 中打开此文件，连接到 SQLite 数据库后运行即可
-- 数据库文件路径: Data\ISO11820.db
-- ============================================================

-- ===========================
-- 1. 操作员表
-- ===========================
CREATE TABLE IF NOT EXISTS "operators" (
    "userid"    TEXT NOT NULL,
    "username"  TEXT NOT NULL,
    "pwd"       TEXT NOT NULL,
    "usertype"  TEXT NOT NULL
);

-- ===========================
-- 2. 试验设备表
-- ===========================
CREATE TABLE IF NOT EXISTS "apparatus" (
    "apparatusid"   INTEGER NOT NULL CONSTRAINT "PK_apparatus" PRIMARY KEY,
    "innernumber"   TEXT NOT NULL,
    "apparatusname" TEXT NOT NULL,
    "checkdatef"    date NOT NULL,
    "checkdatet"    date NOT NULL,
    "pidport"       TEXT NOT NULL,
    "powerport"     TEXT NOT NULL,
    "constpower"    INTEGER NULL
);

-- ===========================
-- 3. 样品表
-- ===========================
CREATE TABLE IF NOT EXISTS "productmaster" (
    "productid"   TEXT NOT NULL CONSTRAINT "PK_productmaster" PRIMARY KEY,
    "productname" TEXT NOT NULL,
    "specific"    TEXT NOT NULL,
    "diameter"    REAL NOT NULL,
    "height"      REAL NOT NULL,
    "flag"        TEXT NULL
);

-- ===========================
-- 4. 试验记录表（核心表）
-- ===========================
CREATE TABLE IF NOT EXISTS "testmaster" (

    -- 基本信息
    "productid"        TEXT NOT NULL,
    "testid"           TEXT NOT NULL,
    "testdate"         date NOT NULL,
    "ambtemp"          REAL NOT NULL,
    "ambhumi"          REAL NOT NULL,
    "according"        TEXT NOT NULL,
    "operator"         TEXT NOT NULL,
    "apparatusid"      TEXT NOT NULL,
    "apparatusname"    TEXT NOT NULL,
    "apparatuschkdate" date NOT NULL,
    "rptno"            TEXT NOT NULL,

    -- 质量数据
    "preweight"        REAL NOT NULL,
    "postweight"       REAL NOT NULL,
    "lostweight"       REAL NOT NULL,
    "lostweight_per"   REAL NOT NULL,

    -- 试验过程
    "totaltesttime"    INTEGER NOT NULL,
    "constpower"       INTEGER NOT NULL,
    "phenocode"        TEXT NOT NULL,
    "flametime"        INTEGER NOT NULL,
    "flameduration"    INTEGER NOT NULL,

    -- 各通道温度最大值
    "maxtf1"           REAL NOT NULL,
    "maxtf2"           REAL NOT NULL,
    "maxts"            REAL NOT NULL,
    "maxtc"            REAL NOT NULL,
    "maxtf1_time"      INTEGER NOT NULL,
    "maxtf2_time"      INTEGER NOT NULL,
    "maxts_time"       INTEGER NOT NULL,
    "maxtc_time"       INTEGER NOT NULL,

    -- 各通道温度最终值
    "finaltf1"         REAL NOT NULL,
    "finaltf2"         REAL NOT NULL,
    "finalts"          REAL NOT NULL,
    "finaltc"          REAL NOT NULL,
    "finaltf1_time"    INTEGER NOT NULL,
    "finaltf2_time"    INTEGER NOT NULL,
    "finalts_time"     INTEGER NOT NULL,
    "finaltc_time"     INTEGER NOT NULL,

    -- 温升
    "deltatf1"         REAL NOT NULL,
    "deltatf2"         REAL NOT NULL,
    "deltatf"          REAL NOT NULL,
    "deltats"          REAL NOT NULL,
    "deltatc"          REAL NOT NULL,

    -- 备注
    "memo"             TEXT NULL,
    "flag"             TEXT NULL,

    CONSTRAINT "PK_testmaster" PRIMARY KEY ("productid", "testid"),
    CONSTRAINT "FK_testmaster_productmaster" FOREIGN KEY ("productid") REFERENCES "productmaster" ("productid")
);

CREATE INDEX IF NOT EXISTS "IX_Testmaster_Testdate"            ON "testmaster" ("testdate");
CREATE INDEX IF NOT EXISTS "IX_Testmaster_Operator"            ON "testmaster" ("operator");
CREATE INDEX IF NOT EXISTS "IX_Testmaster_Testdate_Productid"  ON "testmaster" ("testdate", "productid");

-- ===========================
-- 5. 传感器配置表
-- ===========================
CREATE TABLE IF NOT EXISTS "sensors" (
    "sensorid"    INTEGER NOT NULL CONSTRAINT "PK_sensors" PRIMARY KEY,
    "sensorname"  TEXT NOT NULL,
    "dispname"    TEXT NOT NULL,
    "sensorgroup" TEXT NOT NULL,
    "unit"        TEXT NOT NULL,
    "discription" TEXT NOT NULL,
    "flag"        TEXT NOT NULL,
    "signalzero"  REAL NOT NULL,
    "signalspan"  REAL NOT NULL,
    "outputzero"  REAL NOT NULL,
    "outputspan"  REAL NOT NULL,
    "outputvalue" REAL NOT NULL,
    "inputvalue"  REAL NOT NULL,
    "signaltype"  INTEGER NOT NULL
);

-- ===========================
-- 6. 校准记录表
-- ===========================
CREATE TABLE IF NOT EXISTS "CalibrationRecords" (
    "Id"                 TEXT NOT NULL CONSTRAINT "PK_CalibrationRecords" PRIMARY KEY,
    "CalibrationDate"    TEXT NOT NULL,
    "CalibrationType"    TEXT NOT NULL,
    "ApparatusId"        INTEGER NOT NULL,
    "Operator"           TEXT NOT NULL,
    "TemperatureData"    TEXT NOT NULL,
    "UniformityResult"   REAL NULL,
    "MaxDeviation"       REAL NULL,
    "AverageTemperature" REAL NULL,
    "PassedCriteria"     INTEGER NOT NULL,
    "Remarks"            TEXT NOT NULL,
    "CreatedAt"          TEXT NOT NULL,

    -- 炉壁9测温点（A/B/C层 × 1/2/3轴）
    "TempA1" REAL NULL, "TempA2" REAL NULL, "TempA3" REAL NULL,
    "TempB1" REAL NULL, "TempB2" REAL NULL, "TempB3" REAL NULL,
    "TempC1" REAL NULL, "TempC2" REAL NULL, "TempC3" REAL NULL,

    -- 计算结果
    "TAvg"        REAL NULL,
    "TAvgAxis1"   REAL NULL, "TAvgAxis2" REAL NULL, "TAvgAxis3" REAL NULL,
    "TAvgLevela"  REAL NULL, "TAvgLevelb" REAL NULL, "TAvgLevelc" REAL NULL,
    "TDevAxis1"   REAL NULL, "TDevAxis2" REAL NULL, "TDevAxis3" REAL NULL,
    "TDevLevela"  REAL NULL, "TDevLevelb" REAL NULL, "TDevLevelc" REAL NULL,
    "TAvgDevAxis" REAL NULL, "TAvgDevLevel" REAL NULL,

    "CenterTempData" TEXT NULL,
    "Memo"           TEXT NULL
);

CREATE INDEX IF NOT EXISTS "IX_CalibrationRecord_Date"     ON "CalibrationRecords" ("CalibrationDate");
CREATE INDEX IF NOT EXISTS "IX_CalibrationRecord_Operator" ON "CalibrationRecords" ("Operator");

-- ============================================================
-- 初始数据
-- ============================================================

-- 操作员
INSERT OR IGNORE INTO operators (userid, username, pwd, usertype) VALUES ('1', 'admin',        '123456', 'admin');
INSERT OR IGNORE INTO operators (userid, username, pwd, usertype) VALUES ('2', 'experimenter', '123456', 'operator');

-- 设备
INSERT OR IGNORE INTO apparatus VALUES (0, 'FURNACE-01', '一号试验炉', date('now'), date('now', '+1 year'), 'COM9', 'COM9', 2048);

-- 传感器（核心通道 0、1、2、3、16）
INSERT OR IGNORE INTO sensors VALUES (0,  'Sensor0',  '炉温1',     '采集', '℃', '炉温1',     '启用', 0, 0, 0, 1000, 0, 0, 4);
INSERT OR IGNORE INTO sensors VALUES (1,  'Sensor1',  '炉温2',     '采集', '℃', '炉温2',     '启用', 0, 0, 0, 1000, 0, 0, 4);
INSERT OR IGNORE INTO sensors VALUES (2,  'Sensor2',  '表面温度',   '采集', '℃', '表面温度',   '启用', 0, 0, 0, 1000, 0, 0, 4);
INSERT OR IGNORE INTO sensors VALUES (3,  'Sensor3',  '中心温度',   '采集', '℃', '中心温度',   '启用', 0, 0, 0, 1000, 0, 0, 4);
INSERT OR IGNORE INTO sensors VALUES (16, 'Sensor16', '校准温度',   '校准', '℃', '校准温度',   '启用', 0, 0, 0, 1000, 0, 0, 4);

-- 备用通道 4~15
INSERT OR IGNORE INTO sensors VALUES (4,  'Sensor4',  '备用通道5',  '备用', '℃', '备用通道5',  '启用', 0, 0, 0, 1000, 0, 0, 4);
INSERT OR IGNORE INTO sensors VALUES (5,  'Sensor5',  '备用通道6',  '备用', '℃', '备用通道6',  '启用', 0, 0, 0, 1000, 0, 0, 4);
INSERT OR IGNORE INTO sensors VALUES (6,  'Sensor6',  '备用通道7',  '备用', '℃', '备用通道7',  '启用', 0, 0, 0, 1000, 0, 0, 4);
INSERT OR IGNORE INTO sensors VALUES (7,  'Sensor7',  '备用通道8',  '备用', '℃', '备用通道8',  '启用', 0, 0, 0, 1000, 0, 0, 4);
INSERT OR IGNORE INTO sensors VALUES (8,  'Sensor8',  '备用通道9',  '备用', '℃', '备用通道9',  '启用', 0, 0, 0, 1000, 0, 0, 4);
INSERT OR IGNORE INTO sensors VALUES (9,  'Sensor9',  '备用通道10', '备用', '℃', '备用通道10', '启用', 0, 0, 0, 1000, 0, 0, 4);
INSERT OR IGNORE INTO sensors VALUES (10, 'Sensor10', '备用通道11', '备用', '℃', '备用通道11', '启用', 0, 0, 0, 1000, 0, 0, 4);
INSERT OR IGNORE INTO sensors VALUES (11, 'Sensor11', '备用通道12', '备用', '℃', '备用通道12', '启用', 0, 0, 0, 1000, 0, 0, 4);
INSERT OR IGNORE INTO sensors VALUES (12, 'Sensor12', '备用通道13', '备用', '℃', '备用通道13', '启用', 0, 0, 0, 1000, 0, 0, 4);
INSERT OR IGNORE INTO sensors VALUES (13, 'Sensor13', '备用通道14', '备用', '℃', '备用通道14', '启用', 0, 0, 0, 1000, 0, 0, 4);
INSERT OR IGNORE INTO sensors VALUES (14, 'Sensor14', '备用通道15', '备用', '℃', '备用通道15', '启用', 0, 0, 0, 1000, 0, 0, 4);
INSERT OR IGNORE INTO sensors VALUES (15, 'Sensor15', '备用通道16', '备用', '℃', '备用通道16', '启用', 0, 0, 0, 1000, 0, 0, 4);
