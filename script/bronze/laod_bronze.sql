/*
This procedure will load given csv file from External path to bronze layer
 */
-- Insert data into bronze layer from crm source
CREATE OR ALTER PROCEDURE bronze.load_bronze
AS
BEGIN
    DECLARE @start_time AS DATETIME, @end_time AS DATETIME, @batch_start_time AS DATETIME, @batch_end_time AS DATETIME;
    BEGIN TRY
        PRINT '=============================================';
        PRINT 'Loading Bronze Layer';
        PRINT '=============================================';
        PRINT 'Loading CRM table';
        PRINT '=============================================';
        SET @batch_start_time = GETDATE();
        SET @start_time = GETDATE();
        TRUNCATE TABLE bronze.crm_cust_info;
        BULK INSERT bronze.crm_cust_info FROM '/var/opt/mssql/import/crm/cust_info.csv'
            WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + 'seconds';
        PRINT '-------------------------------------------------------------------------------------------';
        SET @start_time = GETDATE();
        TRUNCATE TABLE bronze.crm_prd_info;
        BULK INSERT bronze.crm_prd_info FROM '/var/opt/mssql/import/crm/prd_info.csv'
            WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + 'seconds';
        PRINT '-------------------------------------------------------------------------------------------';
        SET @start_time = GETDATE();
        TRUNCATE TABLE bronze.crm_sales_details;
        BULK INSERT bronze.crm_sales_details FROM '/var/opt/mssql/import/crm/sales_details.csv'
            WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + 'seconds';
        PRINT '-------------------------------------------------------------------------------------------';
        -- Insert data into bronze layer from erp source
        PRINT '=============================================';
        PRINT 'Loading CRM table';
        PRINT '==============================================';
        SET @start_time = GETDATE();
        TRUNCATE TABLE bronze.erp_CUST_AZ12;
        --  -------------------------------------------
        BULK INSERT bronze.erp_CUST_AZ12 FROM '/var/opt/mssql/import/erp/CUST_AZ12.csv'
            WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + 'seconds';
        PRINT '-------------------------------------------------------------------------------------------';
        SET @start_time = GETDATE();
        TRUNCATE TABLE bronze.erp_LOC_A101;
        BULK INSERT bronze.erp_LOC_A101 FROM '/var/opt/mssql/import/erp/LOC_A101.csv'
            WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + 'seconds';
        PRINT '-------------------------------------------------------------------------------------------';
        SET @start_time = GETDATE();
        TRUNCATE TABLE bronze.erp_PX_CAT_G1V2;
        BULK INSERT bronze.erp_PX_CAT_G1V2 FROM '/var/opt/mssql/import/erp/PX_CAT_G1V2.csv'
            WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + 'seconds';
        PRINT '-------------------------------------------------------------------------------------------';
        SET @batch_end_time = GETDATE();
        PRINT '=============================================';
        PRINT 'Bronze Layer laoded';
        PRINT '>> Load Duration: ' + CAST (DATEDIFF(second, @batch_start_time, @batch_end_time) AS NVARCHAR) + 'seconds';
        PRINT '==============================================';
    END TRY
    BEGIN CATCH
        -- Start of catch statement
        PRINT '============================================';
        PRINT 'Error Message:' + ERROR_MESSAGE();
        PRINT 'Error Number:' + CAST (ERROR_NUMBER() AS NVARCHAR);
        PRINT 'Error State:' + CAST (ERROR_State() AS NVARCHAR);
        PRINT '===========================================';
    END CATCH
END
EXECUTE bronze.load_bronze ;