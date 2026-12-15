context("[Audit] Benford's Law")

options <- jaspTools::analysisOptions("auditClassicalBenfordsLaw")
options$values <- "value"
options$benfordsLawPlot <- TRUE
options$distribution <- "benford"
options$digits <- "first"
options$bayesFactorType <- "BF10"
options$matchTable <- TRUE
options$match <- 9
options$concentration <- 1
options$confidenceInterval <- TRUE
options$expectedCounts <- TRUE
options$robustnessPlot <- TRUE
options$sequentialPlot <- TRUE
set.seed(1)
results <- jaspTools::runAnalysis("auditClassicalBenfordsLaw", "sinoForest.csv", options)


test_that("Observed vs. Expected Relative Frequencies plot matches", {
  plotName <- results[["results"]][["benfordsLawContainer"]][["collection"]][["benfordsLawContainer_benfordsLawPlot"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "observed-vs-expected-relative-frequencies")
})

test_that("<b>Table 2.</b> Frequency Table results match", {
  table <- results[["results"]][["benfordsLawContainer"]][["collection"]][["benfordsLawContainer_benfordsLawTable"]]
  jaspTools::expect_snapshot_table(table, "table-2-frequency")
})

test_that("<b>Table 1.</b> Omnibus Test - Benford's Law results match", {
  table <- results[["results"]][["benfordsLawContainer"]][["collection"]][["benfordsLawContainer_benfordsLawTestTable"]]
  jaspTools::expect_snapshot_table(table, "table-1-omnibus-test-benford-s-law")
})

test_that("<b>Table 3.</b> Rows Matched to Leading Digit 9 results match", {
  table <- results[["results"]][["benfordsLawContainer"]][["collection"]][["benfordsLawContainer_matchTable"]]
  jaspTools::expect_snapshot_table(table, "table-3-rows-matched-to-leading-digit-9")
})

test_that("Bayes Factor Robustness Plot matches", {
  plotName <- results[["results"]][["benfordsLawContainer"]][["collection"]][["benfordsLawContainer_robustnessPlot"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "bayes-factor-robustness-plot")
})

test_that("Sequential Analysis Plot matches", {
  plotName <- results[["results"]][["benfordsLawContainer"]][["collection"]][["benfordsLawContainer_sequentialPlot"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "sequential-analysis-plot")
})
