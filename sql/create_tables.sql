
-- Create CALC_SO_HOURS staging table if it does not exist
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'staging_calc_so_hours') AND type = 'U')
BEGIN
    CREATE TABLE staging_calc_so_hours (
        id INT IDENTITY(1,1) PRIMARY KEY,
        ORDER_NO NVARCHAR(120),
        EE_WORKED NVARCHAR(255) NULL,
        FIRST_WORKED DATETIME2,
        LAST_WORKED DATETIME2,
        HOURS_WORKED DECIMAL(18,2),
        DATA_DATE_UTC DATETIME2,
        batch_id NVARCHAR(100),
        created_date DATETIME2 DEFAULT GETDATE(),
        source_system NVARCHAR(50) DEFAULT 'ORACLE'
    );
    PRINT 'Created staging_calc_so_hours table';
END
ELSE
    PRINT 'staging_calc_so_hours table already exists';


-- Create SRC_E1_OPERATION_SUMMARY staging table if it does not exist
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'staging_src_e1_operation_summary') AND type = 'U')
BEGIN
    CREATE TABLE staging_src_e1_operation_summary (
        id INT IDENTITY(1,1) PRIMARY KEY,
        OPERATION_ID DECIMAL(20,0),
        Charges NVARCHAR(255) NULL,
        Charged_Employees NVARCHAR(255) NULL,
        Total_Hours DECIMAL(18,2),
        First_Charged DATETIME2,
        Last_Charged DATETIME2,
        DATA_DATE_UTC DATETIME2,
        batch_id NVARCHAR(100),
        created_date DATETIME2 DEFAULT GETDATE()
    );
    PRINT 'Created staging_src_e1_operation_summary table';
END
ELSE
    PRINT 'staging_src_e1_operation_summary table already exists';


-- Create INV_PART_IN_STOCK staging table if it does not exist
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'staging_inv_part_in_stock') AND type = 'U')
BEGIN
    CREATE TABLE staging_inv_part_in_stock (
        id INT IDENTITY(1,1) PRIMARY KEY,
        PART_NO NVARCHAR(300),
        LOCATION_NO NVARCHAR(10),
        LOT_BATCH_NO NVARCHAR(80),
        SERIAL_NO NVARCHAR(255) NULL,
        LOCATION_TYPE NVARCHAR(150) NULL,
        QTY_IN_TRANSIT DECIMAL(18,2) NULL,
        QTY_ONHAND DECIMAL(18,2),
        QTY_RESERVED DECIMAL(18,2),
        RECEIPT_DATE DATETIME2 NULL,
        WAREHOUSE NVARCHAR(18),
        BAY_NO NVARCHAR(820),
        BIN_NO NVARCHAR(820),
        AVAILABILITY_CONTROL_ID NVARCHAR(255) NULL,
        PROJECT_ID DECIMAL(18,0),
        CF_HEAT_NO NVARCHAR(80),
        batch_id NVARCHAR(100),
        created_date DATETIME2 DEFAULT GETDATE()
    );
    PRINT 'Created staging_inv_part_in_stock table';
END
ELSE
    PRINT 'staging_inv_part_in_stock table already exists';


