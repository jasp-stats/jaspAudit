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

#' Benford's Law
#'
#' Benford's law states that the distribution of leading digits in a population naturally follows a certain distribution. In auditing, assessing whether a distribution of digits in the population conforms to Benford's law may provide additional evidence that the transactions in the population might need further investigation. Non-conformity to Benford's law does not necessarily indicate fraud. A Benford's law analysis should therefore only be used to acquire insight into whether a population might need further investigation.
#'
#' @param bayesFactorType, Choose which type of Bayes factor to display.
#' \itemize{
#'   \item \code{"BF10"}: Bayes factor to quantify evidence for the alternative hypothesis relative to the null hypothesis.
#'   \item \code{"BF01"}: Bayes factor to quantify evidence for the null hypothesis relative to the alternative hypothesis.
#'   \item \code{"logBF10"}: Natural logarithm of BF10.
#' }
#' @param benfordsLawPlot, Produces a figure that shows the observed distribution of digits in the population compared to the expected distribution under the Benford's law or the uniform distribution.
#'    Defaults to \code{FALSE}.
#' @param concentration, Specifies the concentration parameter for the Dirichlet prior.
#' @param confidence, The confidence level used. The confidence level is the complement of the audit risk: the risk that the user is willing to take to give an incorrect judgment about the population. For example, if you want to use an audit risk of 5%, this equals 95% confidence.
#' @param confidenceInterval, Produces the confidence interval for the point estimate of the relative frequencies.
#'    Defaults to \code{FALSE}.
#' @param digits, Specify which digits to extract from the data and test.
#' \itemize{
#'   \item \code{"first"}: Extract and test the first digit of the items against the specified reference distribution.
#'   \item \code{"firsttwo"}: Extract and test the first and second digit of the items against the specified reference distribution.
#'   \item \code{"last"}: Extract and test the last digit of the items against the specified reference distribution.
#' }
#' @param distribution, Choose the distribution to test against.
#' \itemize{
#'   \item \code{"benford"}: Test the specified digits against Benford's law.
#'   \item \code{"uniform"}: Test the specified digits against the uniform distribution.
#' }
#' @param expectedCounts, Produces the expected counts of the digits under the reference distribution.
#'    Defaults to \code{FALSE}.
#' @param explanatoryText, When checked, enables explanatory text in the analysis to help interpret the procedure and the statistical results.
#'    Defaults to \code{TRUE}.
#' @param match, For which digit should matched rows be displayed?
#' @param matchTable, Produces a table showing the rows matched to a certain digit.
#'    Defaults to \code{FALSE}.
#' @param robustnessPlot, Produces a figure that shows the robustness of the Bayes factor to the prior distribution.
#'    Defaults to \code{FALSE}.
#' @param sequentialPlot, Produces a figure that shows the Bayes factor as a function of the sample size.
#'    Defaults to \code{FALSE}.
#' @param summaryTable, Produces a table showing the relative frequency of the digits.
#'    Defaults to \code{TRUE}.
#' @param values, In this box the variable is selected whose digits should be tested against the reference distribution. The value zero (0) will be omitted from the data.
#' @param ... options that are not an argument of this function: the options of an older version of the
#'   analysis, to be used together with `version`. They are upgraded to the options of this version.
#' @export
auditClassicalBenfordsLaw <- function(
          data = NULL,
          version = "1",
          bayesFactorType = "BF10",
          benfordsLawPlot = FALSE,
          concentration = 1,
          confidence = 0.95,
          confidenceInterval = FALSE,
          digits = "first",
          distribution = "benford",
          expectedCounts = FALSE,
          explanatoryText = TRUE,
          match = 1,
          matchTable = FALSE,
          plotHeight = 320,
          plotWidth = 480,
          robustnessPlot = FALSE,
          sequentialPlot = FALSE,
          summaryTable = TRUE,
          values = list(types = list(), value = ""),
          ...) {

   options <- mget(setdiff(names(formals(sys.function())), "..."), envir = environment(), inherits = FALSE)
   options <- c(options, list(...))
   if (!all(nzchar(names(options))) || anyDuplicated(names(options)))
      stop("The extra options given to auditClassicalBenfordsLaw must be named, each name once.")
   if (...length() > 0L && missing(version))
      stop("auditClassicalBenfordsLaw has no option ", paste(names(list(...)), collapse = ", "), ". Options of an older version need the `version` they were written for.")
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
   return(jaspBase::runWrappedAnalysis("jaspAudit", "auditClassicalBenfordsLaw", "auditClassicalBenfordsLaw.qml", options, version, TRUE))
}