#' Build car sales report
#'
#' Makes report object from the car sales data. The report has print and
#' plot methods so that you can see a quick summary or chart.
#'
#' @param df A data frame with Make and Price columns.
#' @return An object of class "sales_report".
#' @examples
#' report <- sales_report(car_data)
#' report
#' plot(report)
#' @export
sales_report <- function(df) {
  if(!"Price" %in% names(df)) stop("Need a Price column")
  if(!"Make" %in% names(df)) stop("Need a Make column")

  #avg price by make
  avg <- tapply(df$Price, df$Make, mean, na.rm = TRUE)

  out <- list(
    avg_price = data.frame(Make = names(avg), AvgPrice = as.numeric(avg)),
    total_cars = nrow(df),
    total_units = sum(df$UnitsSold, na.rm = TRUE)
  )
  class(out) <- "sales_report"
  out
}

#' Print method for sales_report
#'
#' @param x A sales_report object.
#' @param ... Extra arguments (not used).
#' @export
print.sales_report <- function(x, ...) {
  cat("Car Sales Report\n")
  cat("---------------\n")
  cat("Cars in data:", x$total_cars, "\n")
  cat("Total Units Sold:", x$total_units, "\n")
  cat("Average Price by Make:\n")
  print(x$avg_price)
  invisible(x)
}

#' Plot method for sales_report
#'
#' @param x A sales_report object.
#' @param ... Extra arguments (not used).
#' @importFrom graphics barplot
#' @export
plot.sales_report <- function(x, ...) {
  barplot(
    x$avg_price$AvgPrice,
    names.arg = x$avg_price$Make,
    main = "Average Price by Make",
    ylab = "Average Price",
    xlab = "Make"
  )
}
