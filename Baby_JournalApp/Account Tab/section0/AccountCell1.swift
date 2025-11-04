//
//  AccountCell1.swift
//  Baby_JournalApp
//
//  Created by Silstone on 11/02/21.
//

import UIKit

class AccountCell1: UITableViewCell {

    @IBOutlet weak var imageCell: UIImageView!
    @IBOutlet weak var forwardBtn: UIView!
    @IBOutlet weak var subTitle: UILabel!
    @IBOutlet weak var lblProfile: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
