//
//  DetailCell1.swift
//  Baby_JournalApp
//
//  Created by Silstone on 12/02/21.
//

import UIKit

class DetailCell1: UITableViewCell {

    @IBOutlet weak var pediatrician_name: UILabel!
    @IBOutlet weak var datetxt_field: UILabel!
    @IBOutlet weak var follow_datefld: UIButton!
    @IBOutlet weak var baby_image: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
