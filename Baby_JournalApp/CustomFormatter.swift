//
//  CustomFormatter.swift
//  Baby_JournalApp
//
//  Created by Silstone on 27/07/21.
//
import UIKit
import Foundation
import Charts
 class CustomFormatter: IAxisValueFormatter {

    var labels: [String] = []

    func stringForValue(_ value: Double, axis: AxisBase?) -> String {

        let count = self.labels.count

        guard let axis = axis, count > 0 else {
            return ""
        }

        let factor = axis.axisMaximum / Double(count)

        let index = Int((value / factor).rounded())

        if index >= 0 && index < count {
            return self.labels[index]
        }

        return ""
    }
}
