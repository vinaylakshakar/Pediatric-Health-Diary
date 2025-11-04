//
//  insightFeedCell5.swift
//  Baby_JournalApp
//
//  Created by Silstone on 24/02/21.
//

import UIKit

class insightFeedCell5: UITableViewCell {

    @IBOutlet weak var add_notefld: UITextView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        if selected {
            self.contentView.backgroundColor = .white
        } else {
            self.contentView.backgroundColor = .white
        }

        // Configure the view for the selected state
    }

}
