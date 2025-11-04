//
//  sleepCell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 02/08/21.
//

import UIKit

class sleepCell: UICollectionViewCell {
    
    @IBOutlet weak var heightConstraints: NSLayoutConstraint!
    
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var label: UILabel!
    override func awakeFromNib() {
        dateLabel.transform = CGAffineTransform(rotationAngle: CGFloat.pi / 2)
        heightConstraints.constant += CGFloat(15.0)
    }

}
