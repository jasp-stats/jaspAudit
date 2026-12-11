context("[Audit] Bayesian True Value Estimation")

# Direct estimator

options <- jaspTools::analysisOptions("auditBayesianEstimation")
options$auditValues <- "Werkelijk"
options$bookValues <- "Waarde"
options$estimator <- "mpu"
options$populationSize <- 1000
options$populationValue <- 769458
options$priorSetup <- "priorDefault"
options$explanatoryText <- TRUE
options$confidence <- 0.95
options$correlationPlot <- FALSE
options$priorAndPosteriorPlot <- FALSE
set.seed(1)
results <- jaspTools::runAnalysis("auditBayesianEstimation", "estimation.csv", options)

test_that("Direct Estimator table results match", {
  table <- results[["results"]][["summaryTable"]]
  jaspTools::expect_snapshot_table(table, "direct-estimator")
})

# Difference estimator

options <- jaspTools::analysisOptions("auditBayesianEstimation")
options$auditValues <- "Werkelijk"
options$bookValues <- "Waarde"
options$estimator <- "difference"
options$populationSize <- 1000
options$populationValue <- 769458
options$priorSetup <- "priorCustom"
options$explanatoryText <- TRUE
options$confidence <- 0.95
options$correlationPlot <- FALSE
options$priorAndPosteriorPlot <- TRUE
options$priorMu <- -30
options$priorKappa <- 150
options$priorNu <- 150
options$priorSigma2 <- 5000
set.seed(1)
results <- jaspTools::runAnalysis("auditBayesianEstimation", "estimation.csv", options)

test_that("Prior and Posterior Distribution plot matches", {
  plotName <- results[["results"]][["posteriorPlot"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "prior-and-posterior-distribution")
})

test_that("Bayesian Difference Estimator table results match", {
  table <- results[["results"]][["summaryTable"]]
  jaspTools::expect_snapshot_table(table, "bayesian-difference-estimator")
})

# Ratio estimator

options <- jaspTools::analysisOptions("auditBayesianEstimation")
options$auditValues <- "Werkelijk"
options$bookValues <- "Waarde"
options$estimator <- "ratio"
options$populationSize <- 1000
options$populationValue <- 769458
options$priorSetup <- "priorDefault"
options$explanatoryText <- TRUE
options$confidence <- 0.95
options$correlationPlot <- FALSE
options$priorAndPosteriorPlot <- FALSE
set.seed(1)
results <- jaspTools::runAnalysis("auditBayesianEstimation", "estimation.csv", options)

test_that("Ratio Estimator table results match", {
  table <- results[["results"]][["summaryTable"]]
  jaspTools::expect_snapshot_table(table, "ratio-estimator")
})

# Regression estimator

options <- jaspTools::analysisOptions("auditBayesianEstimation")
options$auditValues <- "Werkelijk"
options$bookValues <- "Waarde"
options$estimator <- "regression"
options$populationSize <- 1000
options$populationValue <- 769458
options$priorSetup <- "priorDefault"
options$explanatoryText <- TRUE
options$confidence <- 0.95
options$correlationPlot <- FALSE
options$priorAndPosteriorPlot <- FALSE
set.seed(1)
results <- jaspTools::runAnalysis("auditBayesianEstimation", "estimation.csv", options)

test_that("Regression Estimator table results match", {
  table <- results[["results"]][["summaryTable"]]
  jaspTools::expect_snapshot_table(table, "regression-estimator")
})
