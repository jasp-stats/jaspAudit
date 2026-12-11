context("Library: controlTestBayesian")

# This test file was auto-generated from a JASP example file.
# The JASP file is stored in inst/examples/.

test_that("auditBayesianWorkflow results match", {

  # Load from JASP example file
  jaspFile <- testthat::test_path("..", "..", "inst", "examples", "controlTestBayesian.jasp")
  opts <- jaspTools::analysisOptions(jaspFile)
  dataset <- jaspTools::extractDatasetFromJASPFile(jaspFile)

  # Run analysis
  set.seed(1)
  results <- jaspTools::runAnalysis("auditBayesianWorkflow", dataset, opts)

  snapshotTableNode <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_summaryTable"]]
  table <- snapshotTableNode[["data"]]
  jaspTools::expect_snapshot_table(snapshotTableNode, "summary")

  snapshotTableNode <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_tablePriorPosterior"]]
  table <- snapshotTableNode[["data"]]
  jaspTools::expect_snapshot_table(snapshotTableNode, "planning-prior-posterior")

  snapshotTableNode <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSelection"]]
  table <- snapshotTableNode[["data"]]
  jaspTools::expect_snapshot_table(snapshotTableNode, "selection-selection")

})

