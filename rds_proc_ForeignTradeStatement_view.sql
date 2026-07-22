

-- exec rds_proc_ForeignTradeStatement_view '2025-01-01','2026-07-13',N'Joint Stock Company «LIKK»',''

alter proc rds_proc_ForeignTradeStatement_view (@FStartDate DATE,@FEndDate   DATE ,@FCustomerName  NVARCHAR(100),@FSettleOrgNumber NVARCHAR(100)) as
begin


-------------------------------清空表

-- 清空销售订单
truncate table rds_t_ForeignTradeStatement_salOrder_base;
-- 清空销售出库
truncate table rds_t_ForeignTradeStatement_salOutStock_base;
-- 销售退货
truncate table rds_t_ForeignTradeStatement_salReturnStock_base;
-- 应收单
truncate table rds_t_ForeignTradeStatement_arReceivable_base;
-- 收款单
truncate table rds_t_ForeignTradeStatement_arReceivebill_base;
-- 收款退款单
truncate table rds_t_ForeignTradeStatement_arRefundbill_base;

truncate table  rds_src_t_ForeignTradeStatement_base
truncate table  rds_t_ForeignTradeStatement



-- 销售订单
INSERT INTO rds_t_ForeignTradeStatement_salOrder_base
SELECT * FROM rds_vw_ForeignTradeStatement_salOrder_base
WHERE FCustomerName = @FCustomerName
AND FDate <= @FEndDate
-- AND FDate BETWEEN '2025-01-01' AND @FEndDate

-- 销售出库
INSERT INTO rds_t_ForeignTradeStatement_salOutStock_base
SELECT * FROM rds_vw_ForeignTradeStatement_salOutStock_base
WHERE FCustomerName = @FCustomerName
AND FDate <= @FEndDate
-- AND FDate BETWEEN '2025-01-01' AND @FEndDate

-- 销售退货
INSERT INTO rds_t_ForeignTradeStatement_salReturnStock_base
SELECT * FROM rds_vw_ForeignTradeStatement_salReturnStock_base
WHERE FCustomerName = @FCustomerName
AND FDate <= @FEndDate
-- AND FDate BETWEEN '2025-01-01' AND @FEndDate

-- 应收单
INSERT INTO rds_t_ForeignTradeStatement_arReceivable_base
SELECT * FROM rds_vw_ForeignTradeStatement_arReceivable_base
WHERE FCustomerName = @FCustomerName
  AND FDate BETWEEN '2025-01-01' AND @FEndDate;

-- 收款单
INSERT INTO rds_t_ForeignTradeStatement_arReceivebill_base
SELECT * FROM rds_vw_ForeignTradeStatement_arReceivebill_base
WHERE FCustomerName = @FCustomerName
  AND FDate BETWEEN '2025-01-01' AND @FEndDate;

-- 收款退款单
INSERT INTO rds_t_ForeignTradeStatement_arRefundbill_base
SELECT * FROM rds_vw_ForeignTradeStatement_arRefundbill_base
WHERE FCustomerName = @FCustomerName
  AND FDate BETWEEN '2025-01-01' AND @FEndDate;




  if @FSettleOrgNumber =''  or @FSettleOrgNumber is null
  begin

 --插入过程表
  insert into rds_src_t_ForeignTradeStatement_base
SELECT
    ROW_NUMBER() OVER (ORDER BY  FContractNo,FDate,FSettleOrgName,FDatasourceno ,FCustomerMaterialName   ) AS FNumber,
    FSettleOrgName,
    FCustomerName,
    FContractNo,
    FDataSourceNo,
    FBillType,
    FBillNo,
    FDate,
    FSettleCurrency,
    FCustomerMaterialName,
    FUnit,
    FPriceQty,
    FIsFreeQty,
    FIsFanliQty,
    FPriceTax,
    FAmount,
    FOutQty,
    FOutAmount,
    FInvoiceAmount,
    FAdjustAmount,
    FIsCrossCurrency,
    FReceiveAmount,
    FReceiveOriginalCurrency,
    FUnreceivedBalance,
    FUninvoicedBalance
