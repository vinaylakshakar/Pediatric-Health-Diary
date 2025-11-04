//
//  AddSecondCell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 03/02/21.
//

import UIKit

class AddSecondCell: UITableViewCell {

    @IBOutlet weak var imageview_Event: UIImageView!
    @IBOutlet weak var event_Title: UILabel!
    @IBOutlet weak var event_Time: UILabel!
    
    @IBOutlet weak var topLineImageView: UIImageView!
    @IBOutlet weak var bottumLineImageView: UIImageView!
    @IBOutlet weak var bottumLineImageView1: UIImageView!
    @IBOutlet weak var bottumLineImageView2: UIImageView!
    @IBOutlet weak var bottumLineImageView3: UIImageView!
    @IBOutlet weak var btn1: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
