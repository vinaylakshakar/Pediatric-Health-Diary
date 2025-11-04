//
//  listCell1.swift
//  Baby_JournalApp
//
//  Created by Silstone on 12/02/21.
//

import UIKit

class listCell1: UITableViewCell {

    @IBOutlet weak var contact_type: UIButton!
    @IBOutlet weak var contact_name: UILabel!
    @IBOutlet weak var contact_address: UILabel!
    @IBOutlet weak var contact_phoneLable: UILabel!
    @IBOutlet weak var contact_phone: UIButton!
    @IBOutlet weak var nameHeight: NSLayoutConstraint!
    @IBOutlet weak var addressHeight: NSLayoutConstraint!
    @IBOutlet weak var editContactBtn: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
