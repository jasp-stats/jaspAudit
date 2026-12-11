context("[Audit] Bayesian Planning")

### Test 1: Plan using the beta distribution

options <- jaspTools::analysisOptions("auditBayesianPlanning")
options$bayesian <- TRUE
options$area <- "less"
options$separateMisstatement <- FALSE
options$explanatoryText <- TRUE
options$materiality_test <- TRUE
options$materiality_rel_val <- 0.05
options$min_precision_test <- FALSE
options$ir <- "high"
options$car <- "high"
options$plotPriorPredictive <- TRUE
options$cr <- "high"
options$n_units <- 1000
options$tablePrior <- TRUE
options$plotPriorWithPosterior <- TRUE
options$plotPrior <- TRUE
options$plotSampleSizes <- TRUE
options$alpha <- 1
options$beta <- 1
options$max <- 5000
options$by <- 1
options$conf_level <- 0.95
options$expected_rel_val <- 0
options$expected_pop_rate <- 0
options$materiality_type <- "materiality_rel"
options$expected_type <- "expected_rel"
options$likelihood <- "binomial"
options$prior_method <- "param"
options$display <- "number"
set.seed(1)
dataset <- NULL
results <- jaspTools::runAnalysis("auditBayesianPlanning", dataset, options)


test_that("Across Probability Distributions (Current: Beta) plot matches", {
  plotName <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_decisionPlot"]][["collection"]][["planningContainer_decisionPlot_comparisonDistributions"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "across-probability-distributions-current-beta-")
})

test_that("Across Expected Errors (Current: 0) plot matches", {
  plotName <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_decisionPlot"]][["collection"]][["planningContainer_decisionPlot_comparisonErrors"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "across-expected-errors-current-0-")
})

test_that("Prior Predictive Distribution plot matches", {
  plotName <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_plotPredictive"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "prior-predictive-distribution-1")
})

test_that("Prior and Expected Posterior Distribution plot matches", {
  plotName <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_plotPriorAndPosterior"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "prior-and-expected-posterior-distribution")
})

test_that("<b>Table 1.</b> Planning Summary results match", {
  table <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_summaryTable"]]
  jaspTools::expect_snapshot_table(table, "table-1-planning-summary")
})

test_that("<b>Table 2.</b> Descriptive Statistics for Prior and Expected Posterior Distribution results match", {
  table <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_tablePriorPosterior"]]
  jaspTools::expect_snapshot_table(table, "table-2-descriptive-statistics-for-prior-and-expected-posterior-distribution")
})

### Test 2: Plan using the gamma distribution

options <- jaspTools::analysisOptions("auditBayesianPlanning")
options$bayesian <- TRUE
options$area <- "less"
options$separateMisstatement <- FALSE
options$materiality_test <- TRUE
options$materiality_abs_val <- 70161
options$n_units <- 1400000
options$tablePrior <- TRUE
options$plotPrior <- TRUE
options$plotSampleSizes <- FALSE
options$plotPriorWithPosterior <- TRUE
options$materiality_type <- "materiality_abs"
options$expected_type <- "expected_rel"
options$likelihood <- "poisson"
options$prior_method <- "arm"
options$cr <- "medium"
options$ir <- "high"
options$car <- "high"
options$conf_level <- 0.95
options$expected_rel_val <- 0
options$expected_pop_rate <- 0
options$explanatoryText <- TRUE
options$display <- "number"
options$max <- 5000
options$by <- 1
options$plotPriorPredictive <- FALSE
options$min_precision_test <- FALSE
set.seed(1)
dataset <- NULL
results <- jaspTools::runAnalysis("auditBayesianPlanning", dataset, options)


test_that("Prior and Expected Posterior Distribution plot matches", {
  plotName <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_plotPriorAndPosterior"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "prior-and-expected-posterior-distribution-2")
})

test_that("<b>Table 2.</b> Planning Summary results match", {
  table <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_summaryTable"]]
  jaspTools::expect_snapshot_table(table, "table-2-planning-summary")
})

test_that("<b>Table 3.</b> Descriptive Statistics for Prior and Expected Posterior Distribution results match", {
  table <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_tablePriorPosterior"]]
  jaspTools::expect_snapshot_table(table, "table-3-descriptive-statistics-for-prior-and-expected-posterior-distribution")
})

### Test 3: Plan using the beta-binomial distribution

options <- jaspTools::analysisOptions("auditBayesianPlanning")
options$bayesian <- TRUE
options$area <- "less"
options$separateMisstatement <- FALSE
options$materiality_test <- TRUE
options$materiality_abs_val <- 20
options$n_units <- 100
options$tablePrior <- TRUE
options$plotPrior <- TRUE
options$plotPriorWithPosterior <- TRUE
options$materiality_type <- "materiality_abs"
options$expected_type <- "expected_rel"
options$likelihood <- "hypergeometric"
options$prior_method <- "param"
options$conf_level <- 0.95
options$expected_rel_val <- 0
options$expected_pop_rate <- 0
options$explanatoryText <- TRUE
options$display <- "number"
options$max <- 5000
options$by <- 1
options$alpha <- 1
options$beta <- 1
options$ir <- "high"
options$cr <- "high"
options$car <- "high"
options$plotSampleSizes <- FALSE
options$plotPriorPredictive <- FALSE
options$min_precision_test <- FALSE
set.seed(1)
dataset <- NULL
results <- jaspTools::runAnalysis("auditBayesianPlanning", dataset, options)


test_that("Prior and Expected Posterior Distribution plot matches", {
  plotName <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_plotPriorAndPosterior"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "prior-and-expected-posterior-distribution-3")
})

test_that("<b>Table 1.</b> Planning Summary results match", {
  table <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_summaryTable"]]
  jaspTools::expect_snapshot_table(table, "table-1-planning-summary-2")
})

test_that("<b>Table 2.</b> Descriptive Statistics for Prior and Expected Posterior Distribution results match", {
  table <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_tablePriorPosterior"]]
  jaspTools::expect_snapshot_table(table, "table-2-descriptive-statistics-for-prior-and-expected-posterior-distribution-2")
})
