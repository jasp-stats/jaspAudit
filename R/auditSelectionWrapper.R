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

#' Selection
#'
#' The selection analysis allows the user to select a number of sampling units (items or monetary units) from a population using a variety of sampling methods (random sampling, cell sampling, fixed interval sampling) that are standard in an auditing context.
#' 
#' ![Audit sampling workflow](%HELP_FOLDER%/img/workflowSelection.png)
#' 
#' Please see the manual of the Audit module (read [here](https://koenderks.github.io/jaum/)) for more detailed information about this analysis.
#'
#' @param explanatoryText, When checked, enables explanatory text in the analysis to help interpret the procedure and the statistical results.
#'    Defaults to \code{TRUE}.
#' @param export_sample, When checked, the sample is synchronized to the specified location on the pc.
#'    Defaults to \code{FALSE}.
#' @param file, The location on the pc to which the sample should be saved.
#' @param id, A unique non-missing identifier for every item in the population. The row number of the items is sufficient.
#' @param n, The required number of sampling units that should be selected from the population, which are determined by the *units* option. By default, when no book values are provided, the sampling units are items (rows). When book values are provided, the ideal sampling units to use are monetary units.
#' @param name_indicator, When a name is provided, adds the result from the selection analysis in a new column to the data. The new column reflects how many times each transaction is included in the sample.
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
#' @param start, Selects which sampling unit is selected from each interval.
#' @param startMethod, Selects which sampling unit is selected from each interval.
#' \itemize{
#'   \item \code{"randomStart"}: Set a starting point via random number generation according to a user-specified seed.
#'   \item \code{"fixedStart"}: Set a starting point using to a user-specified value.
#' }
#' @param tableDescriptives, Produces a table containing descriptive information about numerical variables in the selection. Statistics that are included are the mean, the median, the standard deviation, the variance, the minimum, the maximum, and the range.
#'    Defaults to \code{FALSE}.
#' @param tableSample, Produces a table containing the selected transactions along with any additional observations provided in the additional variables field.
#'    Defaults to \code{FALSE}.
#' @param tableSampleSort, Order the selected transactions in the table from largest to smallest based on their book value.
#'    Defaults to \code{FALSE}.
#' @param units, Choose which type of units are eligible for selection.
#' \itemize{
#'   \item \code{"items"}: Performs selection using the items (rows) in the population as sampling units.
#'   \item \code{"values"}: Performs selection using the monetary units in the population as sampling units. This method is preferred when you want to include more items with a high value in the sample.
#' }
#' @param values, A numeric variable that contains the book (recorded) values of the items in the population.
#' @param variables, Any other variables that should be included in the sample.
#' @param ... options that are not an argument of this function: the options of an older version of the
#'   analysis, to be used together with `version`. They are upgraded to the options of this version.
#' @export
auditSelection <- function(
          data = NULL,
          version = "1",
          explanatoryText = TRUE,
          export_sample = FALSE,
          file = "",
          id = list(types = list(), value = ""),
          n = 0,
          name_indicator = "",
          plotHeight = 320,
          plotWidth = 480,
          randomize = FALSE,
          rank = list(types = list(), value = ""),
          sampling_method = "interval",
          seed = 993,
          start = 1,
          startMethod = "randomStart",
          tableDescriptives = FALSE,
          tableSample = FALSE,
          tableSampleSort = FALSE,
          tableSampleSortOrder = "descending",
          units = "items",
          values = list(types = list(), value = ""),
          variables = list(types = list(), value = list()),
          workflow = FALSE,
          ...) {

   options <- mget(setdiff(names(formals(sys.function())), "..."), envir = environment(), inherits = FALSE)
   options <- c(options, list(...))
   if (!all(nzchar(names(options))) || anyDuplicated(names(options)))
      stop("The extra options given to auditSelection must be named, each name once.")
   if (...length() > 0L && missing(version))
      stop("auditSelection has no option ", paste(names(list(...)), collapse = ", "), ". Options of an older version need the `version` they were written for.")
   options[["data"]] <- NULL
   options[["version"]] <- NULL


   if (!jaspBase::jaspResultsCalledFromJasp() && !is.null(data)) {
      jaspBase::storeDataSet(data)
   }

   optionsWithFormula <- c("id", "rank", "values", "variables")
   for (name in optionsWithFormula) {
      if ((name %in% optionsWithFormula) && inherits(options[[name]], "formula")) options[[name]] = jaspBase::jaspFormula(options[[name]], data)   }

   # Options not given in the call get their default from the form, which can depend on the other options.
   options <- options[names(options) %in% names(match.call())[-1L]]
   return(jaspBase::runWrappedAnalysis("jaspAudit", "auditSelection", "auditSelection.qml", options, version, FALSE))
}