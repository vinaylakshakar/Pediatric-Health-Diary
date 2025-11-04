//
//  AddContactCell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 12/02/21.
//

import UIKit

class AddContactCell: UITableViewCell {

    @IBOutlet weak var datalbl: UILabel!
    @IBOutlet weak var title: UILabel!
    @IBOutlet weak var contactInfoField: UITextField!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
