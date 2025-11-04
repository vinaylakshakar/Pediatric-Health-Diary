//
//  AddTimeEvent.swift
//  Baby_JournalApp
//
//  Created by Silstone on 08/02/21.
//

import UIKit

class AddTimeEvent: UITableViewCell,UIPickerViewDelegate,UITextFieldDelegate {

    @IBOutlet weak var timefld: UITextField!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func Action_date(_ sender: Any) {
        let timePicker = UIDatePicker()
        
        if #available(iOS 14, *) {
            
            timePicker.preferredDatePickerStyle = .wheels
            timePicker.sizeToFit()
        }

        timefld.inputView = timePicker
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        timePicker.datePickerMode = UIDatePicker.Mode.time
        timefld.text = formatter.string(from: timePicker.date)
        self.contentView.endEditing(true)

    }
}
