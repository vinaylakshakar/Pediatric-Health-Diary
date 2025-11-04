//
//  consistencyCell2.swift
//  Baby_JournalApp
//
//  Created by Silstone on 22/02/21.
//

import UIKit

class consistencyCell2: UITableViewCell {
    
    @IBOutlet weak var typeLabel: UILabel!
    @IBOutlet weak var sheet: UIView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        if isSelected {
            sheet.backgroundColor = #colorLiteral(red: 0.9333333333, green: 0.9333333333, blue: 0.937254902, alpha: 1)
            typeLabel.font = UIFont(name: "Poppins-Semibold", size: 18)
            typeLabel.textColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
            // your color or highlited here
        } else {
            sheet.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
            typeLabel.font = UIFont(name: "Poppins-Regular", size: 16)
            typeLabel.textColor = #colorLiteral(red: 0.4, green: 0.4, blue: 0.4, alpha: 1)
           // your colour or highlighted here
        }

        // Configure the view for the selected state
    }

}
