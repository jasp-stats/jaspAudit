context("[Audit] UVB functionality")

# Reproduce results from manual

options <- jaspTools::analysisOptions("auditBayesianWorkflow")
options$bayesian <- TRUE
options$rank <- ""
options$min_precision_test <- TRUE
options$materiality_rel_val <- 0.02
options$tableBookDist <- FALSE
options$plotBookDist <- FALSE
options$min_precision_rel_val <- 0.02
options$critical_negative <- TRUE
options$ir <- "high"
options$cr <- "high"
options$car <- "high"
options$conf_level <- 0.95
options$max <- 5000
options$tablePrior <- FALSE
options$plotSampleSizes <- FALSE
options$startMethod <- "fixedStart"
options$plotPrior <- FALSE
options$start <- 1
options$tableTaints <- FALSE
options$plotPriorPredictive <- FALSE
options$tableDescriptives <- FALSE
options$materiality_test <- FALSE
options$id <- "Transaction"
options$values <- "Ist"
options$explanatoryText <- FALSE
options$by <- 5
options$separateMisstatement <- TRUE
options$samplingChecked <- TRUE
options$tableSample <- TRUE
options$tableSampleSort <- FALSE
options$evaluationChecked <- TRUE
options$values.audit <- "Soll"
options$tableCorrections <- TRUE
options$tableAssumptions <- TRUE
options$materiality_type <- "materiality_rel"
options$expected_type <- "expected_all"
options$likelihood <- "binomial"
options$prior_method <- "default"
options$critical_action <- "inspect"
options$display <- "percent"
options$units <- "values"
options$sampling_method <- "interval"
options$method <- "binomial"
options$area <- "two.sided"
options$tableAssumptionsConfidence <- 0.95
options$critical_name <- "Critical"
options$plotPosterior <- FALSE
options$plotPrior <- FALSE
options$plotPosteriorPredictive <- FALSE
options$plotObjectives <- FALSE
options$plotEstimates <- FALSE
options$plotScatter <- FALSE
options$tablePriorPosterior <- FALSE
options$indicator_col <- "SelectionResult"
options$variable_col <- "AuditResult"
options$annotation <- "continuous"
options$randomize <- FALSE
options$workflow <- TRUE
options$overallMateriality <- FALSE
set.seed(1)
results <- jaspTools::runAnalysis("auditBayesianWorkflow", "Case2.csv", options)


test_that("<b>Table 7.</b> Corrections to Population results match", {
  table <- results[["results"]][["conclusionContainer"]][["collection"]][["conclusionContainer_tableCorrections"]]
  jaspTools::expect_snapshot_table(table, "table-7-corrections-to-population")
})

test_that("<b>Table 6.</b> Assumption Checks results match", {
  table <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_assumptionTable"]]
  jaspTools::expect_snapshot_table(table, "table-6-assumption-checks")
})

test_that("<b>Table 5.</b> Evaluation Summary results match", {
  table <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_evaluationTable"]]
  jaspTools::expect_snapshot_table(table, "table-5-evaluation-summary")
})

test_that("<b>Table 1.</b> Planning Summary results match", {
  table <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_summaryTable"]]
  jaspTools::expect_snapshot_table(table, "table-1-planning-summary")
})

test_that("<b>Table 3.</b> Information about Monetary Interval Selection results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableInterval"]]
  jaspTools::expect_snapshot_table(table, "table-3-information-about-monetary-interval-selection")
})

test_that("<b>Table 4.</b> Selected Items results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSample"]]
  jaspTools::expect_snapshot_table(table, "table-4-selected-items")
})

test_that("<b>Table 2.</b> Selection Summary results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSelection"]]
  jaspTools::expect_snapshot_table(table, "table-2-selection-summary")
})

# Reproduce test case 1 from Excel

