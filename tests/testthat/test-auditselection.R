context("[Audit] Selection")

### TEST 1: TAKING A MONETARY UNIT SAMPLE OF SIZE n = 200

options <- jaspTools::analysisOptions("auditSelection")
options$id <- "ID"
options$values <- "bookValue"
options$n <- 200
options$explanatoryText <- TRUE
options$tableSample <- TRUE
options$export_sample <- FALSE
options$file <- ""
options$units <- "values"
options$sampling_method <- "interval"
options$startMethod <- "fixedStart"
options$randomize <- FALSE
options$rank <- ""
options$tableDescriptives <- FALSE
options$tableSampleSort <- FALSE
options$start <- 1
options$name_indicator <- ""
options$seed <- 1
set.seed(1)
results <- jaspTools::runAnalysis("auditSelection", "BuildIt_Monetary.csv", options)


test_that("<b>Table 2.</b> Information about Monetary Interval Selection results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableInterval"]]
  jaspTools::expect_snapshot_table(table, "table-2-information-about-monetary-interval-selection")
})

test_that("<b>Table 3.</b> Selected Items results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSample"]]
  jaspTools::expect_snapshot_table(table, "table-3-selected-items")
})

test_that("<b>Table 1.</b> Selection Summary results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSelection"]]
  jaspTools::expect_snapshot_table(table, "table-1-selection-summary")
})

### Test 2: Taking a record sample of n = 200 using ID only

options <- jaspTools::analysisOptions("auditSelection")
options$id <- "ID"
options$values <- "bookValue"
options$n <- 200
options$explanatoryText <- TRUE
options$tableSample <- TRUE
options$tableDescriptives <- FALSE
options$tableSampleSort <- FALSE
options$export_sample <- FALSE
options$randomize <- FALSE
options$file <- ""
options$rank <- ""
options$units <- "items"
options$sampling_method <- "random"
options$name_indicator <- ""
options$seed <- 1
set.seed(1)
results <- jaspTools::runAnalysis("auditSelection", "BuildIt_Monetary.csv", options)


test_that("<b>Table 2.</b> Selected Items results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSample"]]
  jaspTools::expect_snapshot_table(table, "table-2-selected-items")
})

test_that("<b>Table 1.</b> Selection Summary results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSelection"]]
  jaspTools::expect_snapshot_table(table, "table-1-selection-summary-2")
})

### Test 3: Selection using auditRattle.csv data set

options <- jaspTools::analysisOptions("auditSelection")
options$id <- "ID"
options$values <- "Deductions"
options$explanatoryText <- TRUE
options$n <- 40
options$tableDescriptives <- TRUE
options$tableSampleSort <- FALSE
options$randomize <- FALSE
options$tableSample <- TRUE
options$units <- "values"
options$sampling_method <- "random"
options$file <- ""
options$rank <- ""
options$name_indicator <- ""
options$seed <- 1
set.seed(1)
results <- jaspTools::runAnalysis("auditSelection", "auditRattle.csv", options)


test_that("<b>Table 2.</b> Descriptive Statistics for Sample results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableDescriptives"]]
  jaspTools::expect_snapshot_table(table, "table-2-descriptive-statistics-for-sample")
})

test_that("<b>Table 3.</b> Selected Items results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSample"]]
  jaspTools::expect_snapshot_table(table, "table-3-selected-items-2")
})

test_that("<b>Table 1.</b> Selection Summary results match", {
  table <- results[["results"]][["selectionContainer"]][["collection"]][["selectionContainer_tableSelection"]]
  jaspTools::expect_snapshot_table(table, "table-1-selection-summary-3")
})
