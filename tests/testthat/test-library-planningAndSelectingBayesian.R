context("Library: planningAndSelectingBayesian")

# This test file was auto-generated from a JASP example file.
# The JASP file is stored in inst/examples/.

test_that("auditClassicalPlanning (analysis 1) results match", {

  # Load from JASP example file
  jaspFile <- testthat::test_path("..", "..", "inst", "examples", "planningAndSelectingBayesian.jasp")
  opts <- jaspTools::analysisOptions(jaspFile)[[1]]
  dataset <- jaspTools::extractDatasetFromJASPFile(jaspFile)

  # Run analysis
  set.seed(1)
  results <- jaspTools::runAnalysis("auditClassicalPlanning", dataset, opts)

  snapshotTableNode <- results[["results"]][["ARMcontainer"]][["collection"]][["ARMcontainer_table"]]
  table <- snapshotTableNode[["data"]]
  jaspTools::expect_snapshot_table(snapshotTableNode, "analysis-1-arm")

  snapshotTableNode <- results[["results"]][["planningContainer"]][["collection"]][["planningContainer_summaryTable"]]
  table <- snapshotTableNode[["data"]]
  jaspTools::expect_snapshot_table(snapshotTableNode, "analysis-1-summary")

})

test_that("auditSelection (analysis 2) results match", {

  # Load from JASP example file
  jaspFile <- testthat::test_path("..", "..", "inst", "examples", "planningAndSelectingBayesian.jasp")
  opts <- jaspTools::analysisOptions(jaspFile)[[2]]
  dataset <- jaspTools::extractDatasetFromJASPFile(jaspFile)

  # Run analysis
  set.seed(1)
  results <- jaspTools::runAnalysis("auditSelection", dataset, opts)

  snapshotTableNode <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableInterval"]]
  table <- snapshotTableNode[["data"]]
  jaspTools::expect_snapshot_table(snapshotTableNode, "analysis-2-selection-interval")

  snapshotTableNode <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSelection"]]
  table <- snapshotTableNode[["data"]]
  jaspTools::expect_snapshot_table(snapshotTableNode, "analysis-2-selection-selection")

})