options <- jaspTools::analysisOptions("auditBayesianWorkflow")
options$bayesian <- TRUE
options$rank <- ""
options$min_precision_test <- TRUE
options$materiality_rel_val <- 0.02
options$tableBookDist <- FALSE
options$plotBookDist <- FALSE
options$min_precision_rel_val <- 0.02
options$critical_negative <- TRUE
options$ir <- "high"
options$cr <- "high"
options$car <- "high"
options$conf_level <- 0.95
options$max <- 5000
options$tablePrior <- FALSE
options$plotSampleSizes <- FALSE
options$startMethod <- "fixedStart"
options$plotPrior <- FALSE
options$start <- 1
options$tableTaints <- FALSE
options$plotPriorPredictive <- FALSE
options$tableDescriptives <- FALSE
options$materiality_test <- FALSE
options$id <- "ID"
options$values <- "IST"
options$explanatoryText <- FALSE
options$by <- 5
options$separateMisstatement <- TRUE
options$samplingChecked <- TRUE
options$tableSample <- TRUE
options$tableSampleSort <- FALSE
options$evaluationChecked <- FALSE
options$tableCorrections <- TRUE
options$tableAssumptions <- TRUE
options$materiality_type <- "materiality_rel"
options$expected_type <- "expected_all"
options$likelihood <- "binomial"
options$prior_method <- "default"
options$critical_action <- "inspect"
options$display <- "percent"
options$units <- "values"
options$sampling_method <- "interval"
options$method <- "binomial"
options$area <- "two.sided"
options$tableAssumptionsConfidence <- 0.95
options$critical_name <- "Critical"
options$plotPosterior <- FALSE
options$plotPrior <- FALSE
options$plotPosteriorPredictive <- FALSE
options$plotObjectives <- FALSE
options$plotEstimates <- FALSE
options$plotScatter <- FALSE
options$tablePriorPosterior <- FALSE
options$indicator_col <- "selected"
options$variable_col <- "auditResult"
options$annotation <- "continuous"
options$randomize <- FALSE
options$workflow <- TRUE
options$overallMateriality <- FALSE
set.seed(1)
results <- jaspTools::runAnalysis("auditBayesianWorkflow", "uvb-testcase1.csv", options)


test_that("<b>Table 1.</b> Planning Summary results match", {
  table <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_summaryTable"]]
  jaspTools::expect_snapshot_table(table, "table-1-planning-summary-2")
})

test_that("<b>Table 3.</b> Information about Monetary Interval Selection results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableInterval"]]
  jaspTools::expect_snapshot_table(table, "table-3-information-about-monetary-interval-selection-2")
})

test_that("<b>Table 4.</b> Selected Items results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSample"]]
  jaspTools::expect_snapshot_table(table, "table-4-selected-items-2")
})

test_that("<b>Table 2.</b> Selection Summary results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSelection"]]
  jaspTools::expect_snapshot_table(table, "table-2-selection-summary-2")
})

# Reproduce test case 2 from Excel

options <- analysisOptions("auditBayesianWorkflow")
options$bayesian <- TRUE
options$rank <- ""
options$min_precision_test <- TRUE
options$materiality_rel_val <- 0.02
options$tableBookDist <- FALSE
options$plotBookDist <- FALSE
options$min_precision_rel_val <- 0.02
options$critical_negative <- TRUE
options$ir <- "high"
options$cr <- "high"
options$car <- "high"
options$conf_level <- 0.95
options$max <- 5000
options$tablePrior <- FALSE
options$plotSampleSizes <- FALSE
options$startMethod <- "fixedStart"
options$plotPrior <- FALSE
options$start <- 1
options$tableTaints <- FALSE
options$plotPriorPredictive <- FALSE
options$tableDescriptives <- FALSE
options$materiality_test <- FALSE
options$id <- "ID"
options$values <- "IST"
options$explanatoryText <- FALSE
options$by <- 5
options$separateMisstatement <- TRUE
options$samplingChecked <- TRUE
options$tableSample <- TRUE
options$tableSampleSort <- FALSE
options$evaluationChecked <- FALSE
options$tableCorrections <- TRUE
options$tableAssumptions <- TRUE
options$materiality_type <- "materiality_rel"
options$expected_type <- "expected_all"
options$likelihood <- "binomial"
options$prior_method <- "default"
options$critical_action <- "inspect"
options$display <- "percent"
options$units <- "values"
options$sampling_method <- "interval"
options$method <- "binomial"
options$area <- "two.sided"
options$tableAssumptionsConfidence <- 0.95
options$critical_name <- "Critical"
options$plotPosterior <- FALSE
options$plotPrior <- FALSE
options$plotPosteriorPredictive <- FALSE
options$plotObjectives <- FALSE
options$plotEstimates <- FALSE
options$plotScatter <- FALSE
options$tablePriorPosterior <- FALSE
options$indicator_col <- "selected"
options$variable_col <- "auditResult"
options$annotation <- "continuous"
options$randomize <- FALSE
options$workflow <- TRUE
options$overallMateriality <- FALSE
set.seed(1)
results <- runAnalysis("auditBayesianWorkflow", "uvb-testcase2.csv", options)