-- Create SO (Shop Order) staging table if it does not exist
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'staging_so') AND type = 'U')
BEGIN
    CREATE TABLE staging_so (
        id INT IDENTITY(1,1) PRIMARY KEY,
        ORDER_NO NVARCHAR(120),
        SO_PART_NO NVARCHAR(300),
        SO_PROD NVARCHAR(255) NULL,
        SO_AP_TYPE NVARCHAR(255) NULL,
        SO_DESC NVARCHAR(500) NULL,
        SO_PLANNER NVARCHAR(255) NULL,
        SO_PROJECT DECIMAL(18,0),
        SO_STATE NVARCHAR(30),
        SO_CODE NVARCHAR(255) NULL,
        L4_E1 NVARCHAR(255) NULL,
        SO_BUDGET DECIMAL(18,2),
        SO_CHARGE_ACTIVITY_SEQ NVARCHAR(240),
        SO_DEMAND_ACTIVITY_SEQ NVARCHAR(255) NULL,
        SO_CHANGE_FLAG NVARCHAR(255) NULL,
        ACTIVITY_NO NVARCHAR(255) NULL,
        ACTIVITY_DESC NVARCHAR(500) NULL,
        NHA NVARCHAR(255) NULL,
        NHA_WC NVARCHAR(255) NULL,
        SO_MA_PCT DECIMAL(5,2) NULL,
        SO_READY_TO_START DATETIME2,
        LOT_SIZE DECIMAL(18,2) NULL,
        SO_CHARGEHAND_RESPONSIBLE NVARCHAR(255) NULL,
        DRAWING_REV NVARCHAR(255) NULL,
        ORDER_REVIEW_STATUS NVARCHAR(30),
        MANUAL_REASON_CODE NVARCHAR(255) NULL,
        PRIORITY_IND NVARCHAR(255) NULL,
        SO_DATE_ENTERED DATETIME2,
        CREATED_BY NVARCHAR(64),
        START_DATE DATETIME2,
        FINISH_DATE DATETIME2,
        NEED_DATE DATETIME2,
        HANDED_TO_PROD DATETIME2,
        SO_ACT_START_DATE DATETIME2,
        SO_CLOSE_DATE DATETIME2,
        SO_FORECAST_COMPLETE DATETIME2,
        DELAY_CODE_LIST NVARCHAR(500) NULL,
        DELAY_CODE NVARCHAR(255) NULL,
        SO_NOTE_TEXT NVARCHAR(MAX) NULL,
        SO_STATUS_NOTE NVARCHAR(MAX) NULL,
        OBJVERSION NVARCHAR(255) NULL,
        batch_id NVARCHAR(100),
        created_date DATETIME2 DEFAULT GETDATE()
    );
    PRINT 'Created staging_so table';
END
ELSE
    PRINT 'staging_so table already exists';


-- Create SO_MATERIAL staging table if it does not exist
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'staging_so_material') AND type = 'U')
BEGIN
    CREATE TABLE staging_so_material (
        id INT IDENTITY(1,1) PRIMARY KEY,
        ORDER_NO NVARCHAR(120),
        OBJSTATE NVARCHAR(255) NULL,
        OPERATION_NO DECIMAL(18,0),
        LINE_ITEM_NO DECIMAL(18,0),
        COMP_PART_NO NVARCHAR(300),
        TYPE_CODE NVARCHAR(255) NULL,
        TAG_NO NVARCHAR(255) NULL,
        SWBS NVARCHAR(255) NULL,
        LOT_BATCH_NO NVARCHAR(255) NULL,
        CONSUMPTION_ITEM NVARCHAR(150),
        NOTE_TEXT NVARCHAR(MAX) NULL,
        QTY_REQUIRED DECIMAL(18,2),
        QTY_ISSUED DECIMAL(18,2),
        SHORTAGE_EXISTS NVARCHAR(10) NULL,
        PRODUCTION_STATUS NVARCHAR(30),
        PRODUCTION_NOTES NVARCHAR(MAX) NULL,
        COMP_PART_DESC NVARCHAR(500) NULL,
        COMP_PART_PLANNER NVARCHAR(255) NULL,
        COMP_PART_ADD_INFO NVARCHAR(MAX) NULL,
        COMP_PART_PRODUCT_FAMILY NVARCHAR(255) NULL,
        LAST_ISSUE_DATE DATETIME2 NULL,
        batch_id NVARCHAR(100),
        created_date DATETIME2 DEFAULT GETDATE()
    );
    PRINT 'Created staging_so_material table';
END
ELSE
    PRINT 'staging_so_material table already exists';


