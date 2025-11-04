//
//  headCell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 01/03/21.
//

import UIKit

class headCell: UITableViewCell {

    @IBOutlet weak var changeLabel: UILabel!
    @IBOutlet weak var dotBtn: UIButton!
    @IBOutlet weak var headHeightLabel: UILabel!
    @IBOutlet weak var datelbl: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