test_that("<b>Table 1.</b> Planning Summary results match", {
  table <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_summaryTable"]]
  jaspTools::expect_snapshot_table(table, "table-1-planning-summary-3")
})

test_that("<b>Table 3.</b> Information about Monetary Interval Selection results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableInterval"]]
  jaspTools::expect_snapshot_table(table, "table-3-information-about-monetary-interval-selection-3")
})

test_that("<b>Table 4.</b> Selected Items results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSample"]]
  jaspTools::expect_snapshot_table(table, "table-4-selected-items-3")
})

test_that("<b>Table 2.</b> Selection Summary results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSelection"]]
  jaspTools::expect_snapshot_table(table, "table-2-selection-summary-3")
})

# Reproduce test case 3 from Excel

options <- jaspTools::analysisOptions("auditBayesianWorkflow")
options$bayesian <- TRUE
options$rank <- ""
options$min_precision_test <- TRUE
options$materiality_rel_val <- 0.02
options$tableBookDist <- FALSE
options$plotBookDist <- FALSE
options$min_precision_rel_val <- 0.02
options$critical_negative <- TRUE
options$ir <- "high"
options$cr <- "high"
options$car <- "high"
options$conf_level <- 0.95
options$max <- 5000
options$tablePrior <- FALSE
options$plotSampleSizes <- FALSE
options$startMethod <- "fixedStart"
options$plotPrior <- FALSE
options$start <- 1
options$tableTaints <- FALSE
options$plotPriorPredictive <- FALSE
options$tableDescriptives <- FALSE
options$materiality_test <- FALSE
options$id <- "TransactionID"
options$values <- "Ist"
options$explanatoryText <- FALSE
options$by <- 15
options$separateMisstatement <- TRUE
options$samplingChecked <- TRUE
options$tableSample <- TRUE
options$tableSampleSort <- FALSE
options$evaluationChecked <- FALSE
options$tableCorrections <- TRUE
options$tableAssumptions <- TRUE
options$materiality_type <- "materiality_rel"
options$expected_type <- "expected_all"
options$likelihood <- "binomial"
options$prior_method <- "default"
options$critical_action <- "inspect"
options$display <- "percent"
options$units <- "values"
options$sampling_method <- "interval"
options$method <- "binomial"
options$area <- "two.sided"
options$tableAssumptionsConfidence <- 0.85
options$critical_name <- "Critical"
options$plotPosterior <- FALSE
options$plotPrior <- FALSE
options$plotPosteriorPredictive <- FALSE
options$plotObjectives <- FALSE
options$plotEstimates <- FALSE
options$plotScatter <- FALSE
options$tablePriorPosterior <- FALSE
options$indicator_col <- "selected"
options$variable_col <- "auditResult"
options$annotation <- "continuous"
options$randomize <- FALSE
options$workflow <- TRUE
options$overallMateriality <- FALSE
set.seed(1)
results <- jaspTools::runAnalysis("auditBayesianWorkflow", "uvb-testcase3.csv", options)


test_that("<b>Table 1.</b> Planning Summary results match", {
  table <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_summaryTable"]]
  jaspTools::expect_snapshot_table(table, "table-1-planning-summary-4")
})

test_that("<b>Table 3.</b> Information about Monetary Interval Selection results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableInterval"]]
  jaspTools::expect_snapshot_table(table, "table-3-information-about-monetary-interval-selection-4")
})

test_that("<b>Table 4.</b> Selected Items results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSample"]]
  jaspTools::expect_snapshot_table(table, "table-4-selected-items-4")
})

test_that("<b>Table 2.</b> Selection Summary results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSelection"]]
  jaspTools::expect_snapshot_table(table, "table-2-selection-summary-4")
})

# Reproduce test case 4 from Excel

