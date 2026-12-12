context("[Audit] Classical Fairness Workflow")

options <- analysisOptions("auditClassicalFairnessWorkflow")
options$alternative <- "two.sided"
options$comparisonsTable <- TRUE
options$concentration <- 1
options$conf_level <- 0.95
options$confusionTable <- TRUE
options$confusionTableProportions <- FALSE
options$confusionTableTransposed <- FALSE
options$evaluationChecked <- TRUE
options$explanatoryText <- TRUE
options$firstquestion <- "firstquestion_yes"
options$fourthquestion_caseA <- "fourthquestion_caseA_FP"
options$fourthquestion_caseB <- "fourthquestion_caseB_FP"
options$fourthquestion_caseC <- "fourthquestion_caseC_FP"
options$parityPlot <- TRUE
options$performanceTable <- TRUE
options$positive <- "yes"
options$posteriorPlot <- FALSE
options$predictions <- "Predicted"
options$privileged <- "Male"
options$protected <- "Gender"
options$robustnessPlot <- FALSE
options$secondquestion <- "secondquestion_correct"
options$seed <- 35
options$sequentialPlot <- FALSE
options$target <- "TwoYrRecidivism"
options$thirdquestion <- "thirdquestion_positive"
set.seed(1)
results <- runAnalysis("auditClassicalFairnessWorkflow", "compas.csv", options)


test_that("<b>Table 2.</b> Comparisons to Privileged (P) Group results match", {
  table <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_comparisonsTable"]]
  jaspTools::expect_snapshot_table(table, "table-2-comparisons-to-privileged-p-group")
})

test_that("<b>Table 4.</b> Confusion Matrix results match", {
  table <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_confusionTable"]]
  jaspTools::expect_snapshot_table(table, "table-4-confusion-matrix")
})

test_that("Parity Estimates Plot matches", {
  plotName <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_parityPlot"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "parity-estimates-plot")
})

test_that("<b>Table 3.</b> Model Performance results match", {
  table <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_performanceTable"]]
  jaspTools::expect_snapshot_table(table, "table-3-model-performance")
})

test_that("<b>Table 1.</b> Omnibus Test - Predictive rate parity results match", {
  table <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_summaryTable"]]
  jaspTools::expect_snapshot_table(table, "table-1-omnibus-test-predictive-rate-parity")
})
