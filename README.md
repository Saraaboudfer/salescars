
# salescars

The goal of salescars package is to work with car sales records. The data I
used is fabricated so there is no licensing issue.
The package has three main functions:
- `sales_price_avg()`: averages the sale price by a group (example: Make or Model)
- `best_sellers()`: shows the top selling models
- `sales_report()`: makes a report object you can print or plot


## Installation

You can install from GitHub:

    # install.packages("devtools")
    devtools::install_github("Saraaboudfer/salescars")


## Example

This is a basic example using the fabricated data:
  
    library(salescars)
  
    #average sale prices by make
    sales_price_avg(car_data, "Make")
  
    #top 5 best selling car models
    best_sellers(car_data, 5)
  
    #make car sales report
    report<- sales_report(car_data)
    report
  
  
## Disclosure
No tools or AI were used.

