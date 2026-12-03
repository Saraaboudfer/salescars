#' Top Selling Car Models
#'
#' Returns top n models by units sold.
#'
#' @param df A data frame with Model and UnitsSold columns.
#' @param n How many models to return. Default is 5.
#' @return A data frame with the top models, sorted by UnitsSold.
#' @examples
#' best_sellers(car_data, 5)
#' @export
best_sellers <- function(df, n=5) {

  if(!"Model" %in% names(df)) stop("Need a Model column")
  if(!"UnitsSold" %in% names(df)) stop("Need a UnitsSold column")

  #sort units sold by largest amount first
  df <- df[order(-df$UnitsSold), ]

  #keep the important columns and top n rows
  df[1:n, c("Model", "Make", "UnitsSold")]
}

