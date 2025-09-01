
-- Insert sample data based on the example data from the mapping document
BEGIN TRANSACTION;
BEGIN TRY
    DECLARE @batch_id NVARCHAR(100) = 'BATCH_' + CONVERT(NVARCHAR, GETDATE(), 112) + '_' + REPLACE(CONVERT(NVARCHAR, GETDATE(), 108), ':', '');

    -- Insert into CALC_SO_HOURS
    -- Sample data for staging_calc_so_hours
    INSERT INTO staging_calc_so_hours (
        ORDER_NO, FIRST_WORKED, LAST_WORKED, HOURS_WORKED, DATA_DATE_UTC, batch_id
    ) VALUES 
        ('VSY-1007', '2025-05-14T14:33:01.983', '2025-05-18T18:31:33.000', 110.00, '2025-05-18T18:31:33.000', @batch_id),
        ('VSY-1008', '2025-05-15T09:15:22.123', '2025-05-19T12:45:11.456', 100.50, '2025-05-19T12:45:11.456', @batch_id);

    -- Insert into SRC_E1_OPERATION_SUMMARY
    -- Sample data for staging_src_e1_operation_summary
    INSERT INTO staging_src_e1_operation_summary (
        OPERATION_ID, Total_Hours, First_Charged, Last_Charged, DATA_DATE_UTC, batch_id
    ) VALUES 
        (300000077262747, 110.00, '2025-05-14T14:33:01.983', '2025-05-18T18:31:33.000', '2025-05-18T18:31:33.000', @batch_id),
        (300000077298222, 100.50, '2025-05-15T09:15:22.123', '2025-05-19T12:45:11.456', '2025-05-19T12:45:11.456', @batch_id);

    -- Insert into INV_PART_IN_STOCK
    -- Sample data for staging_inv_part_in_stock
    INSERT INTO staging_inv_part_in_stock (
        PART_NO, LOCATION_NO, LOT_BATCH_NO, QTY_ONHAND, QTY_RESERVED, WAREHOUSE, BAY_NO, BIN_NO, PROJECT_ID, CF_HEAT_NO, batch_id
    ) VALUES 
        ('195-077-S018P_1', 'PETROBULKR', '04-02-25B', 10.00, 2.00, 'VSY', '146.A.4.', '146.A.4.', 65100090, '04-02-25B', @batch_id),
        ('FAS02090-020_1', 'CEW', '04-02-25A', 20.00, 5.00, 'VSY', 'OP.1.1.3', 'OP.1.1.3', 65100090, '04-02-25A', @batch_id);

    -- Insert into SO
    -- Sample data for staging_so
    INSERT INTO staging_so (
        ORDER_NO, SO_PART_NO, SO_PROJECT, SO_STATE, SO_DATE_ENTERED, CREATED_BY, 
        START_DATE, FINISH_DATE, NEED_DATE, HANDED_TO_PROD, SO_ACT_START_DATE, 
        SO_CLOSE_DATE, SO_FORECAST_COMPLETE, batch_id
    ) VALUES 
        ('VSY-1007', '195-077-S018P_1', 65100090, 'ORA_RELEASED', '2025-05-14T14:32:08.000', 
         'sunil.kumar.nellutla@accenture.com', '2025-05-14T14:33:01.983', 
         '2025-05-18T18:31:33.000', '2025-05-18T18:31:33.000', '2025-05-14T14:33:01.983', 
         '2025-05-14T14:33:01.983', '2025-05-14T14:33:01.983', '2025-05-14T14:33:01.983', @batch_id),
        ('VSY-1008', 'FAS02090-020_1', 65100090, 'ORA_CANCELED', '2025-05-15T09:14:55.000', 
         'akshayakumar.desai@accenture.com', '2025-05-15T09:15:22.123', 
         '2025-05-19T12:45:11.456', '2025-05-19T12:45:11.456', '2025-05-15T09:15:22.123', 
         '2025-05-15T09:15:22.123', '2025-05-15T09:15:22.123', '2025-05-15T09:15:22.123', @batch_id);

    -- Insert into SO_MATERIAL
    -- Sample data for staging_so_material
    INSERT INTO staging_so_material (
        ORDER_NO, OPERATION_NO, LINE_ITEM_NO, COMP_PART_NO, CONSUMPTION_ITEM, 
        QTY_REQUIRED, QTY_ISSUED, PRODUCTION_STATUS, batch_id
    ) VALUES 
        ('VSY-1007', 10, 10, '195-077-S018P_1', 'PUSH', 10.00, 8.00, 'ISSUE', @batch_id),
        ('VSY-1007', 20, 30, 'FAS02090-020_1', 'PULL', 5.00, 5.00, 'INSTALLED', @batch_id);

    -- Insert into SO_MFG_PARTS
    -- Sample data for staging_so_mfg_parts
    INSERT INTO staging_so_mfg_parts (
        ORDER_NO, QTY_PER_ASSEMBLY, QTY_COMPLETE, SO_DATE_ENTERED, SO_CLOSE_DATE,
        OPERATION_NO, LINE_ITEM_NO, MFG_PART_NO, CREATE_DATE, batch_id
    ) VALUES 
        ('VSY-1007', 29.00, 1.00, '2025-05-18T18:31:33.000', '2025-05-18T18:31:33.000',
         10, 10, '195-077-S018P_1', '2025-05-19T14:00:00.000', @batch_id),
        ('VSY-1007', 30.00, 2.00, '2025-05-18T18:31:33.000', '2025-05-18T18:31:33.000',
         20, 20, 'FAS02090-020_1', '2025-05-19T14:00:00.000', @batch_id);

    -- Insert into SOO
    -- Sample data for staging_soo
    INSERT INTO staging_soo (
        ORDER_NO, OP_ID, OPERATION_NO, OPERATION_DESCRIPTION, SOO_CLOSE_DATE,
        OP_START_DATE, OP_FINISH_DATE, LABOR_CLASS_NO, OP_BUDGET, CHARGE_ACTIVITY,
        WORK_CENTER_NO, batch_id
    ) VALUES 
        ('VSY-1007', 300000077262747, 10, 'Prefabrication of equipment', '2025-05-19T14:00:00.000',
         '2025-05-19T14:00:00.000', '2025-05-19T14:00:00.000', 'WD0', 55.00, '85H233T900', '85ME', @batch_id),
        ('VSY-1007', 300000077298222, 20, 'Assembly operation', '2025-05-19T14:00:00.000',
         '2025-05-19T14:00:00.000', '2025-05-19T14:00:00.000', 'SF0', 45.00, '85O244T100', '20F01', @batch_id);

    PRINT 'Sample data inserted successfully with batch ID: ' + @batch_id;
    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    PRINT 'Error occurred. Rolling back.';
    ROLLBACK TRANSACTION;
END CATCH