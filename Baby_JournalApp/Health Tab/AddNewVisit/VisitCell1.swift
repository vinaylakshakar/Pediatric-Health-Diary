//
//  VisitCell1.swift
//  Baby_JournalApp
//
//  Created by Silstone on 12/02/21.
//

import UIKit

class VisitCell1: UITableViewCell {
    
    @IBOutlet weak var pediatrician_name: UITextField!
    @IBOutlet weak var uploadImage: UIImageView!
    @IBOutlet weak var uploadBtn: UIButton!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
