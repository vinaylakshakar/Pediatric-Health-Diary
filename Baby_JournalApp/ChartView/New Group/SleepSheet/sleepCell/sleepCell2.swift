//
//  sleepCell2.swift
//  Baby_JournalApp
//
//  Created by Silstone on 26/02/21.
//

import UIKit

class sleepCell2: UITableViewCell {

    @IBOutlet weak var timepicker: UITextField!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

    @IBAction func action(_ sender: Any) {
        let timePicker = UIDatePicker()
        
        if #available(iOS 14, *) {
            
            timePicker.preferredDatePickerStyle = .wheels
            timePicker.sizeToFit()
        }

        timepicker.inputView = timePicker
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        timePicker.datePickerMode = UIDatePicker.Mode.time
        timepicker.text = formatter.string(from: timePicker.date)
        self.contentView.endEditing(true)

    }
}
