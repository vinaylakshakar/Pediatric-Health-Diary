//
//  pumpingCell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 26/02/21.
//

import UIKit

class pumpingCell: UITableViewCell {

    @IBOutlet weak var rightBreastPumping: UILabel!
    @IBOutlet weak var leftBreastPumping: UILabel!
    @IBOutlet weak var pumpingTime: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