FROM rds_vw_ForeignTradeStatement_All
where FCustomerName=@FCustomerName
ORDER BY FNumber;
end
 if @FSettleOrgNumber <>''
 begin
 insert into rds_src_t_ForeignTradeStatement_base
SELECT
    ROW_NUMBER() OVER (ORDER BY  FContractNo,FDate,FSettleOrgName,FDatasourceno ,FCustomerMaterialName     ) AS FNumber,
    FSettleOrgName,
    FCustomerName,
    FContractNo,
    FDataSourceNo,
    FBillType,
    FBillNo,
    FDate,
    FSettleCurrency,
    FCustomerMaterialName,
    FUnit,
    FPriceQty,
    FIsFreeQty,
    FIsFanliQty,
    FPriceTax,
    FAmount,
    FOutQty,
    FOutAmount,
    FInvoiceAmount,
    FAdjustAmount,
    FIsCrossCurrency,
    FReceiveAmount,
    FReceiveOriginalCurrency,
    FUnreceivedBalance,
    FUninvoicedBalance
FROM rds_vw_ForeignTradeStatement_All
where FSettleOrgName =(SELECT FNAME AS FSettleOrgName FROM takewiki_t_organization WHERE FNUMBER = @FSettleOrgNumber)
and  FCustomerName=@FCustomerName
ORDER BY FNumber;

end

--插入结果表
insert into rds_t_ForeignTradeStatement
SELECT
    FSettleOrgName,
    FCustomerName,
    FContractNo,
    FDataSourceNo,
    FBillType,
    FBillNo,
    FDate,
    FSettleCurrency,
    FCustomerMaterialName,
    FUnit,
    FPriceQty,
    FIsFreeQty,
    FIsFanliQty,
    FPriceTax,
    FAmount,
    FOutQty,
    FOutAmount,
    FInvoiceAmount,
    FAdjustAmount,
    FIsCrossCurrency,
    FReceiveAmount,
    FReceiveOriginalCurrency,
    -- 重新计算未收余额，覆盖原字段名
    SUM(FUnreceivedBalance + FOutAmount + FAdjustAmount - FReceiveOriginalCurrency)
        OVER (ORDER BY FNumber ROWS UNBOUNDED PRECEDING) AS FUnreceivedBalance,
    -- 重新计算未票余额，覆盖原字段名
    SUM(FUninvoicedBalance + FOutAmount - FInvoiceAmount)
        OVER (ORDER BY FNumber ROWS UNBOUNDED PRECEDING) AS FUninvoicedBalance
FROM rds_src_t_ForeignTradeStatement_base
ORDER BY FContractNo,FDate,FSettleOrgName,FDatasourceno ,FCustomerMaterialName ;






--查询结果表


SELECT
    FSettleOrgName AS 结算组织,
    FCustomerName AS 往来单位,
    FContractNo AS 合同号,
    FDataSourceNo AS 数据源编号,
    FBillType AS 单据类型,
    FBillNo AS 单据编号,
    FDate AS 单据日期,
    FSettleCurrency AS 结算币别,
    FCustomerMaterialName AS 客户物料名称,
    FUnit AS 单位,
    FPriceQty AS 订单数量,
    FIsFreeQty AS 赠送数,
    FIsFanliQty AS 返利数,
    FPriceTax AS 含税单价,
    FAmount AS 订单金额,
    FOutQty AS 出库数量,
    FOutAmount AS 出库金额,

    FAdjustAmount AS 调账金额,
    FIsCrossCurrency AS 是否跨币别核算,
    FReceiveAmount AS 收款金额,
    FReceiveOriginalCurrency AS 收款原币,
    FUnreceivedBalance AS 未收余额,
	FInvoiceAmount AS 开票金额,
    FUninvoicedBalance AS 未票余额,

    cast(GETDATE() as date) AS 操作日期
FROM rds_t_ForeignTradeStatement
WHERE FDate >= @FStartDate AND FCustomerName = FCustomerName
ORDER BY  FContractNo,FDate,FSettleOrgName,FDatasourceno ,FCustomerMaterialName


end










