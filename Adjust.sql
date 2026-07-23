--上传调整单
alter PROC rds_proc_ForeignTradeStatement_Adjust_upload AS
BEGIN

--删除已存在调整单

delete from rds_t_ForeignTradeStatement_arRefundbill_Adjust where fbillno in(select fbillno from rds_t_ForeignTradeStatement_arRefundbill_Adjust_input)

insert into rds_t_ForeignTradeStatement_arRefundbill_Adjust
select * from rds_t_ForeignTradeStatement_arRefundbill_Adjust_input

truncate table rds_t_ForeignTradeStatement_arRefundbill_Adjust_input

END

--查看调整单
CREATE PROC rds_proc_ForeignTradeStatement_Adjust_view
    @FBillNo NVARCHAR(100)   -- 补充数据类型，长度根据实际字段调整
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        FBillNo AS 单据编号,
        FSettleCurrency AS 币别,
        FReceiveAmount AS 应退金额,
        FReceiveOriginalCurrency AS 退款金额
    FROM rds_t_ForeignTradeStatement_arRefundbill_Adjust
    WHERE
        (@FBillNo IS NULL OR @FBillNo = '' OR FBillNo = @FBillNo);
END
