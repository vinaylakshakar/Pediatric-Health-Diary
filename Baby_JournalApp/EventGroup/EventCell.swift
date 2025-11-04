//
//  EventCell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 05/02/21.
//

import UIKit

class EventCell: UITableViewCell {
    
    @IBOutlet weak var imageview_Event: UIImageView!
    @IBOutlet weak var event_Title: UILabel!
    
    @IBOutlet weak var event_Date: UILabel!
    @IBOutlet weak var playVideoBtn: UIButton!
    @IBOutlet weak var editEventBtn: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()

        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
