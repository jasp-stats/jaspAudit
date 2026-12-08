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

#' Bayesian Planning
#'
#' The Bayesian planning analysis allows the user to calculate a minimum sample size given a set of sampling objectives and summary statistics of the population. Note that when you have access to the raw population data you may want to use the audit workflow, an analysis that guides you through the sampling process.
#' 
#' ![Audit sampling workflow](%HELP_FOLDER%/img/workflowPlanning.png)
#' 
#' Please see the manual of the Audit module (read [here](https://koenderks.github.io/jaum/)) for more detailed information about this analysis.
#'
#' @param alpha, The α parameter of the prior distribution.
#' @param beta, The β parameter of the prior distribution.
#' @param by, The increment alows you to limit the possible sample sizes to a multiple of its value. For example, an increment of 5 allows only sample sizes of 5, 10, 15, 20, 25, etc.
#' @param car, A category or probability for the analytical risk. Analytical risk is defined as the the risk that a material misstatement will not be discovered by the auditor through analytical procedures.
#' @param carCustom, The percentage that corresponds with the analytical risk probability.
#' @param conf_level, The confidence level used. The confidence level is the complement of the audit risk: the risk that the user is willing to take to give an incorrect judgment about the population. For example, if you want to use an audit risk of 5%, this equals 95% confidence.
#' @param cr, A category or probability for the internal control risk. Control risk is defined as the risk of a material misstatement in the financial statements arising due to absence or failure in the operation of relevant controls of the auditee.
#' @param crCustom, The percentage that corresponds with the control risk probability.
#' @param display, Choose how to display numbers in tables and figures.
#' \itemize{
#'   \item \code{"number"}: Display numbers as numeric values.
#'   \item \code{"percent"}: Display numbers as percentages.
#'   \item \code{"amount"}: Display numbers as monetary units.
#' }
#' @param expected_abs_val, The number of expected misstatements in the sample.
#' @param expected_pop_rate, Enter the a priori most likely misstatement rate as a percentage.
#' @param expected_rel_val, The percentage of expected misstatements in the sample.
#' @param expected_type, The expected misstatements are the tolerable misstatements that can be found in the sample while still achieving the conditions outlined in the sampling objectives. It is advised to set this value conservatively to minimize the probability of the observed misstatements exceeding the expected misstatements, which would imply that insufficient work has been done in the end.
#' \itemize{
#'   \item \code{"expected_rel"}: Enter the expected misstatements as a percentage relative to the total size of the sample.
#'   \item \code{"expected_abs"}: Enter the expected misstatements as an absolute value.
#'   \item \code{"expected_all"}: Do not make an assumption about the expected misstatements in the sample.
#' }
#' @param explanatoryText, When checked, enables explanatory text in the analysis to help interpret the procedure and the statistical results.
#'    Defaults to \code{TRUE}.
#' @param ir, A category or probability for the inherent risk. Inherent risk is defined as the risk of material misstatement posed by an error or omission in a financial statement due to a factor other than a failure of internal control.
#' @param irCustom, The percentage that corresponds with the inherent risk probability.
#' @param likelihood, The likelihood is a function that relates the statistical model to the observed data. Specifically, it quantifies the probability of observing the data given the parameters of the model.
#' \itemize{
#'   \item \code{"hypergeometric"}: The hypergeometric distribution assumes a finite population size and is therefore generally used when the population size is small. It is a probability distribution that models the number of errors (*K*) in the population as a function of the population size (*N*), the number of observed found errors (*k*) and the number of correct transactions (*n*). In a Bayesian analysis, the conjugate prior for the hypergeometric likelihood is the beta-binomial distribution.
#'   \item \code{"binomial"}: The binomial distribution assumes an infinite population size and is therefore generally used when the population size is large. It is a probability distribution that models the rate of misstatement (*θ*) as a function of the observed number of errors (*k*) and the number of correct transactions (*n - k*). In a Bayesian analysis, the conjugate prior for the binomial likelihood is the beta distribution.
#'   \item \code{"poisson"}: The Poisson distribution assumes an infinite population size and is therefore generally used when the population size is large. It is a probability distribution that models the rate of misstatement (*θ*) as a function of the observed sample size (*n*) and the sum of the proportional errors (*t*). In a Bayesian analysis, the conjugate prior for the Poisson likelihood is the gamma distribution.
#' }
#' @param materiality_abs_val, The value associated with the performance materiality.
#' @param materiality_rel_val, The percentage associated with the performance materiality.
#' @param materiality_test, The performance materiality, also known the intolerable deviation rate or intolerable misstatement (sometimes tolerable deviation rate or misstatement), is a value established by the auditor that is below, or equal to, the overall materiality of the financial statements. Typically in an audit, the performance materiality is set lower than the overall materiality to reduce the chance that the total of undetected misstatements exceeds the materiality of the financial statements as a whole. In this analysis, the performance materiality represents the lowest unacceptable level of misstatement in the population being tested. By enabling this sampling objective, you can design a sample to determine whether the population as a whole contain misstatements that are deemed material (i.e. are greater or equal to the performance materiality) while respecting a certain audit risk (1 - confidence level). The value of the performance materiality affects the minimum sample size. A lower performance materiality requires a relatively larger minimum sample size to reduce the audit risk to an acceptably low level, while a higher performance materiality requires a relatively smaller sample size to reduce the audit risk to an acceptably low level.
#'    Defaults to \code{TRUE}.
#' @param materiality_type, Specify how the performance materiality is defined.
#' \itemize{
#'   \item \code{"materiality_rel"}: Specify the performance materiality as a percentage relative to the total number of units in the population.
#'   \item \code{"materiality_abs"}: Specify the performance materiality as an absolute value in monetary units.
#' }
#' @param max, The maximum sample size after which the algorithm terminates.
#' @param min_precision_rel_val, The percentage associated with the minimum precision.
#' @param min_precision_test, The precision is a measure of how much uncertainty there is in the estimate of the misstatement in the population at a given level of sampling risk. Typically in an audit, the precision is used to determine if enough work has been performed to effectively estimate the misstatement in the population. In this analysis, the precision represents the difference between the estimated most likely misstatement in the population and the upper bound of the misstatement in the population. By enabling this sampling objective, you can design a sample that minimizes the difference between the estimated most likely misstatement and the upper bound of the misstatement to a certain percentage. The value of the minimum precision affects the minimum sample size. A smaller minimum required precision will result in a larger sample size, while a higher minimum required precision will result in a smaller sample size.
#'    Defaults to \code{FALSE}.
#' @param n_items, The total number of items (rows) in the population.
#' @param n_prior, The number of sampling units audited through an earlier sample.
#' @param n_units, The total number of units in the population. Note that the units can be items (rows) or monetary units (values) depending on the audit question.
#' @param plotBookDist, Produces a histogram of the *Book Value* column in the data set.
#'    Defaults to \code{FALSE}.
#' @param plotErrorDist, Produces a figure that displays the probability distribution implied by the input options and the calculated sample size.
#'    Defaults to \code{FALSE}.
#' @param plotPrior, Produces a figure that shows the prior distribution.
#'    Defaults to \code{FALSE}.
#' @param plotPriorPredictive, Produces a figure that shows the predictions of the prior distribution on the data level for the intended sample.
#'    Defaults to \code{FALSE}.
#' @param plotPriorWithPosterior, Produces a figure that shows the prior distribution and the intended posterior distribution.
#'    Defaults to \code{TRUE}.
#' @param plotSampleSizes, Produces a plot that compares the sample size 1) across probability distributions, and 2) across the number of expected errors in the sample.
#'    Defaults to \code{FALSE}.
#' @param prior_method, Indicate the type of available audit information that should be incorporated into the prior distribution.
#' @param tableBookDist, Produces a table showing descriptive statistics of the *Book Value* column in the data set.
#'    Defaults to \code{FALSE}.
#' @param tablePrior, Produces a table that shows statistics for the prior distribution and the posterior distribution.
#'    Defaults to \code{FALSE}.
#' @param x_prior, The number of misstatements found through an earlier sample.
#' @param ... options that are not an argument of this function: the options of an older version of the
#'   analysis, to be used together with `version`. They are upgraded to the options of this version.
#' @export
auditBayesianPlanning <- function(
          data = NULL,
          version = "1",
          alpha = 1,
          area = "less",
          bayesian = TRUE,
          beta = 1,
          by = 1,
          car = "high",
          carCustom = 1,
          conf_level = 0.95,
          cr = "high",
          crCustom = 1,
          display = "number",
          expected_abs_val = 0,
          expected_pop_rate = 0,
          expected_rel_val = 0,
          expected_type = "expected_rel",
          explanatoryText = TRUE,
          ir = "high",
          irCustom = 1,
          likelihood = "binomial",
          materiality_abs_val = 0,
          materiality_rel_val = 0.01,
          materiality_test = TRUE,
          materiality_type = "materiality_rel",
          max = 5000,
          min_precision_rel_val = 0.02,
          min_precision_test = FALSE,
          n_items = 0,
          n_prior = 1,
          n_units = 0,
          plotBookDist = FALSE,
          plotErrorDist = FALSE,
          plotHeight = 320,
          plotPrior = FALSE,
          plotPriorPredictive = FALSE,
          plotPriorWithPosterior = TRUE,
          plotSampleSizes = FALSE,
          plotWidth = 480,
          prior_method = "default",
          separateMisstatement = FALSE,
          tableBookDist = FALSE,
          tablePrior = FALSE,
          workflow = FALSE,
          x_prior = 0,
          ...) {

   options <- mget(setdiff(names(formals(sys.function())), "..."), envir = environment(), inherits = FALSE)
   options <- c(options, list(...))
   if (!all(nzchar(names(options))) || anyDuplicated(names(options)))
      stop("The extra options given to auditBayesianPlanning must be named, each name once.")
   if (...length() > 0L && missing(version))
      stop("auditBayesianPlanning has no option ", paste(names(list(...)), collapse = ", "), ". Options of an older version need the `version` they were written for.")
   options[["data"]] <- NULL
   options[["version"]] <- NULL


   if (!jaspBase::jaspResultsCalledFromJasp() && !is.null(data)) {
      jaspBase::storeDataSet(data)
   }

   optionsWithFormula <- c("car", "cr", "ir", "prior_method")
   for (name in optionsWithFormula) {
      if ((name %in% optionsWithFormula) && inherits(options[[name]], "formula")) options[[name]] = jaspBase::jaspFormula(options[[name]], data)   }

   # Options not given in the call get their default from the form, which can depend on the other options.
   options <- options[names(options) %in% names(match.call())[-1L]]
   return(jaspBase::runWrappedAnalysis("jaspAudit", "auditBayesianPlanning", "auditBayesianPlanning.qml", options, version, FALSE))
}