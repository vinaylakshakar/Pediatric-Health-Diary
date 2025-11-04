//
//  newEventCell3.swift
//  Baby_JournalApp
//
//  Created by Silstone on 21/02/21.
//

import UIKit

class newEventCell3: UITableViewCell {

    @IBOutlet weak var time_fld: UITextField!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

    @IBAction func timeAction(_ sender: Any) {
        let timePicker = UIDatePicker()
        
        if #available(iOS 14, *) {
            
            timePicker.preferredDatePickerStyle = .wheels
            timePicker.sizeToFit()
        }

        time_fld.inputView = timePicker
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        timePicker.datePickerMode = UIDatePicker.Mode.time
        time_fld.text = formatter.string(from: timePicker.date)
        self.contentView.endEditing(true)


    }
}
