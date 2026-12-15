# Keep named CSVs on the same jaspTools data loader as the original Data Library.
local({
  oldDirs <- jaspTools:::getPkgOption("data.dirs")
  jaspTools::setPkgOption("data.dirs", c(testthat::test_path("fixtures"), oldDirs))
  withr::defer(jaspTools::setPkgOption("data.dirs", oldDirs), envir = testthat::teardown_env())
})
