

#' 上传外贸收款调整单
#'
#' @param erp_token 第二个参数
#'
#' @return 两个数的和
#' @export
#'
#' @examples
#' arReceivebillAdjust_upload
arReceivebillAdjust_upload <- function(erp_token) {

  sql = paste0("
exec rds_proc_ForeignTradeStatement_arReceivebill_Adjust_upload

               ")
  res = tsda::sql_update2(token =erp_token ,sql_str  = sql)
  return(res)

}


#' 查看外贸收款调整单
#'
#' @param erp_token 第二个参数
#' @param FBillNo
#'
#' @return 两个数的和
#' @export
#'
#' @examples
#' arReceivebillAdjust_view
arReceivebillAdjust_view <- function(erp_token,FBillNo) {

  sql = paste0("
exec rds_proc_ForeignTradeStatement_arReceivebill_Adjust_view '",FBillNo,"'

               ")
  res = tsda::sql_select2(token =erp_token ,sql = sql)
  return(res)

}
