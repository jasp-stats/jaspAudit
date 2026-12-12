context("[Audit] True Value Estimation")

# Direct estimator

options <- jaspTools::analysisOptions("auditClassicalEstimation")
options$auditValues <- "Werkelijk"
options$bookValues <- "Waarde"
options$estimator <- "mpu"
options$populationSize <- 1000
options$populationValue <- 769458
options$requiredSampleSizeTable <- TRUE
options$requiredUncertainty <- 11000
options$explanatoryText <- TRUE
options$confidence <- 0.95
options$correlationPlot <- FALSE
set.seed(1)
results <- jaspTools::runAnalysis("auditClassicalEstimation", "estimation.csv", options)

test_that("Direct Estimator table results match", {
  table <- results[["results"]][["regressionTable"]]
  jaspTools::expect_snapshot_table(table, "direct-estimator")
})

test_that("Required Sample Size table results match", {
  table <- results[["results"]][["requiredSampleSizeTable"]]
  jaspTools::expect_snapshot_table(table, "required-sample-size")
})

# Difference estimator

options <- jaspTools::analysisOptions("auditClassicalEstimation")
options$auditValues <- "Werkelijk"
options$bookValues <- "Waarde"
options$estimator <- "difference"
options$populationSize <- 1000
options$populationValue <- 769458
options$requiredSampleSizeTable <- TRUE
options$requiredUncertainty <- 11000
options$explanatoryText <- TRUE
options$confidence <- 0.95
options$correlationPlot <- FALSE
set.seed(1)
results <- jaspTools::runAnalysis("auditClassicalEstimation", "estimation.csv", options)

test_that("Difference Estimator table results match", {
  table <- results[["results"]][["regressionTable"]]
  jaspTools::expect_snapshot_table(table, "difference-estimator")
})

test_that("Required Sample Size table results match", {
  table <- results[["results"]][["requiredSampleSizeTable"]]
  jaspTools::expect_snapshot_table(table, "required-sample-size-2")
})

# Ratio estimator

options <- jaspTools::analysisOptions("auditClassicalEstimation")
options$auditValues <- "Werkelijk"
options$bookValues <- "Waarde"
options$estimator <- "ratio"
options$populationSize <- 1000
options$populationValue <- 769458
options$requiredSampleSizeTable <- TRUE
options$requiredUncertainty <- 11000
options$explanatoryText <- TRUE
options$confidence <- 0.95
options$correlationPlot <- FALSE
set.seed(1)
results <- jaspTools::runAnalysis("auditClassicalEstimation", "estimation.csv", options)

test_that("Ratio Estimator table results match", {
  table <- results[["results"]][["regressionTable"]]
  jaspTools::expect_snapshot_table(table, "ratio-estimator")
})

test_that("Required Sample Size table results match", {
  table <- results[["results"]][["requiredSampleSizeTable"]]
  jaspTools::expect_snapshot_table(table, "required-sample-size-3")
})

# Regression estimator

options <- jaspTools::analysisOptions("auditClassicalEstimation")
options$auditValues <- "Werkelijk"
options$bookValues <- "Waarde"
options$estimator <- "regression"
options$populationSize <- 1000
options$populationValue <- 769458
options$requiredSampleSizeTable <- TRUE
options$requiredUncertainty <- 11000
options$explanatoryText <- TRUE
options$confidence <- 0.95
options$correlationPlot <- FALSE
set.seed(1)
results <- jaspTools::runAnalysis("auditClassicalEstimation", "estimation.csv", options)

test_that("Regression Estimator table results match", {
  table <- results[["results"]][["regressionTable"]]
  jaspTools::expect_snapshot_table(table, "regression-estimator")
})

test_that("Required Sample Size table results match", {
  table <- results[["results"]][["requiredSampleSizeTable"]]
  jaspTools::expect_snapshot_table(table, "required-sample-size-4")
})
