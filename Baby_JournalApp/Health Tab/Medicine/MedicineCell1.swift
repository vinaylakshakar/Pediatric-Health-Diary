//
//  MedicineCell1.swift
//  Baby_JournalApp
//
//  Created by Silstone on 11/02/21.
//

import UIKit

class MedicineCell1: UITableViewCell {

    @IBOutlet weak var medname: UILabel!
    @IBOutlet weak var dosage: UILabel!
    @IBOutlet weak var nextdosageTime: UIButton!
    
    @IBOutlet weak var dotBtn: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
