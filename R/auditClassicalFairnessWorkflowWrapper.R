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

#' Fairness Workflow
#'
#' The fairness measures analysis enables the user to assess fairness and discrimination regarding specific groups in the data in algorithmic decision-making systems. Considering a certain positive class in the data, fairness -or discrimination- can be quantified using model-agnostic fairness metrics. There are various fairness measures, and different measures can lead to different conclusions about fairness. Therefore, selecting the most appropriate fairness measure for the context at hand is crucial. The decision-making workflow allows for determining the most suitable fairness measure by answering the necessary questions.
#'
#' @param alternative, Specify the alternative hypothesis.
#' \itemize{
#'   \item \code{"two.sided"}: Test the alternative hypothesis that the fairness metric of an unprivileged group is not equal to the fairness metric in the privileged group.
#'   \item \code{"less"}: Test the alternative hypothesis that the fairness metric of an unprivileged group is lower than the fairness metric in the privileged group.
#'   \item \code{"greater"}: Test the alternative hypothesis that the fairness metric of an unprivileged group is higher than the fairness metric in the privileged group.
#' }
#' @param bayesFactorType, Choose which type of Bayes factor to display.
#' \itemize{
#'   \item \code{"BF10"}: Bayes factor to quantify evidence for the alternative hypothesis relative to the null hypothesis.
#'   \item \code{"BF01"}: Bayes factor to quantify evidence for the null hypothesis relative to the alternative hypothesis.
#'   \item \code{"logBF10"}: Natural logarithm of BF10.
#' }
#' @param comparisonsTable, Produces a table comparing the unprivileged groups against the privileged group.
#'    Defaults to \code{FALSE}.
#' @param concentration, Specifies the concentration parameter for the Dirichlet prior.
#' @param conf_level, The confidence level used. The confidence level is the complement of the audit risk: the risk that the user is willing to take to give an incorrect judgment about the population. For example, if you want to use an audit risk of 5%, this equals 95% confidence.
#' @param confusionTable, Produces the confusion matrix for each group.
#'    Defaults to \code{TRUE}.
#' @param confusionTableProportions, Displays proportions in the confusion table.
#'    Defaults to \code{FALSE}.
#' @param confusionTableTransposed, Transposes the confusion matrix.
#'    Defaults to \code{FALSE}.
#' @param explanatoryText, When checked, enables explanatory text in the analysis to help interpret the procedure and the statistical results.
#'    Defaults to \code{TRUE}.
#' @param firstquestion, In this question, it must be specified whether the ground truth information (i.e., the target to be predicted) is relevant or not for the analysis context. In the context of item classification, the term ground truth information refers to the true classification of items, obtained from reliable sources or domain experts.
#' \itemize{
#'   \item \code{"firstquestion_yes"}: This option is selected if it is useful to know whether the classification is done correctly or not.
#'   \item \code{"firstquestion_no"}: This option is selected if the interest is in the algorithm predicted classification only.
#' }
#' @param fourthquestion_caseA, In this question, it must be specified which classification errors (incorrect classification of items in the positive class or incorrect classification of items in the negative class) result in the greatest losses (economic, social, etc.).
#' \itemize{
#'   \item \code{"fourthquestion_caseA_FP"}: This option is selected if false positives (incorrectly classifying an item in the positive class when it belongs to the negative class) result in greater losses.
#'   \item \code{"fourthquestion_caseA_FN"}: This option is selected if false negatives (incorrectly classifying an item in the negative class when it belongs to the positive class) result in greater losses.
#' }
#' @param parityPlot, Produces a plot showing the parity statistics for each unprivileged group against the privileged group.
#'    Defaults to \code{FALSE}.
#' @param performanceTable, Produces a table containing the performance measures for the classification, including support, accuracy, precision, recall and F1-score.
#'    Defaults to \code{FALSE}.
#' @param positive, The positive class in the target variable.
#' @param posteriorPlot, Produces a figure that shows the prior and posterior distribution.
#'    Defaults to \code{FALSE}.
#' @param predictions, In this column, the predictions of the algorithm should be entered.
#' @param privileged, The privileged group refers to the class in the protected variable that historically or systematically experiences certain advantages, benefits, or privileges.
#' @param protected, In this column, the protected (i.e., sensitive) attribute should be entered.
#' @param robustnessPlot, Produces a figure that shows the robustness of the Bayes factor to the prior distribution.
#'    Defaults to \code{FALSE}.
#' @param secondquestion, In this question, it must be specified whether the focus is on correct classifications, incorrect classifications, or both. The focus is on the items' correct classification when evaluating the reliability of the audit process in accurately identifying situations that conform to established rules and procedures. The focus is on the items' incorrect classification when addressing potential anomalies or irregularities, or when identifying areas for improvement within the audit process.
#' \itemize{
#'   \item \code{"secondquestion_correct"}: This option is selected if the interest is in the algorithm's correct classifications of items.
#'   \item \code{"secondquestion_incorrect"}: This option is selected if the interest is in the algorithm's incorrect classifications of items.
#'   \item \code{"secondquestion_both"}: This option is selected if the interest is in both the algorithm's correct and incorrect classifications of items.
#' }
#' @param seed, Selects the seed for the random number generator in order to reproduce results.
#' @param sequentialPlot, Produces a figure that shows the Bayes factor as a function of the sample size.
#'    Defaults to \code{FALSE}.
#' @param target, In this column, the ground truth information (i.e., the target to be predicted) variable should be entered.
#' @param thirdquestion, In this question, it must be specified whether the focus is on correctly classifying items into the positive class, the negative class, or both.
#' \itemize{
#'   \item \code{"thirdquestion_positive"}: This option is selected if the interest is on correctly classifying items into the positive class.
#'   \item \code{"thirdquestion_negative"}: This option is selected if the interest is on correctly classifying items into the negative class.
#'   \item \code{"thirdquestion_both"}: This option is selected if the interest is on correctly classifying items into both the positive and the negative class.
#' }
#' @param workflowPlot, Produces a figure showing the resulting path through the decision-making workflow.
#'    Defaults to \code{FALSE}.
#' @param ... options that are not an argument of this function: the options of an older version of the
#'   analysis, to be used together with `version`. They are upgraded to the options of this version.
#' @export
auditClassicalFairnessWorkflow <- function(
          data = NULL,
          version = "1",
          alternative = "two.sided",
          bayesFactorType = "BF10",
          comparisonsTable = FALSE,
          concentration = 1,
          conf_level = 0.95,
          confusionTable = TRUE,
          confusionTableProportions = FALSE,
          confusionTableTransposed = FALSE,
          evaluationChecked = FALSE,
          explanatoryText = TRUE,
          firstquestion = "firstquestion_no",
          fourthquestion_caseA = "fourthquestion_caseA_FP",
          fourthquestion_caseB = "fourthquestion_caseB_FP",
          fourthquestion_caseC = "fourthquestion_caseC_FP",
          parityPlot = FALSE,
          performanceTable = FALSE,
          plotHeight = 320,
          plotWidth = 480,
          positive = "",
          posteriorPlot = FALSE,
          predictions = list(types = list(), value = ""),
          privileged = "",
          protected = list(types = list(), value = ""),
          robustnessPlot = FALSE,
          secondquestion = "secondquestion_both",
          seed = 411,
          sequentialPlot = FALSE,
          target = list(types = list(), value = ""),
          thirdquestion = "thirdquestion_negative",
          workflow = TRUE,
          workflowPlot = FALSE,
          ...) {

   options <- mget(setdiff(names(formals(sys.function())), "..."), envir = environment(), inherits = FALSE)
   options <- c(options, list(...))
   if (!all(nzchar(names(options))) || anyDuplicated(names(options)))
      stop("The extra options given to auditClassicalFairnessWorkflow must be named, each name once.")
   if (...length() > 0L && missing(version))
      stop("auditClassicalFairnessWorkflow has no option ", paste(names(list(...)), collapse = ", "), ". Options of an older version need the `version` they were written for.")
   options[["data"]] <- NULL
   options[["version"]] <- NULL


   if (!jaspBase::jaspResultsCalledFromJasp() && !is.null(data)) {
      jaspBase::storeDataSet(data)
   }

   optionsWithFormula <- c("positive", "predictions", "privileged", "protected", "target")
   for (name in optionsWithFormula) {
      if ((name %in% optionsWithFormula) && inherits(options[[name]], "formula")) options[[name]] = jaspBase::jaspFormula(options[[name]], data)   }

   # Options not given in the call get their default from the form, which can depend on the other options.
   options <- options[names(options) %in% names(match.call())[-1L]]
   return(jaspBase::runWrappedAnalysis("jaspAudit", "auditClassicalFairnessWorkflow", "auditClassicalFairnessWorkflow.qml", options, version, TRUE))
}