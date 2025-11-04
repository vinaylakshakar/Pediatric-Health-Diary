//
//  chart_historyCell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 25/02/21.
//

import UIKit

class chart_historyCell: UITableViewCell {

    @IBOutlet weak var leftright_lbl: UILabel!
    @IBOutlet weak var timefld: UILabel!
    @IBOutlet weak var duration_time: UILabel!
    @IBOutlet weak var actionsheet_edit: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
