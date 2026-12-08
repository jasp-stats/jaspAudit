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

#' Bayesian Sampling Workflow
#'
#' The task of an auditor is to make a judgment regarding the fairness of the presented transactions in a population. When the auditor has access to the raw population data, they can use the *audit workflow* to calculate how many samples need to be evaluated in order to meet a certain confidence in their judgment. The user can then sample these items from the population, inspect and audit these items, and perform statistical inference about the misstatement in the population. The sampling workflow guides the auditor through the audit process, making the correct choices of calculations along the way.
#' 
#' Please see the manual of the Audit module (read [here](https://koenderks.github.io/jaum/)) for more detailed information about this analysis.
#' 
#' ### Workflow
#' ---
#' - Planning: Calculate the minimum sample size to achieve your sampling objectives with the specified confidence.
#' - Selection: Select the required sampling units from the population.
#' - Execution: Annotate the selection with your assessment of the fairness of the selected items.
#' - Evaluation: Make a population statement based on your annotated selection.
#' 
#' ![Audit sampling workflow](%HELP_FOLDER%/img/workflow.png)
#'
#' @param alpha, The α parameter of the prior distribution.
#' @param annotation, Specify how to annotate your data set.
#' \itemize{
#'   \item \code{"continuous"}: Annotate the items in the selection with their audit (true) values. This approach is recommended (and automatically selected) when the items have a monetary value.
#'   \item \code{"binary"}: Annotate the items in the selection with correct (0) or incorrect (1). This approach is recommended (and automatically selected) when your items do not have a monetary value.
#' }
#' @param area, Specify the type of interval and the alternative hypothesis.
#' \itemize{
#'   \item \code{"less"}: Produces a one-sided upper bound for the misstatement in the population.
#'   \item \code{"two.sided"}: Produces a two-sided interval for the misstatement in the population.
#'   \item \code{"greater"}: Produces a one-sided lower bound for the misstatement in the population.
#' }
#' @param beta, The β parameter of the prior distribution.
#' @param by, The increment alows you to limit the possible sample sizes to a multiple of its value. For example, an increment of 5 allows only sample sizes of 5, 10, 15, 20, 25, etc.
#' @param car, A category or probability for the analytical risk. Analytical risk is defined as the the risk that a material misstatement will not be discovered by the auditor through analytical procedures.
#' @param carCustom, The percentage that corresponds with the analytical risk probability.
#' @param chains, Sets the number of MCMC chains.
#' @param conf_level, The confidence level used. The confidence level is the complement of the audit risk: the risk that the user is willing to take to give an incorrect judgment about the population. For example, if you want to use an audit risk of 5%, this equals 95% confidence.
#' @param cr, A category or probability for the internal control risk. Control risk is defined as the risk of a material misstatement in the financial statements arising due to absence or failure in the operation of relevant controls of the auditee.
#' @param crCustom, The percentage that corresponds with the control risk probability.
#' @param critical_name, Name for the column containing the critical item indicator to be added to the data set.
#' @param critical_negative, Isolates negative book values from the population.
#'    Defaults to \code{TRUE}.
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
#' @param hurdle, This algoritm enables you to consider the individal taints.
#'    Defaults to \code{FALSE}.
#' @param id, A unique non-missing identifier for every item in the population. The row number of the items is sufficient.
#' @param ir, A category or probability for the inherent risk. Inherent risk is defined as the risk of material misstatement posed by an error or omission in a financial statement due to a factor other than a failure of internal control.
#' @param irCustom, The percentage that corresponds with the inherent risk probability.
#' @param iter, Sets the total number of MCMC iterations.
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
#' @param mcmc.seed, Selects the seed for the random number generator in order to reproduce results.
#' @param min_precision_rel_val, The percentage associated with the minimum precision.
#' @param min_precision_test, The precision is a measure of how much uncertainty there is in the estimate of the misstatement in the population at a given level of sampling risk. Typically in an audit, the precision is used to determine if enough work has been performed to effectively estimate the misstatement in the population. In this analysis, the precision represents the difference between the estimated most likely misstatement in the population and the upper bound of the misstatement in the population. By enabling this sampling objective, you can design a sample that minimizes the difference between the estimated most likely misstatement and the upper bound of the misstatement to a certain percentage. The value of the minimum precision affects the minimum sample size. A smaller minimum required precision will result in a larger sample size, while a higher minimum required precision will result in a smaller sample size.
#'    Defaults to \code{FALSE}.
#' @param n_prior, The number of sampling units audited through an earlier sample.
#' @param overallMateriality, Determine the conclusion based on the overall materiality instead of the performance materiality.
#'    Defaults to \code{FALSE}.
#' @param overallMaterialityAmount, The value associated with the overall materiality.
#' @param overallMaterialityPercentage, The percentage associated with the overall materiality.
#' @param overallMaterialityType, Specify how the overall materiality is defined.
#' \itemize{
#'   \item \code{"overallMaterialityRelative"}: Specify the overall materiality as a percentage relative to the total number of units in the population.
#'   \item \code{"overallMaterialityAbsolute"}: Specify the overall materiality as an absolute value in monetary units.
#' }
#' @param plotBookDist, Produces a histogram of the *Book Value* column in the data set.
#'    Defaults to \code{FALSE}.
#' @param plotErrorDist, Produces a figure that displays the probability distribution implied by the input options and the calculated sample size.
#'    Defaults to \code{FALSE}.
#' @param plotEstimates, Produces a figure showing the range of plausible values for the misstatement for the population and all subpopulations (if applicable).
#'    Defaults to \code{FALSE}.
#' @param plotObjectives, Produces a horizontal bar chart comparing the most likely misstatement (MLE) and quantities relevant to the sampling objectives.
#'    Defaults to \code{FALSE}.
#' @param plotPosterior, Produces a figure that shows the posterior and the posterior distribution.
#'    Defaults to \code{FALSE}.
#' @param plotPosteriorInfo, Add additional information to the figure, namely a visualization of the Bayes factor and the estimates in text.
#'    Defaults to \code{TRUE}.
#' @param plotPosteriorPredictive, Produces a figure that shows the predictions of the posterior distribution on the data level.
#'    Defaults to \code{FALSE}.
#' @param plotPrior, Produces a figure that shows the prior distribution.
#'    Defaults to \code{FALSE}.
#' @param plotPriorPredictive, Produces a figure that shows the predictions of the prior distribution on the data level for the intended sample.
#'    Defaults to \code{FALSE}.
#' @param plotPriorWithPosterior, Produces a figure that shows the prior distribution and the intended posterior distribution.
#'    Defaults to \code{TRUE}.
#' @param plotSampleSizes, Produces a plot that compares the sample size 1) across probability distributions, and 2) across the number of expected errors in the sample.
#'    Defaults to \code{FALSE}.
#' @param plotScatter, Produces a scatter plot comparing the book values in the sample against their audit values. Items for which these two values do not match are colored in red.
#'    Defaults to \code{FALSE}.
#' @param plotScatterCorrelation, Add a correlation line to the figure.
#'    Defaults to \code{FALSE}.
#' @param plotScatterId, Display the row number of the misstated items in the figure.
#'    Defaults to \code{FALSE}.
#' @param plotSequentialAnalysis, Produces a figure showing the Bayes factor as a function of the sample size.
#'    Defaults to \code{FALSE}.
#' @param pooling, This algorithm enables you to share information about the misstatement across different subgroups in the population (strata).
#'    Defaults to \code{FALSE}.
#' @param prior_method, Indicate the type of available audit information that should be incorporated into the prior distribution.
#' @param randomize, Randomizes the items in the population before selection is performed.
#'    Defaults to \code{FALSE}.
#' @param rank, When provided, the population is first ranked in ascending order with respect to the values of this variable.
#' @param sampling_method, Choose the method by which sampling units are selected from the population.
#' \itemize{
#'   \item \code{"interval"}: Performs selection by dividing the population in equal intervals and selecting a fixed unit in each interval. Any item with a value larger than the interval will always be included in the sample.
#'   \item \code{"cell"}: Performs selection by dividing the population in equal intervals and selecting a variable unit in each interval. Any item with a value larger than twice the interval will always be included in the sample.
#'   \item \code{"random"}: Performs random selection in which each sampling unit has an equal chance of being selected.
#'   \item \code{"sieve"}: Performs modified sieve sampling.
#' }
#' @param seed, Selects the seed for the random number generator in order to reproduce results.
#' @param separateMisstatement, This algorithm enables you to separate the known and the unknown misstatement in the population to be more efficient. Note that this requires the assumption that the taints in the sample are representative of the taints in the unseen part of the population.
#'    Defaults to \code{FALSE}.
#' @param start, Selects which sampling unit is selected from each interval.
#' @param startMethod, Selects which sampling unit is selected from each interval.
#' \itemize{
#'   \item \code{"randomStart"}: Set a starting point via random number generation according to a user-specified seed.
#'   \item \code{"fixedStart"}: Set a starting point using to a user-specified value.
#' }
#' @param tableAssumptions, Produces a table that displays inference for the correlation between the book values and the taints.
#'    Defaults to \code{FALSE}.
#' @param tableAssumptionsConfidence, Width of the one-sided confidence interval for the population correlation.
#' @param tableBookDist, Produces a table showing descriptive statistics of the *Book Value* column in the data set.
#'    Defaults to \code{FALSE}.
#' @param tableCorrections, Produces a table that shows the required corrections to the population (in monetary units) after which the conditions outlined in the sampling objectives have been met.
#'    Defaults to \code{FALSE}.
#' @param tableDescriptives, Produces a table containing descriptive information about numerical variables in the selection. Statistics that are included are the mean, the median, the standard deviation, the variance, the minimum, the maximum, and the range.
#'    Defaults to \code{FALSE}.
#' @param tablePrior, Produces a table that shows statistics for the prior distribution and the posterior distribution.
#'    Defaults to \code{FALSE}.
#' @param tablePriorPosterior, Produces a table that shows statistics for the prior distribution and the posterior distribution.
#'    Defaults to \code{FALSE}.
#' @param tableSample, Produces a table containing the selected transactions along with any additional observations provided in the additional variables field.
#'    Defaults to \code{FALSE}.
#' @param tableSampleSort, Order the selected transactions in the table from largest to smallest based on their book value.
#'    Defaults to \code{FALSE}.
#' @param tableTaints, Produces a table containing the items in the sample for which the booked (recorded) value does not equal the audit (true) value.
#'    Defaults to \code{FALSE}.
#' @param units, Choose which type of units are eligible for selection.
#' \itemize{
#'   \item \code{"items"}: Performs selection using the items (rows) in the population as sampling units.
#'   \item \code{"values"}: Performs selection using the monetary units in the population as sampling units. This method is preferred when you want to include more items with a high value in the sample.
#' }
#' @param values, A numeric variable that contains the book (recorded) values of the items in the population.
#' @param values.audit, A numeric variable that contains the audited (true) values of the items in the population, or a binary variable that contains a 0 (correct item) or a 1 (misstated item) for each row.
#' @param variables, Any other variables that should be included in the sample.
#' @param warmup, Sets the number of warmup MCMC iterations.
#' @param x_prior, The number of misstatements found through an earlier sample.
#' @param ... options that are not an argument of this function: the options of an older version of the
#'   analysis, to be used together with `version`. They are upgraded to the options of this version.
#' @export
auditBayesianWorkflow <- function(
          data = NULL,
          version = "1",
          add_sel_vars = FALSE,
          alpha = 1,
          annotation = "binary",
          area = "less",
          bayesian = TRUE,
          beta = 1,
          by = 1,
          car = "high",
          carCustom = 1,
          chains = 4,
          conf_level = 0.95,
          cr = "high",
          crCustom = 1,
          critical_action = "inspect",
          critical_name = "critical",
          critical_negative = TRUE,
          dataType = "data",
          display = "number",
          evaluationChecked = FALSE,
          executionChecked = FALSE,
          expected_abs_val = 0,
          expected_pop_rate = 0,
          expected_rel_val = 0,
          expected_type = "expected_rel",
          explanatoryText = TRUE,
          hurdle = FALSE,
          id = list(types = list(), value = ""),
          indicator_col = "selected",
          ir = "high",
          irCustom = 1,
          iter = 2000,
          likelihood = "binomial",
          materiality_abs_val = 0,
          materiality_rel_val = 0.01,
          materiality_test = TRUE,
          materiality_type = "materiality_rel",
          max = 5000,
          mcmc.seed = 972,
          method = "hypergeometric",
          min_precision_rel_val = 0.02,
          min_precision_test = FALSE,
          n_prior = 1,
          overallMateriality = FALSE,
          overallMaterialityAmount = 0,
          overallMaterialityPercentage = 0.01,
          overallMaterialityType = "overallMaterialityRelative",
          pasteVariables = FALSE,
          performAudit = list(list(colName = "data", extraCol = "", filter = "rep(TRUE, rowcount)", filterName = "")),
          plotBookDist = FALSE,
          plotErrorDist = FALSE,
          plotEstimates = FALSE,
          plotHeight = 320,
          plotObjectives = FALSE,
          plotPosterior = FALSE,
          plotPosteriorInfo = TRUE,
          plotPosteriorPredictive = FALSE,
          plotPrior = FALSE,
          plotPriorPredictive = FALSE,
          plotPriorWithPosterior = TRUE,
          plotSampleSizes = FALSE,
          plotScatter = FALSE,
          plotScatterCorrelation = FALSE,
          plotScatterId = FALSE,
          plotSequentialAnalysis = FALSE,
          plotWidth = 480,
          pooling = FALSE,
          prior_method = "default",
          randomize = FALSE,
          rank = list(types = list(), value = ""),
          samplingChecked = FALSE,
          sampling_method = "interval",
          seed = 312,
          separateMisstatement = FALSE,
          start = 1,
          startMethod = "randomStart",
          tableAssumptions = FALSE,
          tableAssumptionsConfidence = 0.95,
          tableBookDist = FALSE,
          tableCorrections = FALSE,
          tableDescriptives = FALSE,
          tablePrior = FALSE,
          tablePriorPosterior = FALSE,
          tableSample = FALSE,
          tableSampleSort = FALSE,
          tableSampleSortOrder = "descending",
          tableTaints = FALSE,
          units = "items",
          values = list(types = list(), value = ""),
          values.audit = list(types = list(), value = ""),
          variable_col = "auditResult",
          variables = list(types = list(), value = list()),
          warmup = 1000,
          workflow = TRUE,
          x_prior = 0,
          ...) {

   options <- mget(setdiff(names(formals(sys.function())), "..."), envir = environment(), inherits = FALSE)
   options <- c(options, list(...))
   if (!all(nzchar(names(options))) || anyDuplicated(names(options)))
      stop("The extra options given to auditBayesianWorkflow must be named, each name once.")
   if (...length() > 0L && missing(version))
      stop("auditBayesianWorkflow has no option ", paste(names(list(...)), collapse = ", "), ". Options of an older version need the `version` they were written for.")
   options[["data"]] <- NULL
   options[["version"]] <- NULL


   if (!jaspBase::jaspResultsCalledFromJasp() && !is.null(data)) {
      jaspBase::storeDataSet(data)
   }

   optionsWithFormula <- c("car", "cr", "id", "ir", "performAudit", "prior_method", "rank", "values", "values.audit", "variables")
   for (name in optionsWithFormula) {
      if ((name %in% optionsWithFormula) && inherits(options[[name]], "formula")) options[[name]] = jaspBase::jaspFormula(options[[name]], data)   }

   # Options not given in the call get their default from the form, which can depend on the other options.
   options <- options[names(options) %in% names(match.call())[-1L]]
   return(jaspBase::runWrappedAnalysis("jaspAudit", "auditBayesianWorkflow", "auditBayesianWorkflow.qml", options, version, FALSE))
}