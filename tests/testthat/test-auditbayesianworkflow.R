context("[Audit] Bayesian Workflow")

options <- jaspTools::analysisOptions("auditBayesianWorkflow")
options$bayesian <- TRUE
options$id <- "ID"
options$values <- "bookValue"
options$samplingChecked <- TRUE
options$executionChecked <- TRUE
options$evaluationChecked <- TRUE
options$values.audit <- "auditValue"
options$dataType <- "data"
options$annotation <- "continuous"
options$method <- "poisson"
options$area <- "less"
options$critical_action <- "inspect"
options$critical_name <- "Critical"
options$display <- "number"
options$randomize <- FALSE
options$rank <- ""
options$plotPriorWithPosterior <- TRUE
options$plotPosteriorWithPrior <- TRUE
options$expected_rel_val <- 0.025
options$expected_pop_rate <- 0.025
options$expected_type <- "expected_rel"
options$likelihood <- "poisson"
options$materiality_abs_val <- 70161
options$materiality_test <- TRUE
options$materiality_type <- "materiality_abs"
options$plotBookDist <- TRUE
options$plotObjectives <- TRUE
options$plotPosterior <- TRUE
options$plotPrior <- TRUE
options$plotScatter <- FALSE
options$prior_method <- "default"
options$startMethod <- "fixedStart"
options$start <- 1
options$indicator_col <- "SelectionResult"
options$sampling_method <- "interval"
options$separateMisstatement <- FALSE
options$tableBookDist <- TRUE
options$tablePrior <- TRUE
options$tablePriorPosterior <- TRUE
options$units <- "values"
options$variable_col <- "AuditResult"
options$explanatoryText <- TRUE
options$min_precision_test <- FALSE
options$critical_negative <- TRUE
options$ir <- "high"
options$cr <- "high"
options$car <- "high"
options$conf_level <- 0.95
options$min_precision_rel_val <- 0.02
options$plotSampleSizes <- FALSE
options$max <- 5000
options$by <- 1
options$tableDescriptives <- FALSE
options$tableSample <- FALSE
options$tableTaints <- TRUE
options$tableAssumptions <- FALSE
options$plotPosteriorInfo <- TRUE
options$plotPriorPredictive <- FALSE
options$plotPosteriorPredictive <- FALSE
options$plotEstimates <- FALSE
options$tableCorrections <- FALSE
options$workflow <- TRUE
options$overallMateriality <- FALSE
set.seed(1)
results <- jaspTools::runAnalysis("auditBayesianWorkflow", "test-workflow.csv", options)


test_that("<b>Table 6.</b> Evaluation Summary results match", {
  table <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_evaluationTable"]]
  jaspTools::expect_snapshot_table(table, "table-6-evaluation-summary")
})

test_that("Evaluation of Sampling Objectives plot matches", {
  plotName <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_plotObjectives"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "evaluation-of-sampling-objectives")
})

test_that("Prior and Posterior Distribution plot matches", {
  plotName <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_plotPriorAndPosterior"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "prior-and-posterior-distribution")
})

test_that("<b>Table 8.</b> Descriptive Statistics for Prior and Posterior Distribution results match", {
  table <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_tablePriorPosterior"]]
  jaspTools::expect_snapshot_table(table, "table-8-descriptive-statistics-for-prior-and-posterior-distribution")
})

test_that("<b>Table 9.</b> Misstated Items results match", {
  table <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_tableTaints"]]
  jaspTools::expect_snapshot_table(table, "table-9-misstated-items")
})

test_that("Prior and Expected Posterior Distribution plot matches", {
  plotName <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_plotPriorAndPosterior"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "prior-and-expected-posterior-distribution")
})

test_that("<b>Table 2.</b> Planning Summary results match", {
  table <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_summaryTable"]]
  jaspTools::expect_snapshot_table(table, "table-2-planning-summary")
})

test_that("<b>Table 3.</b> Descriptive Statistics for Prior and Expected Posterior Distribution results match", {
  table <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_tablePriorPosterior"]]
  jaspTools::expect_snapshot_table(table, "table-3-descriptive-statistics-for-prior-and-expected-posterior-distribution")
})

test_that("Distribution of Book Values plot matches", {
  plotName <- results[["results"]][["procedureContainer"]][["collection"]][["procedureContainer_plotBookDist"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "distribution-of-book-values")
})

test_that("<b>Table 1.</b> Descriptive Statistics for Book Values results match", {
  table <- results[["results"]][["procedureContainer"]][["collection"]][["procedureContainer_tableBookDist"]]
  jaspTools::expect_snapshot_table(table, "table-1-descriptive-statistics-for-book-values")
})

test_that("<b>Table 5.</b> Information about Monetary Interval Selection results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableInterval"]]
  jaspTools::expect_snapshot_table(table, "table-5-information-about-monetary-interval-selection")
})

test_that("<b>Table 4.</b> Selection Summary results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSelection"]]
  jaspTools::expect_snapshot_table(table, "table-4-selection-summary")
})
