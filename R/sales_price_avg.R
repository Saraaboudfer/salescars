#' Average sale price by group
#'
#' Average Price for each group in a column.
#'
#' @param df A data frame with a Price column.
#' @param group Column to group by, as a string.
#' @return A data frame with Group and AvgPrice.
#' @examples
#' sales_price_avg(car_data, "Make")
#' @export
sales_price_avg <- function(df,group) {

  #checking columns exist
  if(!group %in% names(df)) stop("Column not found: ", group)
  if(!"Price" %in% names(df)) stop("Needs Price column")

  #avg price per group
  prices <- tapply(df$Price, df[[group]], mean, na.rm = TRUE)

  data.frame(
    Group = names(prices),
    AvgPrice = as.numeric(prices),
    stringsAsFactors = FALSE
  )
}
