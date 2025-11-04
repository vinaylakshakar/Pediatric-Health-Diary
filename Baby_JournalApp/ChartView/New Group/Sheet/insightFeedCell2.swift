//
//  insightFeedCell2.swift
//  Baby_JournalApp
//
//  Created by Silstone on 24/02/21.
//

import UIKit

class insightFeedCell2: UITableViewCell,UITextFieldDelegate,UIPickerViewDelegate {
    @IBOutlet weak var minuteunit: UILabel!
    @IBOutlet weak var time2dropBtn: UIButton!
    @IBOutlet weak var right_BreastFld: UITextField!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
