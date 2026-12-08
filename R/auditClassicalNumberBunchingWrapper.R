#
# Copyright (C) 2013-2025 University of Amsterdam
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 2 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <http://www.gnu.org/licenses/>.
#

# This is a generated file. Don't change it!

#' Repeated Values Analysis
#'
#' This analysis analyzes the frequency with which values get repeated within a dataset (called “number-bunching”) to statistically identify whether the data were likely tampered with. Unlike Benford’s law this approach examines the entire number at once, not only the first or last digit (Simonsohn, 2019).
#' 
#' To determine whether the data show an excessive amount of bunching, the null hypothesis that the data do not contain an unexpected amount of repeated values is tested. To quantify what is expected, this test requires the assumption that the integer portions of the numbers are not associated with their decimal portions.
#'
#' @param avgFrequency, Compute the average frequency of the data.
#'    Defaults to \code{TRUE}.
#' @param confidence, The confidence level used. The confidence level is the complement of the audit risk: the risk that the user is willing to take to give an incorrect judgment about the population. For example, if you want to use an audit risk of 5%, this equals 95% confidence.
#' @param correlationTable, This table shows the correlation between the integer portions of the numbers and their decimal counterparts. To meet the required assumptions for this procedure, this correlation must be non-existent. This table also displays the correlation between the samples of the two simulation runs (average frequency and entropy).
#'    Defaults to \code{TRUE}.
#' @param entropy, Compute the entropy of the data.
#'    Defaults to \code{FALSE}.
#' @param explanatoryText, When checked, enables explanatory text in the analysis to help interpret the procedure and the statistical results.
#'    Defaults to \code{TRUE}.
#' @param noHeads, Indicate how many items labels to display.
#' @param noSamples, The number of samples to use for simulating the p value.
#' @param numberBunchingHistogram, Produces a histogram with a single bin for each observed value.
#'    Defaults to \code{FALSE}.
#' @param numberBunchingSimulationPlots, Produces a histogram of the expected average frequencies and / or entropy vs. the observed average frequency and / or entropy.
#'    Defaults to \code{FALSE}.
#' @param seed, Selects the seed for the random number generator in order to reproduce results.
#' @param shuffle, Indicate which decimals are shuffled in the analysis.
#' \itemize{
#'   \item \code{"last"}: Last decimal digit is shuffled.
#'   \item \code{"lasttwo"}: Last two decimal digits are shuffled.
#'   \item \code{"all"}: All decimal digits are shuffled.
#' }
#' @param summaryTable, Produces a table containing the count and the percentage for every unique value in the data set.
#'    Defaults to \code{FALSE}.
#' @param values, In this box the variable is selected whose digits should be analyzed for repeated values.
#' @param ... options that are not an argument of this function: the options of an older version of the
#'   analysis, to be used together with `version`. They are upgraded to the options of this version.
#' @export
auditClassicalNumberBunching <- function(
          data = NULL,
          version = "1",
          avgFrequency = TRUE,
          confidence = 0.95,
          correlationTable = TRUE,
          entropy = FALSE,
          explanatoryText = TRUE,
          noHeads = 0,
          noSamples = 500,
          numberBunchingHistogram = FALSE,
          numberBunchingSimulationPlots = FALSE,
          plotHeight = 320,
          plotWidth = 480,
          seed = 392,
          shuffle = "lasttwo",
          summaryTable = FALSE,
          values = list(types = list(), value = ""),
          ...) {

   options <- mget(setdiff(names(formals(sys.function())), "..."), envir = environment(), inherits = FALSE)
   options <- c(options, list(...))
   if (!all(nzchar(names(options))) || anyDuplicated(names(options)))
      stop("The extra options given to auditClassicalNumberBunching must be named, each name once.")
   if (...length() > 0L && missing(version))
      stop("auditClassicalNumberBunching has no option ", paste(names(list(...)), collapse = ", "), ". Options of an older version need the `version` they were written for.")
   options[["data"]] <- NULL
   options[["version"]] <- NULL


   if (!jaspBase::jaspResultsCalledFromJasp() && !is.null(data)) {
      jaspBase::storeDataSet(data)
   }

   optionsWithFormula <- c("values")
   for (name in optionsWithFormula) {
      if ((name %in% optionsWithFormula) && inherits(options[[name]], "formula")) options[[name]] = jaspBase::jaspFormula(options[[name]], data)   }

   # Options not given in the call get their default from the form, which can depend on the other options.
   options <- options[names(options) %in% names(match.call())[-1L]]
   return(jaspBase::runWrappedAnalysis("jaspAudit", "auditClassicalNumberBunching", "auditClassicalNumberBunching.qml", options, version, TRUE))
}