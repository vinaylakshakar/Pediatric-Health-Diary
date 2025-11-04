//
//  consistency_Cell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 20/05/21.
//

import UIKit

class consistency_Cell: UITableViewCell {

    @IBOutlet weak var consistancy_Label: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        if isSelected {
            consistancy_Label.font = UIFont(name: "Poppins-Semibold", size: 18)
            consistancy_Label.textColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
            // your color or highlited here
        } else {
            consistancy_Label.font = UIFont(name: "Poppins-Regular", size: 16)
            consistancy_Label.textColor = #colorLiteral(red: 0.4, green: 0.4, blue: 0.4, alpha: 1)
           // your colour or highlighted here
        }

        // Configure the view for the selected state
    }

}
