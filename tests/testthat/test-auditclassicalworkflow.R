context("[Audit] Classical Workflow")

options <- jaspTools::analysisOptions("auditClassicalWorkflow")
options$bayesian <- FALSE
options$id <- "ID"
options$values <- "bookValue"
options$samplingChecked <- TRUE
options$executionChecked <- TRUE
options$evaluationChecked <- TRUE
options$values.audit <- "auditValue"
options$dataType <- "data"
options$prior_method <- "arm"
options$annotation <- "continuous"
options$method <- "poisson"
options$area <- "less"
options$critical_action <- "inspect"
options$critical_name <- "Critical"
options$display <- "number"
options$expected_rel_val <- 0.025
options$expected_type <- "expected_rel"
options$likelihood <- "poisson"
options$materiality_abs_val <- 70161
options$materiality_test <- TRUE
options$materiality_type <- "materiality_abs"
options$plotBookDist <- TRUE
options$plotObjectives <- TRUE
options$plotScatter <- FALSE
options$startMethod <- "fixedStart"
options$rank <- ""
options$randomize <- FALSE
options$start <- 1
options$indicator_col <- "SelectionResult"
options$sampling_method <- "interval"
options$tableBookDist <- TRUE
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
options$plotEstimates <- FALSE
options$tableCorrections <- FALSE
options$plotErrorDist <- FALSE
options$workflow <- TRUE
options$overallMateriality <- FALSE
set.seed(1)
results <- jaspTools::runAnalysis("auditClassicalWorkflow", "test-workflow.csv", options)


test_that("<b>Table 5.</b> Evaluation Summary results match", {
  table <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_evaluationTable"]]
  jaspTools::expect_snapshot_table(table, "table-5-evaluation-summary")
})

test_that("Evaluation of Sampling Objectives plot matches", {
  plotName <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_plotObjectives"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "evaluation-of-sampling-objectives")
})

test_that("<b>Table 7.</b> Misstated Items results match", {
  table <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_tableTaints"]]
  jaspTools::expect_snapshot_table(table, "table-7-misstated-items")
})

test_that("<b>Table 3.</b> Planning Summary results match", {
  table <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_summaryTable"]]
  jaspTools::expect_snapshot_table(table, "table-3-planning-summary")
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
