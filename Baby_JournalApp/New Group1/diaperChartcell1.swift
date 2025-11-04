//
//  diaperChartcell1.swift
//  Baby_JournalApp
//
//  Created by Silstone on 19/08/21.
//

import UIKit

class diaperChartcell1: UICollectionViewCell {
    
    @IBOutlet weak var wetView: UIView!
    @IBOutlet weak var mixedView: UIView!
    @IBOutlet weak var soiledView: UIView!
    
    @IBOutlet weak var soiledHeightconstraint: NSLayoutConstraint!
    @IBOutlet weak var mixedHeightconstraint: NSLayoutConstraint!
    @IBOutlet weak var wetHeightconstraint: NSLayoutConstraint!
    
    @IBOutlet weak var dateLabel: UILabel!

override func awakeFromNib() {
  
  dateLabel.transform = CGAffineTransform(rotationAngle: CGFloat.pi / 2)

}
}
