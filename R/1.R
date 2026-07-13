#' #' 查询外贸对账单组织名称
#' #'
#' #' @param erp_token
#' #' @param FNUMBER
#' #'
#' #' @return 两个数的和
#' #' @export
#' #'
#' #' @examples
#' #' FTRec_FSettleOrgName_view
#' FTRec_FSettleOrgName_view <- function(erp_token,FNUMBER) {
#'
#'   sql = paste0("
#'
#' select FNAME as FSettleOrgName from takewiki_t_organization where FNUMBER='",FNUMBER,"'
#'                ")
#'   res = tsda::sql_select2(token =erp_token ,sql = sql)
#'   return(res)
#'
#' }
#'
#' #' 清空外贸对账单数据源表
#' #'
#' #' @param erp_token
#' #'
#' #' @return 两个数的和
#' #' @export
#' #'
#' #' @examples
#' #' FTRec_basetable_truncate
#' FTRec_basetable_truncate <- function(erp_token) {
#'   #清空销售订单
#'   sql1 = paste0("  truncate table  rds_t_ForeignTradeStatement_salOrder_base   ")
#'   tsda::sql_delete2(token =erp_token ,sql_str = sql1)
#'
#'   #清空销售出库
#'   sql2 = paste0("  truncate table  rds_t_ForeignTradeStatement_salOutStock_base   ")
#'   tsda::sql_delete2(token =erp_token ,sql_str = sql2)
#'
#'   #销售退货
#'   sql3 = paste0("  truncate table  rds_t_ForeignTradeStatement_salReturnStock_base   ")
#'   tsda::sql_delete2(token =erp_token ,sql_str = sql3)
#'
#'   #应收单
#'   sql4 = paste0("  truncate table  rds_t_ForeignTradeStatement_arReceivable_base   ")
#'   tsda::sql_delete2(token =erp_token ,sql_str = sql4)
#'
#'   #收款单
#'   sql5 = paste0("  truncate table  rds_t_ForeignTradeStatement_arReceivebill_base   ")
#'   tsda::sql_delete2(token =erp_token ,sql_str = sql5)
#'
#'   #收款退款单
#'   sql6 = paste0("  truncate table  rds_t_ForeignTradeStatement_arRefundbill_base   ")
#'   tsda::sql_delete2(token =erp_token ,sql_str = sql6)
#'   print(1)
#'
#'   res =TRUE
#'   return(res)
#'
#' }
#'
#' #' 插入外贸对账单数据源表数据
#' #'
#' #' @param erp_token
#' #' @param FStartDate
#' #' @param FEndDate
#' #' @param FCustomerName
#' #' @param FSettleOrgName
#' #'
#' #' @return 两个数的和
#' #' @export
#' #'
#' #' @examples
#' #' FTRec_basetable_insert
#' FTRec_basetable_insert <- function(erp_token,FEndDate,FCustomerName,FSettleOrgName) {
#'
#'   #清空销售订单
#'   sql1 = paste0("  INSERT INTO rds_t_ForeignTradeStatement_salOrder_base
#' SELECT * FROM rds_vw_ForeignTradeStatement_salOrder_base
#' WHERE FCustomerName='",FCustomerName,"'   AND FDate BETWEEN '2025-01-01' AND '",FEndDate,"'  AND (FSettleOrgName = '",FSettleOrgName,"' OR '",FSettleOrgName,"' IS NULL OR '",FSettleOrgName,"' = '')  ")
#'   tsda::sql_insert2(token =erp_token ,sql_str = sql1)
#'
#'   #清空销售出库
#'   sql2 = paste0("  INSERT INTO rds_t_ForeignTradeStatement_salOutStock_base
#' SELECT * FROM rds_vw_ForeignTradeStatement_salOutStock_base
#' WHERE FCustomerName='",FCustomerName,"'   AND FDate BETWEEN '2025-01-01' AND '",FEndDate,"'  AND (FSettleOrgName = '",FSettleOrgName,"' OR '",FSettleOrgName,"' IS NULL OR '",FSettleOrgName,"' = '')  ")
#'   tsda::sql_insert2(token =erp_token ,sql_str = sql2)
#'
#'   #销售退货
#'   sql3 = paste0("  insert into rds_t_ForeignTradeStatement_salReturnStock_base
#' select * from rds_vw_ForeignTradeStatement_salReturnStock_base
#' WHERE FCustomerName='",FCustomerName,"'   AND FDate BETWEEN '2025-01-01' AND '",FEndDate,"'  AND (FSettleOrgName = '",FSettleOrgName,"' OR '",FSettleOrgName,"' IS NULL OR '",FSettleOrgName,"' = '')
#'   ")
#'   tsda::sql_insert2(token =erp_token ,sql_str = sql3)
#'
#'   #应收单
#'   sql4 = paste0(" INSERT INTO rds_t_ForeignTradeStatement_arReceivable_base
#' SELECT * FROM rds_vw_ForeignTradeStatement_arReceivable_base
#' WHERE FCustomerName='",FCustomerName,"'   AND FDate BETWEEN '2025-01-01' AND '",FEndDate,"'  AND (FSettleOrgName = '",FSettleOrgName,"' OR '",FSettleOrgName,"' IS NULL OR '",FSettleOrgName,"' = '')
#'    ")
#'   tsda::sql_insert2(token =erp_token ,sql_str = sql4)
#'
#'   #收款单
#'   sql5 = paste0("  INSERT INTO rds_t_ForeignTradeStatement_arReceivebill_base
#' SELECT * FROM rds_vw_ForeignTradeStatement_arReceivebill_base
#' WHERE FCustomerName='",FCustomerName,"'   AND FDate BETWEEN '2025-01-01' AND '",FEndDate,"'  AND (FSettleOrgName = '",FSettleOrgName,"' OR '",FSettleOrgName,"' IS NULL OR '",FSettleOrgName,"' = '')
#'    ")
#'   tsda::sql_insert2(token =erp_token ,sql_str = sql5)
#'
#'   #收款退款单
#'   sql6 = paste0(" INSERT INTO rds_t_ForeignTradeStatement_arRefundbill_base
#' SELECT * FROM rds_vw_ForeignTradeStatement_arRefundbill_base
#' WHERE FCustomerName='",FCustomerName,"'   AND FDate BETWEEN '2025-01-01' AND '",FEndDate,"'  AND (FSettleOrgName = '",FSettleOrgName,"' OR '",FSettleOrgName,"' IS NULL OR '",FSettleOrgName,"' = '')
#'
#'   ")
#'   tsda::sql_insert2(token =erp_token ,sql_str = sql6)
#'
#'   print(2)
#'
#'   res =TRUE
#'   return(res)
#'
#' }
#'
#'
#'
#'
#' #' 清空外贸对账单汇总表结果表
#' #'
#' #' @param erp_token
#' #'
#' #' @return 两个数的和
#' #' @export
#' #'
#' #' @examples
#' #' FTRec_ForeignTradeStatement_truncate
#' FTRec_ForeignTradeStatement_truncate <- function(erp_token) {
#'
#'   sql1 = paste0("
#' truncate table  rds_src_t_ForeignTradeStatement_base
#'                ")
#'   tsda::sql_delete2(token =erp_token ,sql_str  = sql1)
#'
#'   sql2 = paste0("
#' truncate table  rds_t_ForeignTradeStatement
#'                ")
#'   tsda::sql_delete2(token =erp_token ,sql_str  = sql2)
#'   res =TRUE
#'
#'   return(res)
#'
#' }
#'
#'
#'
#'
#' #' 插入外贸对账单汇总表
#' #'
#' #' @param erp_token
#' #'
#' #' @return 两个数的和
#' #' @export
#' #'
#' #' @examples
#' #' FTRec_ForeignTradeStatement_src_insert
#' FTRec_ForeignTradeStatement_src_insert <- function(erp_token) {
#'
#'   sql = paste0("
#' insert into rds_src_t_ForeignTradeStatement_base
#' SELECT
#'     ROW_NUMBER() OVER (ORDER BY  FSettleOrgName, FCustomerName, FContractNo, FDate, FBillNo, FCustomerMaterialName,FDatasourceno    ) AS FNumber,
#'     FSettleOrgName,
#'     FCustomerName,
#'     FContractNo,
#'     FDataSourceNo,
#'     FBillType,
#'     FBillNo,
#'     FDate,
#'     FSettleCurrency,
#'     FCustomerMaterialName,
#'     FUnit,
#'     FPriceQty,
#'     FIsFreeQty,
#'     FIsFanliQty,
#'     FPriceTax,
#'     FAmount,
#'     FOutQty,
#'     FOutAmount,
#'     FInvoiceAmount,
#'     FAdjustAmount,
#'     FIsCrossCurrency,
#'     FReceiveAmount,
#'     FReceiveOriginalCurrency,
#'     FUnreceivedBalance,
#'     FUninvoicedBalance
#' FROM rds_vw_ForeignTradeStatement_All
#' ORDER BY FNumber;
#'
#'                ")
#'   res = tsda::sql_delete2(token =erp_token ,sql_str  = sql)
#'
#'
#'
#'   return(res)
#'
#' }
#'
#'
#'
#'
#' #' 插入外贸对账单结果表
#' #'
#' #' @param erp_token
#' #'
#' #' @return 两个数的和
#' #' @export
#' #'
#' #' @examples
#' #' FTRec_ForeignTradeStatement_insert
#' FTRec_ForeignTradeStatement_insert <- function(erp_token) {
#'
#'   sql = paste0("
#'
#' insert into rds_t_ForeignTradeStatement
#' SELECT
#'     FSettleOrgName,
#'     FCustomerName,
#'     FContractNo,
#'     FDataSourceNo,
#'     FBillType,
#'     FBillNo,
#'     FDate,
#'     FSettleCurrency,
#'     FCustomerMaterialName,
#'     FUnit,
#'     FPriceQty,
#'     FIsFreeQty,
#'     FIsFanliQty,
#'     FPriceTax,
#'     FAmount,
#'     FOutQty,
#'     FOutAmount,
#'     FInvoiceAmount,
#'     FAdjustAmount,
#'     FIsCrossCurrency,
#'     FReceiveAmount,
#'     FReceiveOriginalCurrency,
#'     -- 重新计算未收余额，覆盖原字段名
#'     SUM(FUnreceivedBalance + FOutAmount + FAdjustAmount - FReceiveAmount)
#'         OVER (ORDER BY FNumber ROWS UNBOUNDED PRECEDING) AS FUnreceivedBalance,
#'     -- 重新计算未票余额，覆盖原字段名
#'     SUM(FUninvoicedBalance + FOutAmount - FInvoiceAmount)
#'         OVER (ORDER BY FNumber ROWS UNBOUNDED PRECEDING) AS FUninvoicedBalance
#' FROM rds_src_t_ForeignTradeStatement_base
#' ORDER BY FNumber;
#'
#'                ")
#'   res = tsda::sql_delete2(token =erp_token ,sql_str  = sql)
#'
#'
#'
#'   return(res)
#'
#' }
#'
#'
#'
#' #' 计算外贸对账单数据
#' #'
#' #' @param erp_token
#' #' @param FStartDate
#' #' @param FEndDate
#' #' @param FCustomerName
#' #' @param FSettleOrgName
#' #'
#' #' @return 两个数的和
#' #' @export
#' #'
#' #' @examples
#' #' FTRec_Calculate
#' FTRec_Calculate <- function(erp_token,FStartDate,FEndDate,FCustomerName,FSettleOrgName) {
#'   #清空表数据
#'   mdlJHForeignTradeStatementPkg::FTRec_basetable_truncate(erp_token =erp_token )
#'   mdlJHForeignTradeStatementPkg::FTRec_ForeignTradeStatement_truncate(erp_token = erp_token)
#'   #插入表数据
#'   mdlJHForeignTradeStatementPkg::FTRec_basetable_insert(erp_token = erp_token ,FEndDate = FEndDate,FCustomerName =FCustomerName ,FSettleOrgName =FSettleOrgName )
#'
#'   #插入汇总基础表
#'   mdlJHForeignTradeStatementPkg::FTRec_ForeignTradeStatement_src_insert(erp_token = erp_token)
#'   #插入结果表
#'
#'   mdlJHForeignTradeStatementPkg::FTRec_ForeignTradeStatement_insert(erp_token =erp_token )
#'
#'
#'   res =print("计算完成")
#'   return(res)
#'
#' }
#'
#'
#'
#' #' 查询外贸对账单
#' #'
#' #' @param erp_token 第二个参数
#' #' @param FStartDate
#' #' @param FCustomerName
#' #'
#' #' @return 两个数的和
#' #' @export
#' #'
#' #' @examples
#' #' FTRec_view
#' FTRec_view <- function(erp_token,FStartDate,FCustomerName) {
#'   sql = paste0("
#'
#' SELECT
#'     FSettleOrgName AS 结算组织,
#'     FCustomerName AS 往来单位,
#'     FContractNo AS 合同号,
#'     FDataSourceNo AS 数据源编号,
#'     FBillType AS 单据类型,
#'     FBillNo AS 单据编号,
#'     FDate AS 单据日期,
#'     FSettleCurrency AS 结算币别,
#'     FCustomerMaterialName AS 客户物料名称,
#'     FUnit AS 单位,
#'     FPriceQty AS 订单数量,
#'     FIsFreeQty AS 赠送数,
#'     FIsFanliQty AS 返利数,
#'     FPriceTax AS 含税单价,
#'     FAmount AS 订单金额,
#'     FOutQty AS 出库数量,
#'     FOutAmount AS 出库金额,
#'     FInvoiceAmount AS 开票金额,
#'     FAdjustAmount AS 调账金额,
#'     FIsCrossCurrency AS 是否跨币别核算,
#'     FReceiveAmount AS 收款金额,
#'     FReceiveOriginalCurrency AS 收款原币,
#'     FUnreceivedBalance AS 未收余额,
#'     FUninvoicedBalance AS 未票余额,
#'     getdate() as 操作日期
#' FROM rds_t_ForeignTradeStatement
#' where FDate>='",FStartDate,"' and FCustomerName='",FCustomerName,"'
#' ORDER BY FDataSourceNo, FSettleOrgName, FCustomerName, FContractNo, FDate, FBillNo
#'
#'
#'                ")
#'   res = tsda::sql_select2(token =erp_token ,sql = sql)
#'   return(res)
#'
#' }
