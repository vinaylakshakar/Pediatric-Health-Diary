//
//  BottomCell2.swift
//  Baby_JournalApp
//
//  Created by Silstone on 16/02/21.
//

import UIKit

class BottomCell2: UITableViewCell, UITextFieldDelegate, UIPickerViewDelegate {

    @IBOutlet weak var datepicker_fld: UITextField!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func action_addDate(_ sender: Any) {
        let datePicker = UIDatePicker()
        datePicker.datePickerMode = .date
        datePicker.locale = .current
        if #available(iOS 14, *) {
            datePicker.preferredDatePickerStyle = .wheels
            datePicker.sizeToFit()
        }
        datepicker_fld.inputView = datePicker
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        datepicker_fld.text = formatter.string(from: datePicker.date)
        self.contentView.endEditing(true)


    }
}
