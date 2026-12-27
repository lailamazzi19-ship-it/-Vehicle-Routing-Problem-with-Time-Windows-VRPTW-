library(testthat)
source("../app.R", local = TRUE)
test_that("norm_path", {
  expect_equal(norm_path(' "C:\\data\\x.txt" '), "C:/data/x.txt")
})
test_that("couleur_cat", {
  expect_equal(couleur_cat("Exacte"), "seagreen")
  expect_equal(couleur_cat("Heuristique"), "steelblue")
})
