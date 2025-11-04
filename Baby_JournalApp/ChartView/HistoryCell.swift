//
//  HistoryCell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 25/02/21.
//

import UIKit

class HistoryCell: UITableViewCell {

    @IBOutlet weak var source_lbl: UILabel!
    @IBOutlet weak var edit_delete: UIButton!
    @IBOutlet weak var type_lbl: UILabel!
    @IBOutlet weak var date_label: UILabel!
    @IBOutlet weak var editFeedView: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
    
}
