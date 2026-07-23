

#' 上传外贸调整单
#'
#' @param erp_token 第二个参数
#'
#' @return 两个数的和
#' @export
#'
#' @examples
#' Adjust_upload
Adjust_upload <- function(erp_token) {

  sql = paste0("
exec rds_proc_ForeignTradeStatement_Adjust_upload

               ")
  res = tsda::sql_update2(token =erp_token ,sql_str  = sql)
  return(res)

}


#' 查看外贸调整单
#'
#' @param erp_token 第二个参数
#' @param FBillNo
#'
#' @return 两个数的和
#' @export
#'
#' @examples
#' Adjust_view
Adjust_view <- function(erp_token,FBillNo) {

  sql = paste0("
exec rds_proc_ForeignTradeStatement_Adjust_view '",FBillNo,"'

               ")
  res = tsda::sql_select2(token =erp_token ,sql = sql)
  return(res)

}
