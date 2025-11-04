//
//  bloodListCell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 22/06/21.
//

import UIKit

class bloodListCell: UITableViewCell {
    

    @IBOutlet weak var bloodtype_text: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        if isSelected {
            bloodtype_text.font = UIFont(name: "Poppins-Semibold", size: 18)
            bloodtype_text.textColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
            // your color or highlited here
        } else {
            bloodtype_text.font = UIFont(name: "Poppins-Regular", size: 16)
            bloodtype_text.textColor = #colorLiteral(red: 0.4, green: 0.4, blue: 0.4, alpha: 1)
           // your colour or highlighted here
        }
        // Configure the view for the selected state
    }

}
