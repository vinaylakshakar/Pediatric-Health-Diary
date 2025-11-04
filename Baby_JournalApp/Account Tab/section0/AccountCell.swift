//
//  AccountCell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 11/02/21.
//

import UIKit

class AccountCell: UITableViewCell {

    @IBOutlet weak var forwardBtn: UIButton!
    @IBOutlet weak var imagecell: UIImageView!
    @IBOutlet weak var subTitle: UILabel!
    @IBOutlet weak var Label1: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
