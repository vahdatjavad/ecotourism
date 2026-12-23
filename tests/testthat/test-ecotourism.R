test_that("glowworms dataset loads and has expected structure", {
  data("glowworms", package = "ecotourism")

  expect_s3_class(glowworms, "tbl_df")
  expect_true(all(c("sci_name", "obs_lat", "obs_lon", "month") %in% names(glowworms)))
  expect_gt(nrow(glowworms), 0)
})

test_that("gouldian_finch year, month, and day match date with no missing values", {
  data("gouldian_finch", package = "ecotourism")

  expect_s3_class(gouldian_finch, "tbl_df")
  expect_false(anyNA(gouldian_finch$date))
  expect_false(anyNA(gouldian_finch$year))
  expect_false(anyNA(gouldian_finch$month))
  expect_false(anyNA(gouldian_finch$day))

  parsed <- as.POSIXlt(gouldian_finch$date)
  expect_equal(gouldian_finch$year, as.numeric(parsed$year + 1900))
  expect_equal(gouldian_finch$month, as.numeric(parsed$mon + 1))
  expect_equal(gouldian_finch$day, as.numeric(parsed$mday))
})
