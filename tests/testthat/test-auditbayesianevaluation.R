context("[Audit] Bayesian Evaluation")

### Test 1: Evaluation using summary statistics

options <- jaspTools::analysisOptions("auditBayesianEvaluation")
options$bayesian <- TRUE
options$materiality_test <- TRUE
options$materiality_rel_val <- 0.05
options$n_items <- 3500
options$n_units <- 1200000
options$dataType <- "stats"
options$stats <- TRUE
options$n <- 80
options$x <- 1
options$tablePriorPosterior <- TRUE
options$plotPosteriorWithPrior <- TRUE
options$plotPosterior <- TRUE
options$plotObjectives <- TRUE
options$cr <- "high"
options$expected_rel_val <- 0.0125
options$materiality_type <- "materiality_rel"
options$method <- "binomial"
options$area <- "less"
options$prior_method <- "default"
options$expected_type <- "expected_rel"
options$separateMisstatement <- FALSE
options$critical_negative <- TRUE
options$critical_action <- "inspect"
options$ir <- "high"
options$car <- "high"
options$conf_level <- 0.95
options$min_precision_test <- FALSE
options$min_precision_rel_val <- 0.02
options$explanatoryText <- TRUE
options$id <- ""
options$stratum <- ""
options$hurdle <- FALSE
options$tableTaints <- FALSE
options$tableAssumptions <- FALSE
options$plotPosteriorInfo <- FALSE
options$plotPosteriorPredictive <- FALSE
options$plotEstimates <- FALSE
options$plotScatter <- FALSE
options$tableCorrections <- FALSE
options$display <- "number"
set.seed(1)
dataset <- NULL
results <- jaspTools::runAnalysis("auditBayesianEvaluation", dataset, options)


test_that("<b>Table 1.</b> Evaluation Summary results match", {
  table <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_evaluationTable"]]
  jaspTools::expect_snapshot_table(table, "table-1-evaluation-summary")
})

test_that("Evaluation of Sampling Objectives plot matches", {
  plotName <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_plotObjectives"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "evaluation-of-sampling-objectives-1")
})

test_that("Prior and Posterior Distribution plot matches", {
  plotName <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_plotPriorAndPosterior"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "prior-and-posterior-distribution-1")
})

test_that("<b>Table 2.</b> Descriptive Statistics for Prior and Posterior Distribution results match", {
  table <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_tablePriorPosterior"]]
  jaspTools::expect_snapshot_table(table, "table-2-descriptive-statistics-for-prior-and-posterior-distribution")
})

### Test 2: Evaluation using correct / incorrect

options <- jaspTools::analysisOptions("auditBayesianEvaluation")
options$bayesian <- TRUE
options$materiality_test <- TRUE
options$materiality_rel_val <- 0.2
options$n_items <- 2000
options$n_units <- 2000
options$dataType <- "data"
options$id <- "ID"
options$values.audit <- "TARGET_Adjusted"
options$tablePriorPosterior <- TRUE
options$plotPosteriorInfo <- TRUE
options$plotPosteriorPredictive <- FALSE
options$plotPosteriorWithPrior <- TRUE
options$plotEstimates <- FALSE
options$plotPosterior <- TRUE
options$plotSequentialAnalysis <- TRUE
options$min_precision_rel_val <- 0.02
options$plotScatter <- FALSE
options$tableCorrections <- FALSE
options$plotObjectives <- TRUE
options$materiality_type <- "materiality_rel"
options$method <- "binomial"
options$area <- "two.sided"
options$prior_method <- "default"
options$expected_type <- "expected_rel"
options$display <- "number"
options$separateMisstatement <- FALSE
options$critical_negative <- TRUE
options$critical_action <- "inspect"
options$conf_level <- 0.95
options$ir <- "high"
options$cr <- "high"
options$car <- "high"
options$n <- 0
options$x <- 0
options$stratum <- ""
options$times <- ""
options$hurdle <- FALSE
options$tableTaints <- FALSE
options$tableAssumptions <- FALSE
options$expected_rel_val <- 0
options$min_precision_test <- FALSE
options$explanatoryText <- TRUE
set.seed(1)
results <- jaspTools::runAnalysis("auditBayesianEvaluation", "auditRattle.csv", options)


