//
//  eventCell1.swift
//  Baby_JournalApp
//
//  Created by Silstone on 21/02/21.
//

import UIKit

class eventCell1: UITableViewCell {

    @IBOutlet weak var chooseEvent: UIButton!
    @IBOutlet weak var image_View: UIImageView!
    @IBOutlet weak var upload_Image: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
