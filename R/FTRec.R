

#' 查询外贸对账单
#'
#' @param erp_token 第二个参数
#' @param FStartDate
#' @param FCustomerName
#' @param FEndDate
#' @param FSettleOrgNumber
#'
#' @return 两个数的和
#' @export
#'
#' @examples
#' FTRec_view
FTRec_view <- function(erp_token,FStartDate,FEndDate,FCustomerName,FSettleOrgNumber) {
  sql = paste0("
exec rds_proc_ForeignTradeStatement_view '",FStartDate,"','",FEndDate,"',N'",FCustomerName,"','",FSettleOrgNumber,"'

               ")
  res = tsda::sql_select2(token =erp_token ,sql = sql)
  return(res)

}