test_that("<b>Table 1.</b> Evaluation Summary results match", {
  table <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_evaluationTable"]]
  jaspTools::expect_snapshot_table(table, "table-1-evaluation-summary-2")
})

test_that("Evaluation of Sampling Objectives plot matches", {
  plotName <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_plotObjectives"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "evaluation-of-sampling-objectives-2")
})

test_that("Prior and Posterior Distribution plot matches", {
  plotName <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_plotPriorAndPosterior"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "prior-and-posterior-distribution-2")
})

test_that("Sequential Analysis plot matches", {
  plotName <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_sequentialAnalysisPlot"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "sequential-analysis-1")
})

test_that("<b>Table 2.</b> Descriptive Statistics for Prior and Posterior Distribution results match", {
  table <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_tablePriorPosterior"]]
  jaspTools::expect_snapshot_table(table, "table-2-descriptive-statistics-for-prior-and-posterior-distribution-2")
})

### Test 3: Evaluation using soll values

options <- jaspTools::analysisOptions("auditBayesianEvaluation")
options$bayesian <- TRUE
options$materiality_test <- TRUE
options$materiality_abs_val <- 70161
options$n_items <- 3500
options$n_units <- 1400000
options$id <- "ID"
options$values <- "bookValue"
options$dataType <- "data"
options$values.audit <- "auditValue"
options$times <- "selectionResult"
options$tablePriorPosterior <- TRUE
options$plotPosteriorWithPrior <- TRUE
options$plotPosterior <- TRUE
options$plotObjectives <- TRUE
options$plotSequentialAnalysis <- TRUE
options$cr <- "medium"
options$expected_rel_val <- 0.005
options$materiality_type <- "materiality_abs"
options$method <- "binomial"
options$prior_method <- "default"
options$area <- "less"
options$expected_type <- "expected_rel"
options$display <- "amount"
options$separateMisstatement <- FALSE
options$annotation <- "continuous"
options$critical_negative <- TRUE
options$critical_action <- "inspect"
options$ir <- "high"
options$car <- "high"
options$conf_level <- 0.95
options$min_precision_test <- FALSE
options$min_precision_rel_val <- 0.02
options$explanatoryText <- TRUE
options$stratum <- ""
options$pooling <- FALSE
options$hurdle <- FALSE
options$n <- 0
options$x <- 0
options$tableTaints <- FALSE
options$tableAssumptions <- FALSE
options$plotPosteriorInfo <- TRUE
options$plotPosteriorPredictive <- FALSE
options$plotEstimates <- FALSE
options$plotScatter <- FALSE
options$tableCorrections <- FALSE
set.seed(1)
results <- jaspTools::runAnalysis("auditBayesianEvaluation", testthat::test_path("test-auditClassicalWorkflow.csv"), options)


test_that("<b>Table 1.</b> Evaluation Summary results match", {
  table <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_evaluationTable"]]
  jaspTools::expect_snapshot_table(table, "table-1-evaluation-summary-3")
})

test_that("Evaluation of Sampling Objectives plot matches", {
  plotName <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_plotObjectives"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "evaluation-of-sampling-objectives-3")
})

test_that("Prior and Posterior Distribution plot matches", {
  plotName <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_plotPriorAndPosterior"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "prior-and-posterior-distribution-3")
})

test_that("Sequential Analysis plot matches", {
  plotName <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_sequentialAnalysisPlot"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "sequential-analysis-2")
})

test_that("<b>Table 2.</b> Descriptive Statistics for Prior and Posterior Distribution results match", {
  table <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_tablePriorPosterior"]]
  jaspTools::expect_snapshot_table(table, "table-2-descriptive-statistics-for-prior-and-posterior-distribution-3")
})
