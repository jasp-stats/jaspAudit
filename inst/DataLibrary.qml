import QtQuick
import JASP.Module

DataLibrary
{
	DataFile
	{
		name:			qsTr("Tests of Controls")
		description:	qsTr("A fictitious population of 100 control systems and relevant requirements. <br><br> The example JASP file demonstrates the use of the Bayesian audit workflow.<br><br> <i>Data set used in R package jfa</i>")
		path:			"examples/controlTestBayesian.jasp"
		dataFile:		"examples/controlTest.csv"
	}

	DataFile
	{
		name:			qsTr("Testing for Overstatements")
		description:	qsTr("A fictitious population consisting of 3500 transactions. <br><br> The example JASP file demonstrates the use of the Bayesian audit workflow.<br><br> <i>Data set used in R package jfa</i>")
		path:			"examples/substantiveTestBayesian.jasp"
		dataFile:		"examples/BuildIt_Monetary.csv"
	}

	DataFile
	{
		name:			qsTr("Planning and Selecting a Sample")
		description:	qsTr("A fictitious population consisting of 3500 transactions. <br><br> The example JASP file demonstrates the use of the Bayesian planning and the selection analysis.<br><br> <i>Data set used in R package jfa</i>")
		path:			"examples/planningAndSelectingBayesian.jasp"
		dataFile:		"examples/BuildIt_Monetary.csv"
	}

	DataFile
	{
		name:			qsTr("Evaluating a Sample")
		description:	qsTr("A fictitious audit sample consisting of 60 transactions. <br><br> The example JASP file demonstrates the use of a Bayesian evaluation analysis.<br><br> <i>Data set used in R package jfa</i>")
		path:			"examples/evaluationBayesian.jasp"
		dataFile:		"examples/auditSample.csv"
	}

	DataFile
	{
		name:			qsTr("Evaluating a Stratified Sample")
		description:	qsTr("A fictitious audit population consisting of 1414 items divided into 3 strata. <br><br> The example JASP file demonstrates the use of a stratified Bayesian evaluation analysis.<br><br> <i>Data set used in R package jfa</i>")
		path:			"examples/stratifiedEvaluation.jasp"
		dataFile:		"examples/stratification.csv"
	}

	DataFile
	{
		name:			qsTr("Assessing Benford's Law")
		description:	qsTr("Financial Statemens of Sino Forest Corporation’s 2010 Report. <br><br> The example JASP file demonstrates the use of a Benford's law analysis.<br><br> <i>Data set used in R package benford.analysis</i>")
		path:			"examples/sinoForest.jasp"
		dataFile:		"examples/sinoForest.csv"
	}

	DataFile
	{
		name:			qsTr("BuildIt Binary")
		description:	qsTr("BuildIt's audit population consisting of 3500 transactions. <br><br> The example JASP file demonstrates the use of the Bayesian audit workflow.<br><br> <i>Data set used in R package jfa</i>")
		path:			"examples/BuildIt_Binary.jasp"
		dataFile:		"examples/BuildIt_Monetary.csv"
	}

	DataFile
	{
		name:			qsTr("Fairness Evaluation")
		description:	qsTr("The dataset includes variables used by the COMPAS algorithm to score criminal defendants, along with their outcomes within two years of the assessment. <br><br> The example JASP file demonstrates the use of the fairness evaluation analysisw.<br><br> <i>Data set used in R package jfa</i>")
		path:			"examples/fairnessEvaluation.jasp"
		dataFile:		"examples/compas.csv"
	}
}
