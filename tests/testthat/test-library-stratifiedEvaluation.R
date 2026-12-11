context("Library: stratifiedEvaluation")

# This test file was auto-generated from a JASP example file.
# The JASP file is stored in inst/examples/.

test_that("auditBayesianEvaluation results match", {

  # Load from JASP example file
  jaspFile <- testthat::test_path("..", "..", "inst", "examples", "stratifiedEvaluation.jasp")
  opts <- jaspTools::analysisOptions(jaspFile)
  dataset <- jaspTools::extractDatasetFromJASPFile(jaspFile)

  # Run analysis
  set.seed(1)
  results <- jaspTools::runAnalysis("auditBayesianEvaluation", dataset, opts)

  snapshotTableNode <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_evaluationTable"]]
  table <- snapshotTableNode[["data"]]
  jaspTools::expect_snapshot_table(snapshotTableNode, "evaluation")

  plotName <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_plotEstimates"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "analysis-1_figure-1_estimates")

  snapshotTableNode <- results[["results"]][["evaluationContainer"]][["collection"]][["evaluationContainer_tableStratum"]]
  table <- snapshotTableNode[["data"]]
  jaspTools::expect_snapshot_table(snapshotTableNode, "evaluation-stratum")

})

