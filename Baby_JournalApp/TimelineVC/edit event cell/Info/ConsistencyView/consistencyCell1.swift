//
//  consistencyCell1.swift
//  Baby_JournalApp
//
//  Created by Silstone on 22/02/21.
//

import UIKit

class consistencyCell1: UITableViewCell {

    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var type_lbl: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        if isSelected {
            backView.backgroundColor = #colorLiteral(red: 0.9333333333, green: 0.9333333333, blue: 0.937254902, alpha: 1)
            type_lbl.font = UIFont(name: "Poppins-Semibold", size: 18)
            type_lbl.textColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
            // your color or highlited here
        } else {
            backView.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
            type_lbl.font = UIFont(name: "Poppins-Regular", size: 16)
            type_lbl.textColor = #colorLiteral(red: 0.4, green: 0.4, blue: 0.4, alpha: 1)
           // your colour or highlighted here
        }

        // Configure the view for the selected state
    }

}
