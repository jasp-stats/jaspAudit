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

#' Bayesian True Value Estimation
#'
#' The Bayesian estimation analysis allows the user to estimate the true value of a population on the basis of a sample.
#'
#' @param auditValues, A numeric variable that contains the audited (true) values of the items in the population.
#' @param bookValues, A numeric variable that contains the book (recorded) values of the items in the population.
#' @param confidence, The confidence level used. The confidence level is the complement of the audit risk: the risk that the user is willing to take to give an incorrect judgment about the population. For example, if you want to use an audit risk of 5%, this equals 95% confidence.
#' @param correlationPlot, Produces a scatter plot comparing the book values in the sample against their audit values. Items for which these two values do not match are colored in red.
#'    Defaults to \code{FALSE}.
#' @param estimator, The type of method used to estimate the true value of the population.
#' \itemize{
#'   \item \code{"mpu"}: The Bayesian direct estimator.
#'   \item \code{"difference"}: The Bayesian difference estimator.
#'   \item \code{"ratio"}: The Bayesian ratio estimator.
#'   \item \code{"regression"}: The Bayesian regression estimator.
#' }
#' @param explanatoryText, When checked, enables explanatory text in the analysis to help interpret the procedure and the statistical results.
#'    Defaults to \code{TRUE}.
#' @param populationSize, The total number of items (rows) in the population.
#' @param populationValue, The total number of units in the population. Note that the units can be items (rows) or monetary units (values) depending on the audit question.
#' @param priorAndPosteriorPlot, Produces a figure showing the prior and posterior distributions for the true population value.
#'    Defaults to \code{FALSE}.
#' @param priorKappa, The prior parameter for the implicit sample size of the mean.
#' @param priorMu, The prior parameter for the mean.
#' @param priorNu, The prior parameter for the implicit sample size of the variance.
#' @param priorSigma2, The prior parameter for the variance.
#' @param ... options that are not an argument of this function: the options of an older version of the
#'   analysis, to be used together with `version`. They are upgraded to the options of this version.
#' @export
auditBayesianEstimation <- function(
          data = NULL,
          version = "1",
          auditValues = list(types = list(), value = ""),
          bookValues = list(types = list(), value = ""),
          confidence = 0.95,
          correlationPlot = FALSE,
          estimator = "regression",
          explanatoryText = TRUE,
          plotHeight = 320,
          plotWidth = 480,
          populationSize = 0,
          populationValue = 0,
          priorAndPosteriorPlot = FALSE,
          priorKappa = 0,
          priorMu = 0,
          priorNu = -1,
          priorSetup = "priorDefault",
          priorSigma2 = 0,
          ...) {

   options <- mget(setdiff(names(formals(sys.function())), "..."), envir = environment(), inherits = FALSE)
   options <- c(options, list(...))
   if (!all(nzchar(names(options))) || anyDuplicated(names(options)))
      stop("The extra options given to auditBayesianEstimation must be named, each name once.")
   if (...length() > 0L && missing(version))
      stop("auditBayesianEstimation has no option ", paste(names(list(...)), collapse = ", "), ". Options of an older version need the `version` they were written for.")
   options[["data"]] <- NULL
   options[["version"]] <- NULL


   if (!jaspBase::jaspResultsCalledFromJasp() && !is.null(data)) {
      jaspBase::storeDataSet(data)
   }

   optionsWithFormula <- c("auditValues", "bookValues")
   for (name in optionsWithFormula) {
      if ((name %in% optionsWithFormula) && inherits(options[[name]], "formula")) options[[name]] = jaspBase::jaspFormula(options[[name]], data)   }

   # Options not given in the call get their default from the form, which can depend on the other options.
   options <- options[names(options) %in% names(match.call())[-1L]]
   return(jaspBase::runWrappedAnalysis("jaspAudit", "auditBayesianEstimation", "auditBayesianEstimation.qml", options, version, TRUE))
}