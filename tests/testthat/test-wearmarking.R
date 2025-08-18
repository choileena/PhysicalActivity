test_that("wearMarking works", {
  data(dataSec)
  ## mark data with 1-min epoch
  head(dataSec)
  mydata1m = dataCollapser(dataSec, TS = "TimeStamp", col = "counts", by = 60)
  head(mydata1m)
  expect_s3_class(mydata1m, "data.frame")
  testthat::expect_true(
    all(diff(mydata1m$TimeStamp) == 1)
  )


  data1m = wearingMarking(dataset = mydata1m,
                          frame = 90,
                          perMinuteCts = 1,
                          TS = "TimeStamp",
                          cts = "counts",
                          streamFrame = NULL,
                          allowanceFrame= 2,
                          newcolname = "wearing")
  head(data1m)
  testthat::expect_equal(
    sum(data1m$wearing == "w"), 3682L
  )
  testthat::expect_equal(
    sum(data1m$wearing == "nw"), 287L
  )

})