-- Create SO_MFG_PARTS staging table if it does not exist
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'staging_so_mfg_parts') AND type = 'U')
BEGIN
    CREATE TABLE staging_so_mfg_parts (
        id INT IDENTITY(1,1) PRIMARY KEY,
        ORDER_NO NVARCHAR(120),
        QTY_PER_ASSEMBLY DECIMAL(18,2),
        QTY_COMPLETE DECIMAL(18,2),
        OBJSTATE NVARCHAR(255) NULL,
        SO_DATE_ENTERED DATETIME2,
        SO_CLOSE_DATE DATETIME2,
        OPERATION_NO DECIMAL(18,0),
        LINE_ITEM_NO DECIMAL(18,0),
        MFG_PART_NO NVARCHAR(300),
        MGF_PART_DESC NVARCHAR(500) NULL,
        MFG_PART_PLANNER NVARCHAR(255) NULL,
        MFG_PART_PRODUCT_FAMILY NVARCHAR(255) NULL,
        BY_PROD_AS_SUPPLY_IN_MRP NVARCHAR(10) NULL,
        CREATE_DATE DATETIME2,
        batch_id NVARCHAR(100),
        created_date DATETIME2 DEFAULT GETDATE()
    );
    PRINT 'Created staging_so_mfg_parts table';
END
ELSE
    PRINT 'staging_so_mfg_parts table already exists';


-- Create SOO (Shop Order Operations) staging table if it does not exist
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'staging_soo') AND type = 'U')
BEGIN
    CREATE TABLE staging_soo (
        id INT IDENTITY(1,1) PRIMARY KEY,
        ORDER_NO NVARCHAR(120),
        OP_ID DECIMAL(20,0),
        OPERATION_NO DECIMAL(18,0),
        OPERATION_DESCRIPTION NVARCHAR(240),
        OPER_STATUS_CODE NVARCHAR(255) NULL,
        SOO_CLOSE_DATE DATETIME2,
        OP_START_DATE DATETIME2,
        OP_FINISH_DATE DATETIME2,
        OP_FORECAST_START_DATE DATETIME2 NULL,
        OP_FORECAST_COMPLETE_DATE DATETIME2 NULL,
        LABOR_CLASS_NO NVARCHAR(30),
        OP_BUDGET DECIMAL(18,2),
        MACH_RUN_FACTOR DECIMAL(18,2) NULL,
        L6_E1_WO NVARCHAR(255) NULL,
        CHARGE_ACTIVITY NVARCHAR(240),
        CF_WORK_FAMILY_CODE NVARCHAR(240),
        OP_WORK_FAMILY_DESC NVARCHAR(240),
        CF_OPER_MA_PERCENTAGE DECIMAL(5,2) NULL,
        WORK_CENTER_NO NVARCHAR(30),
        OP_DELAY_CODE NVARCHAR(240),
        CHARGEHAND_RESPONSIBLE NVARCHAR(255) NULL,
        OP_NOTE_TEXT NVARCHAR(MAX) NULL,
        OBJVERSION NVARCHAR(255) NULL,
        batch_id NVARCHAR(100),
        created_date DATETIME2 DEFAULT GETDATE()
    );
    PRINT 'Created staging_soo table';
END
ELSE
    PRINT 'staging_soo table already exists';


-- Create indexes for better performance if not exists
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_staging_calc_so_hours_order' AND object_id = OBJECT_ID('staging_calc_so_hours'))
    CREATE INDEX IX_staging_calc_so_hours_order ON staging_calc_so_hours(ORDER_NO);
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_staging_src_e1_op_id' AND object_id = OBJECT_ID('staging_src_e1_operation_summary'))
    CREATE INDEX IX_staging_src_e1_op_id ON staging_src_e1_operation_summary(OPERATION_ID);
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_staging_inv_part_part' AND object_id = OBJECT_ID('staging_inv_part_in_stock'))
    CREATE INDEX IX_staging_inv_part_part ON staging_inv_part_in_stock(PART_NO);
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_staging_so_order' AND object_id = OBJECT_ID('staging_so'))
    CREATE INDEX IX_staging_so_order ON staging_so(ORDER_NO);
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_staging_so_material_order' AND object_id = OBJECT_ID('staging_so_material'))
    CREATE INDEX IX_staging_so_material_order ON staging_so_material(ORDER_NO);
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_staging_so_mfg_order' AND object_id = OBJECT_ID('staging_so_mfg_parts'))
    CREATE INDEX IX_staging_so_mfg_order ON staging_so_mfg_parts(ORDER_NO);
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_staging_soo_order' AND object_id = OBJECT_ID('staging_soo'))
    CREATE INDEX IX_staging_soo_order ON staging_soo(ORDER_NO);