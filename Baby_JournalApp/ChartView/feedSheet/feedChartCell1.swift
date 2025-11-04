//
//  feedChartCell1.swift
//  Baby_JournalApp
//
//  Created by Silstone on 24/02/21.
//

import UIKit

class feedChartCell1: UITableViewCell {

    @IBOutlet weak var source_fld: UITextField!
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

        // Configure the view for the selected state
    }
    
}
