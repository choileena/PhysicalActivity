
<!-- README.md is generated from README.Rmd. Please edit that file -->

# PhysicalActivity

<!-- badges: start -->

[![R-CMD-check](https://github.com/couthcommander/PhysicalActivity/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/couthcommander/PhysicalActivity/actions/workflows/R-CMD-check.yaml)
[![CRAN
status](https://www.r-pkg.org/badges/version/PhysicalActivity)](https://CRAN.R-project.org/package=PhysicalActivity)
<!-- badges: end -->

The goal of `PhysicalActivity` is to process accelerometer data for
physical activity measurement.

## Installation

You can install the development version of `PhysicalActivity` from
[GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("couthcommander/PhysicalActivity")
```

## Example

This is a basic example which shows you how to solve a common problem:

``` r
library(PhysicalActivity)
data(dataSec)
## mark data with 1-min epoch
head(dataSec)
#>             TimeStamp counts
#> 1 2007-08-01 07:01:00      1
#> 2 2007-08-01 07:01:01     65
#> 3 2007-08-01 07:01:02     43
#> 4 2007-08-01 07:01:03     38
#> 5 2007-08-01 07:01:04     36
#> 6 2007-08-01 07:01:05     59
mydata1m = dataCollapser(dataSec, TS = "TimeStamp", col = "counts", by = 60)
head(mydata1m)
#>             TimeStamp counts
#> 1 2007-08-01 07:01:00   1360
#> 2 2007-08-01 07:02:00   2078
#> 3 2007-08-01 07:03:00   3645
#> 4 2007-08-01 07:04:00    713
#> 5 2007-08-01 07:05:00    797
#> 6 2007-08-01 07:06:00    538
```

``` r
data1m = wearingMarking(dataset = mydata1m,
                       frame = 90, 
                       perMinuteCts = 1,
                       TS = "TimeStamp",
                       cts = "counts", 
                       streamFrame = NULL, 
                       allowanceFrame= 2, 
                       newcolname = "wearing")
head(data1m)
#>             TimeStamp counts wearing   weekday days
#> 1 2007-08-01 07:01:00   1360       w Wednesday    1
#> 2 2007-08-01 07:02:00   2078       w Wednesday    1
#> 3 2007-08-01 07:03:00   3645       w Wednesday    1
#> 4 2007-08-01 07:04:00    713       w Wednesday    1
#> 5 2007-08-01 07:05:00    797       w Wednesday    1
#> 6 2007-08-01 07:06:00    538       w Wednesday    1
sumVct(data1m, id="dataid")
#>       id      startTimeStamp        endTimeStamp days   weekday start  end
#> 1 dataid 2007-08-01 07:01:00 2007-08-01 23:59:00    1 Wednesday     1 1019
#> 2 dataid 2007-08-02 00:00:00 2007-08-02 23:59:00    2  Thursday  1020 2459
#> 3 dataid 2007-08-03 00:00:00 2007-08-03 01:04:00    3    Friday  2460 2524
#> 4 dataid 2007-08-03 05:52:00 2007-08-03 23:59:00    3    Friday  2812 3899
#> 5 dataid 2007-08-04 00:00:00 2007-08-04 01:09:00    4  Saturday  3900 3969
#>   duration
#> 1     1019
#> 2     1440
#> 3       65
#> 4     1088
#> 5       70
```
