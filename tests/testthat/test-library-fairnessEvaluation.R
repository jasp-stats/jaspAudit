context("Library: fairnessEvaluation")

# This test file was auto-generated from a JASP example file.
# The JASP file is stored in inst/examples/.

test_that("auditClassicalFairness results match", {

  # Load from JASP example file
  jaspFile <- testthat::test_path("..", "..", "inst", "examples", "fairnessEvaluation.jasp")
  opts <- jaspTools::analysisOptions(jaspFile)
  dataset <- jaspTools::extractDatasetFromJASPFile(jaspFile)

  # Run analysis
  set.seed(1)
  results <- jaspTools::runAnalysis("auditClassicalFairness", dataset, opts)

  snapshotTableNode <- results[["results"]][["fairnessContainer"]][["collection"]][["fairnessContainer_comparisonsTable"]]
  table <- snapshotTableNode[["data"]]
  jaspTools::expect_snapshot_table(snapshotTableNode, "comparisons")

  snapshotTableNode <- results[["results"]][["fairnessContainer"]][["collection"]][["fairnessContainer_confusionTable"]]
  table <- snapshotTableNode[["data"]]
  jaspTools::expect_snapshot_table(snapshotTableNode, "confusion")

  snapshotTableNode <- results[["results"]][["fairnessContainer"]][["collection"]][["fairnessContainer_summaryTable"]]
  table <- snapshotTableNode[["data"]]
  jaspTools::expect_snapshot_table(snapshotTableNode, "summary")

})

