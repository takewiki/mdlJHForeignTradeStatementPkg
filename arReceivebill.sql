
CREATE TABLE rds_t_ForeignTradeStatement_arReceivebill_Adjust(
	[FBillNo] [nvarchar](50) NULL,
	FIsMultiCurrency [nvarchar](20) NULL,
	FReceiveOriginalCurrency [decimal](23, 10) NULL
)



CREATE TABLE rds_t_ForeignTradeStatement_arReceivebill_Adjust_input(
	[FBillNo] [nvarchar](50) NULL,
	FIsMultiCurrency [nvarchar](20) NULL,
	FReceiveOriginalCurrency [decimal](23, 10) NULL
)


-- 上传调整单
create PROC rds_proc_ForeignTradeStatement_arReceivebill_Adjust_upload AS
BEGIN
    SET NOCOUNT ON;

    -- 删除已存在调整单（根据单据编号删除）
    DELETE FROM rds_t_ForeignTradeStatement_arReceivebill_Adjust
    WHERE FBillNo IN (SELECT FBillNo FROM rds_t_ForeignTradeStatement_arReceivebill_Adjust_input)

    -- 插入新的调整单数据
    INSERT INTO rds_t_ForeignTradeStatement_arReceivebill_Adjust
    SELECT * FROM rds_t_ForeignTradeStatement_arReceivebill_Adjust_input

    -- 清空输入表
    TRUNCATE TABLE rds_t_ForeignTradeStatement_arReceivebill_Adjust_input

END
GO

-- 查看调整单
CREATE PROC rds_proc_ForeignTradeStatement_arReceivebill_Adjust_view
    @FBillNo NVARCHAR(50) = NULL   -- 单据编号，可选参数
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        FBillNo AS 单据编号,
        FIsMultiCurrency AS 是否跨币别核算,
        FReceiveOriginalCurrency AS 收款原币金额
    FROM rds_t_ForeignTradeStatement_arReceivebill_Adjust
    WHERE
        (@FBillNo IS NULL OR @FBillNo = '' OR FBillNo = @FBillNo)
    ORDER BY FBillNo;  -- 按单据编号排序

END
GO
