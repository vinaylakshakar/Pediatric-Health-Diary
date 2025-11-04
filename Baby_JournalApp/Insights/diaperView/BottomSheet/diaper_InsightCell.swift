//
//  diaper_InsightCell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 26/02/21.
//

import UIKit

class diaper_InsightCell: UITableViewCell {

    
    @IBOutlet weak var colorBtn: UIButton!
    @IBOutlet weak var editDelete: UIButton!
    @IBOutlet weak var consistencyfld: UILabel!
    @IBOutlet weak var typeLabel: UILabel!
    @IBOutlet weak var timeLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
