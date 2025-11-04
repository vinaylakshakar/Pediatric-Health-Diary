//
//  feedchartCell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 16/08/21.
//

import UIKit

class feedchartCell: UICollectionViewCell {
    
    @IBOutlet weak var formulaHeightconstrainst: NSLayoutConstraint!
    @IBOutlet weak var solidHeightconstraint: NSLayoutConstraint!
    @IBOutlet weak var FormulaView: UIView!
    @IBOutlet weak var solidView: UIView!
    
    @IBOutlet weak var dateLabel: UILabel!

override func awakeFromNib() {
    dateLabel.transform = CGAffineTransform(rotationAngle: CGFloat.pi / 2)
    solidHeightconstraint.constant = 0.0
    formulaHeightconstrainst.constant = 0.0
}
}
