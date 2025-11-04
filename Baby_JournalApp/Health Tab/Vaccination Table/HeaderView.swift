//
//  HeaderView.swift
//  Baby_JournalApp
//
//  Created by Silstone on 16/02/21.
//

import UIKit

class HeaderView: UITableViewCell {

    @IBOutlet weak var babybirthimage: UIImageView!
    @IBOutlet weak var imageCircle: UIImageView!
    @IBOutlet weak var birthlbl: UILabel!
    @IBOutlet weak var imageview: UIView!
    @IBOutlet weak var add: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
