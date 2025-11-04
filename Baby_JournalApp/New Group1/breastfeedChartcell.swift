//
//  breastfeedChartcell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 18/08/21.
//

import UIKit

class breastfeedChartcell: UICollectionViewCell {
    
    @IBOutlet weak var rightHeightconstraint: NSLayoutConstraint!
    @IBOutlet weak var leftHeightconstraint: NSLayoutConstraint!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var leftView: UIView!
    @IBOutlet weak var rightView: UIView!

  override func awakeFromNib() {
    
    dateLabel.transform = CGAffineTransform(rotationAngle: CGFloat.pi / 2)

}
}