options <- jaspTools::analysisOptions("auditBayesianWorkflow")
options$bayesian <- TRUE
options$rank <- ""
options$min_precision_test <- TRUE
options$materiality_rel_val <- 0.02
options$tableBookDist <- FALSE
options$plotBookDist <- FALSE
options$min_precision_rel_val <- 0.02
options$critical_negative <- TRUE
options$ir <- "high"
options$cr <- "high"
options$car <- "high"
options$conf_level <- 0.95
options$max <- 5000
options$tablePrior <- FALSE
options$plotSampleSizes <- FALSE
options$startMethod <- "fixedStart"
options$plotPrior <- FALSE
options$start <- 1
options$tableTaints <- FALSE
options$plotPriorPredictive <- FALSE
options$tableDescriptives <- FALSE
options$materiality_test <- FALSE
options$id <- "Transaction.ID"
options$values <- "Ist"
options$explanatoryText <- FALSE
options$by <- 5
options$separateMisstatement <- TRUE
options$samplingChecked <- TRUE
options$tableSample <- TRUE
options$tableSampleSort <- FALSE
options$evaluationChecked <- FALSE
options$tableCorrections <- TRUE
options$tableAssumptions <- TRUE
options$materiality_type <- "materiality_rel"
options$expected_type <- "expected_all"
options$likelihood <- "binomial"
options$prior_method <- "default"
options$critical_action <- "inspect"
options$display <- "percent"
options$units <- "values"
options$sampling_method <- "interval"
options$method <- "binomial"
options$area <- "two.sided"
options$tableAssumptionsConfidence <- 0.95
options$critical_name <- "Critical"
options$plotPosterior <- FALSE
options$plotPrior <- FALSE
options$plotPosteriorPredictive <- FALSE
options$plotObjectives <- FALSE
options$plotEstimates <- FALSE
options$plotScatter <- FALSE
options$tablePriorPosterior <- FALSE
options$indicator_col <- "selected"
options$variable_col <- "auditResult"
options$annotation <- "continuous"
options$randomize <- FALSE
options$workflow <- TRUE
options$overallMateriality <- FALSE
set.seed(1)
results <- jaspTools::runAnalysis("auditBayesianWorkflow", "uvb-testcase4.csv", options)


test_that("<b>Table 1.</b> Planning Summary results match", {
  table <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_summaryTable"]]
  jaspTools::expect_snapshot_table(table, "table-1-planning-summary-5")
})

test_that("<b>Table 3.</b> Information about Monetary Interval Selection results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableInterval"]]
  jaspTools::expect_snapshot_table(table, "table-3-information-about-monetary-interval-selection-5")
})

test_that("<b>Table 4.</b> Selected Items results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSample"]]
  jaspTools::expect_snapshot_table(table, "table-4-selected-items-5")
})

test_that("<b>Table 2.</b> Selection Summary results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSelection"]]
  jaspTools::expect_snapshot_table(table, "table-2-selection-summary-5")
})

# Reproduce test case 5 from Excel

options <- jaspTools::analysisOptions("auditBayesianWorkflow")
options$bayesian <- TRUE
options$rank <- ""
options$min_precision_test <- TRUE
options$materiality_rel_val <- 0.02
options$tableBookDist <- FALSE
options$plotBookDist <- FALSE
options$min_precision_rel_val <- 0.02
options$critical_negative <- TRUE
options$ir <- "high"
options$cr <- "high"
options$car <- "high"
options$conf_level <- 0.95
options$max <- 5000
options$tablePrior <- FALSE
options$plotSampleSizes <- FALSE
options$startMethod <- "fixedStart"
options$plotPrior <- FALSE
options$start <- 1
options$tableTaints <- FALSE
options$plotPriorPredictive <- FALSE
options$tableDescriptives <- FALSE
options$materiality_test <- FALSE
options$id <- "Transaction.ID"
options$values <- "Ist"
options$explanatoryText <- FALSE
options$by <- 5
options$separateMisstatement <- TRUE
options$samplingChecked <- TRUE
options$tableSample <- TRUE
options$tableSampleSort <- FALSE
options$evaluationChecked <- FALSE
options$tableCorrections <- TRUE
options$tableAssumptions <- TRUE
options$materiality_type <- "materiality_rel"
options$expected_type <- "expected_all"
options$likelihood <- "binomial"
options$prior_method <- "default"
options$critical_action <- "inspect"
options$display <- "percent"
options$units <- "values"
options$sampling_method <- "interval"
options$method <- "binomial"
options$area <- "two.sided"
options$tableAssumptionsConfidence <- 0.95
options$critical_name <- "Critical"
options$plotPosterior <- FALSE
options$plotPrior <- FALSE
options$plotPosteriorPredictive <- FALSE
options$plotObjectives <- FALSE
options$plotEstimates <- FALSE
options$plotScatter <- FALSE
options$tablePriorPosterior <- FALSE
options$indicator_col <- "selected"
options$variable_col <- "auditResult"
options$annotation <- "continuous"
options$randomize <- FALSE
options$workflow <- TRUE
options$overallMateriality <- FALSE
set.seed(1)
results <- jaspTools::runAnalysis("auditBayesianWorkflow", "uvb-testcase5.csv", options)


