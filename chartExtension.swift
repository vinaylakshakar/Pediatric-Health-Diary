//
//  chartExtension.swift
//  Baby_JournalApp
//
//  Created by Silstone on 06/08/21.
//

import Foundation
import Charts
import UIKit

class chartExtension : IAxisValueFormatter {
    
    var months: [String]! = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"]

    func stringForValue(_ value: Double, axis: AxisBase?) -> String {
        return months[Int(value)]

    }
    
    
    
    
}
