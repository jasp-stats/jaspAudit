context("Library: substantiveTestBayesian")

# This test file was auto-generated from a JASP example file.
# The JASP file is stored in inst/examples/.

test_that("auditBayesianWorkflow results match", {

  # Load from JASP example file
  jaspFile <- testthat::test_path("..", "..", "inst", "examples", "substantiveTestBayesian.jasp")
  opts <- jaspTools::analysisOptions(jaspFile)
  dataset <- jaspTools::extractDatasetFromJASPFile(jaspFile)

  # Run analysis
  set.seed(1)
  results <- jaspTools::runAnalysis("auditBayesianWorkflow", dataset, opts)

  snapshotTableNode <- results[["results"]][["ARMcontainer"]][["collection"]][["ARMcontainer_table"]]
  table <- snapshotTableNode[["data"]]
  jaspTools::expect_snapshot_table(snapshotTableNode, "arm")

  plotName <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_plotPriorAndPosterior"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "analysis-1_figure-1_prior-and-expected-posterior-distribution")

  snapshotTableNode <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_summaryTable"]]
  table <- snapshotTableNode[["data"]]
  jaspTools::expect_snapshot_table(snapshotTableNode, "summary")

  snapshotTableNode <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_tablePriorPosterior"]]
  table <- snapshotTableNode[["data"]]
  jaspTools::expect_snapshot_table(snapshotTableNode, "planning-prior-posterior")

  plotName <- results[["results"]][["procedureContainer"]][["collection"]][["procedureContainer_plotBookDist"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "analysis-1_figure-2_distribution-of-book-values")

  snapshotTableNode <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableInterval"]]
  table <- snapshotTableNode[["data"]]
  jaspTools::expect_snapshot_table(snapshotTableNode, "selection-interval")

  snapshotTableNode <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSelection"]]
  table <- snapshotTableNode[["data"]]
  jaspTools::expect_snapshot_table(snapshotTableNode, "selection-selection")

})