test_that("<b>Table 1.</b> Planning Summary results match", {
  table <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_summaryTable"]]
  jaspTools::expect_snapshot_table(table, "table-1-planning-summary-6")
})

test_that("<b>Table 3.</b> Information about Monetary Interval Selection results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableInterval"]]
  jaspTools::expect_snapshot_table(table, "table-3-information-about-monetary-interval-selection-6")
})

test_that("<b>Table 4.</b> Selected Items results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSample"]]
  jaspTools::expect_snapshot_table(table, "table-4-selected-items-6")
})

test_that("<b>Table 2.</b> Selection Summary results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSelection"]]
  jaspTools::expect_snapshot_table(table, "table-2-selection-summary-6")
})

# Reproduce test case 6 from Excel

options <- jaspTools::analysisOptions("auditBayesianWorkflow")
options$bayesian <- TRUE
options$rank <- ""
options$min_precision_test <- TRUE
options$materiality_rel_val <- 0.02
options$tableBookDist <- FALSE
options$plotBookDist <- FALSE
options$min_precision_rel_val <- 0.02
options$critical_negative <- TRUE
options$ir <- "high"
options$cr <- "high"
options$car <- "high"
options$conf_level <- 0.95
options$max <- 5000
options$tablePrior <- FALSE
options$plotSampleSizes <- FALSE
options$startMethod <- "fixedStart"
options$plotPrior <- FALSE
options$start <- 1
options$tableTaints <- FALSE
options$plotPriorPredictive <- FALSE
options$tableDescriptives <- FALSE
options$materiality_test <- FALSE
options$id <- "Transaction.ID"
options$values <- "Ist"
options$explanatoryText <- FALSE
options$by <- 5
options$separateMisstatement <- TRUE
options$samplingChecked <- TRUE
options$tableSample <- TRUE
options$tableSampleSort <- FALSE
options$evaluationChecked <- FALSE
options$tableCorrections <- TRUE
options$tableAssumptions <- TRUE
options$materiality_type <- "materiality_rel"
options$expected_type <- "expected_all"
options$likelihood <- "binomial"
options$prior_method <- "default"
options$critical_action <- "inspect"
options$display <- "percent"
options$units <- "values"
options$sampling_method <- "interval"
options$method <- "binomial"
options$area <- "two.sided"
options$tableAssumptionsConfidence <- 0.95
options$critical_name <- "Critical"
options$plotPosterior <- FALSE
options$plotPrior <- FALSE
options$plotPosteriorPredictive <- FALSE
options$plotObjectives <- FALSE
options$variables <- list("steek")
options$plotEstimates <- FALSE
options$plotScatter <- FALSE
options$tablePriorPosterior <- FALSE
options$indicator_col <- "selected"
options$variable_col <- "auditResult"
options$annotation <- "continuous"
options$randomize <- FALSE
options$workflow <- TRUE
options$overallMateriality <- FALSE
set.seed(1)
results <- jaspTools::runAnalysis("auditBayesianWorkflow", "uvb-testcase6.csv", options)


test_that("<b>Table 1.</b> Planning Summary results match", {
  table <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_summaryTable"]]
  jaspTools::expect_snapshot_table(table, "table-1-planning-summary-7")
})

test_that("<b>Table 3.</b> Information about Monetary Interval Selection results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableInterval"]]
  jaspTools::expect_snapshot_table(table, "table-3-information-about-monetary-interval-selection-7")
})

test_that("<b>Table 4.</b> Selected Items results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSample"]]
  jaspTools::expect_snapshot_table(table, "table-4-selected-items-7")
})

test_that("<b>Table 2.</b> Selection Summary results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSelection"]]
  jaspTools::expect_snapshot_table(table, "table-2-selection-summary-7")
})
