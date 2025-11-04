//
//  feedChartCell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 24/02/21.
//

import UIKit
import iOSDropDown

class feedChartCell: UITableViewCell {

    @IBOutlet weak var dropBtn: UIButton!
    @IBOutlet weak var select: UITextField!
    
    override func awakeFromNib() {
        super.awakeFromNib()

        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        if selected {
            self.contentView.backgroundColor = .clear
        } else {
            self.contentView.backgroundColor = .clear
        }

//        select.optionArray = ["Solids", "Formula"]
//
//        //Its Id Values and its optional
//        select.optionIds = [1,23]

        // Configure the view for the selected state
    }

    
}
