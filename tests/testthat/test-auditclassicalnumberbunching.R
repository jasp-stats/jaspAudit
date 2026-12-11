context("[Audit] Repeated Values")

# The test here are taken directly from http://datacolada.org/77

### TEST 1: Study 2

options <- jaspTools::analysisOptions("auditClassicalNumberBunching")
options$values <- "Variable"
options$entropy <- TRUE
options$noSamples <- 1000
options$shuffle <- "lasttwo"
options$summaryTable <- TRUE
options$numberBunchingSimulationPlots <- TRUE
options$numberBunchingHistogram <- TRUE
options$noHeads <- 0
options$seed <- 1
set.seed(1)
results <- jaspTools::runAnalysis("auditClassicalNumberBunching", "numberBunching1.csv", options)


test_that("<b>Table 2.</b> Assumption Checks results match", {
  table <- results[["results"]][["numberBunchingContainer"]][["collection"]][["numberBunchingContainer_correlationTable"]]
  jaspTools::expect_snapshot_table(table, "table-2-assumption-checks")
})

test_that("Histogram of Individual Values plot matches", {
  plotName <- results[["results"]][["numberBunchingContainer"]][["collection"]][["numberBunchingContainer_numberBunchingHistogram"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "histogram-of-individual-values")
})

test_that("Observed vs. Expected Entropy plot matches", {
  plotName <- results[["results"]][["numberBunchingContainer"]][["collection"]][["numberBunchingContainer_numberBunchingPlotEntropy"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "observed-vs-expected-entropy")
})

test_that("Observed vs. Expected Average Frequency plot matches", {
  plotName <- results[["results"]][["numberBunchingContainer"]][["collection"]][["numberBunchingContainer_numberBunchingPlotFrequency"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "observed-vs-expected-average-frequency")
})

test_that("<b>Table 3.</b> Frequency Table results match", {
  table <- results[["results"]][["numberBunchingContainer"]][["collection"]][["numberBunchingContainer_numberBunchingTable"]]
  jaspTools::expect_snapshot_table(table, "table-3-frequency")
})

test_that("<b>Table 1.</b> Repeated Values Test results match", {
  table <- results[["results"]][["numberBunchingContainer"]][["collection"]][["numberBunchingContainer_numberBunchingTestTable"]]
  jaspTools::expect_snapshot_table(table, "table-1-repeated-values-test")
})

### TEST 2: Study 3

options <- jaspTools::analysisOptions("auditClassicalNumberBunching")
options$values <- "Variable"
options$noSamples <- 1000
options$entropy <- TRUE
options$shuffle <- "lasttwo"
options$summaryTable <- TRUE
options$numberBunchingSimulationPlots <- TRUE
options$numberBunchingHistogram <- TRUE
options$noHeads <- 0
options$seed <- 1
set.seed(1)
results <- jaspTools::runAnalysis("auditClassicalNumberBunching", "numberBunching2.csv", options)


test_that("<b>Table 2.</b> Assumption Checks results match", {
  table <- results[["results"]][["numberBunchingContainer"]][["collection"]][["numberBunchingContainer_correlationTable"]]
  jaspTools::expect_snapshot_table(table, "table-2-assumption-checks-2")
})

test_that("Histogram of Individual Values plot matches", {
  plotName <- results[["results"]][["numberBunchingContainer"]][["collection"]][["numberBunchingContainer_numberBunchingHistogram"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "histogram-of-individual-values-2")
})

test_that("Observed vs. Expected Entropy plot matches", {
  plotName <- results[["results"]][["numberBunchingContainer"]][["collection"]][["numberBunchingContainer_numberBunchingPlotEntropy"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "observed-vs-expected-entropy-2")
})

test_that("Observed vs. Expected Average Frequency plot matches", {
  plotName <- results[["results"]][["numberBunchingContainer"]][["collection"]][["numberBunchingContainer_numberBunchingPlotFrequency"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "observed-vs-expected-average-frequency-2")
})

test_that("<b>Table 3.</b> Frequency Table results match", {
  table <- results[["results"]][["numberBunchingContainer"]][["collection"]][["numberBunchingContainer_numberBunchingTable"]]
  jaspTools::expect_snapshot_table(table, "table-3-frequency-2")
})

test_that("<b>Table 1.</b> Repeated Values Test results match", {
  table <- results[["results"]][["numberBunchingContainer"]][["collection"]][["numberBunchingContainer_numberBunchingTestTable"]]
  jaspTools::expect_snapshot_table(table, "table-1-repeated-values-test-2")
})
