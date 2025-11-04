//
//  SleepPositionCell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 27/04/21.
//

import UIKit

class SleepPositionCell: UITableViewCell {

    @IBOutlet weak var positionLabel: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        if isSelected {
            positionLabel.font = UIFont(name: "Poppins-Semibold", size: 18)
            positionLabel.textColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
            // your color or highlited here
        } else {
            positionLabel.font = UIFont(name: "Poppins-Regular", size: 16)
            positionLabel.textColor = #colorLiteral(red: 0.4, green: 0.4, blue: 0.4, alpha: 1)
           // your colour or highlighted here
        }

        // Configure the view for the selected state
    }

}
