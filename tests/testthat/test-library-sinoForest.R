context("Library: sinoForest")

# This test file was auto-generated from a JASP example file.
# The JASP file is stored in inst/examples/.

test_that("auditClassicalBenfordsLaw results match", {

  # Load from JASP example file
  jaspFile <- testthat::test_path("..", "..", "inst", "examples", "sinoForest.jasp")
  opts <- jaspTools::analysisOptions(jaspFile)
  dataset <- jaspTools::extractDatasetFromJASPFile(jaspFile)

  # Run analysis
  set.seed(1)
  results <- jaspTools::runAnalysis("auditClassicalBenfordsLaw", dataset, opts)

  plotName <- results[["results"]][["benfordsLawContainer"]][["collection"]][["benfordsLawContainer_benfordsLawPlot"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "analysis-1_figure-1_observed-vs-expected-relative-frequencies")

  snapshotTableNode <- results[["results"]][["benfordsLawContainer"]][["collection"]][["benfordsLawContainer_benfordsLawTable"]]
  table <- snapshotTableNode[["data"]]
  jaspTools::expect_snapshot_table(snapshotTableNode, "benfords-law")

  snapshotTableNode <- results[["results"]][["benfordsLawContainer"]][["collection"]][["benfordsLawContainer_benfordsLawTestTable"]]
  table <- snapshotTableNode[["data"]]
  jaspTools::expect_snapshot_table(snapshotTableNode, "benfords-law-test")

})

