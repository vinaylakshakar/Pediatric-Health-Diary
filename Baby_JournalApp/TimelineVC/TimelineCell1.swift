//
//  TimelineCell1.swift
//  Baby_JournalApp
//
//  Created by Silstone on 23/02/21.
//

import UIKit

class TimelineCell1: UITableViewCell {

    @IBOutlet weak var feedTimelbl: UILabel!
    @IBOutlet weak var feedInfolbl: UILabel!
    
    @IBOutlet weak var topLineImageView: UIImageView!
    @IBOutlet weak var bottumLineImageView: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
