//
//  TimelineCell6.swift
//  Baby_JournalApp
//
//  Created by Silstone on 23/02/21.
//

import UIKit

class TimelineCell6: UITableViewCell {
    
    @IBOutlet weak var GrowthTimelbl: UILabel!
    @IBOutlet weak var GrowthTypelbl: UILabel!
    @IBOutlet weak var GrowthInfolbl: UILabel!
    
    @IBOutlet weak var GrowthType2lbl: UILabel!
    @IBOutlet weak var GrowthInfo2lbl: UILabel!
    
    @IBOutlet weak var ActivityTyplelbl: UILabel!
    @IBOutlet weak var ActivityImageView: UIImageView!
    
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
