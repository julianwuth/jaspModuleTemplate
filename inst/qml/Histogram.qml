//
// Copyright (C) 2013-2018 University of Amsterdam
//
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as
// published by the Free Software Foundation, either version 3 of the
// License, or (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU Affero General Public License for more details.
//
// You should have received a copy of the GNU Affero General Public
// License along with this program.  If not, see
// <http://www.gnu.org/licenses/>.
//
import QtQuick
import QtQuick.Layouts
import JASP.Controls
import JASP.Widgets
import JASP

Form
{
	info: qsTr("This example shows how to generate random normal data and plot a histogram using jaspGraphs.")

	Text
	{
		text: qsTr("Generate random normal data and display a histogram")
	}

	Group
	{
		title: qsTr("Data Generation")

		DoubleField
		{
			info:			qsTr("Mean of the normal distribution")
			name:			"mean"
			label:			qsTr("Mean")
			defaultValue:	0
			negativeValues:	true
			fieldWidth:		60
		}

		DoubleField
		{
			info:			qsTr("Standard deviation of the normal distribution")
			name:			"sd"
			label:			qsTr("Standard deviation")
			defaultValue:	1
			min:			0.001
			fieldWidth:		60
		}

		IntegerField
		{
			info:			qsTr("Number of observations to generate")
			name:			"n"
			label:			qsTr("Sample size")
			defaultValue:	100
			min:			10
			max:			10000
			fieldWidth:		60
		}

	}

	Group
	{
		title: qsTr("Plot Options")

		IntegerField
		{
			info:			qsTr("Number of bins for the histogram")
			name:			"bins"
			label:			qsTr("Number of bins")
			defaultValue:	30
			min:			5
			max:			200
			fieldWidth:		60
		}
	}

	SetSeed {} // more information about this component here: https://github.com/jasp-stats/jasp-desktop/blob/e065dc96d119ebeacaadea3a14802a1c331b3a0c/QMLComponents/components/JASP/Controls/SetSeed.qml
}
