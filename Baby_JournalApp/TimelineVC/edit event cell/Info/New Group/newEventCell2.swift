//
//  newEventCell2.swift
//  Baby_JournalApp
//
//  Created by Silstone on 21/02/21.
//

import UIKit

class newEventCell2: UITableViewCell,UIPickerViewDelegate, UITextFieldDelegate {

    @IBOutlet weak var date_fld: UITextField!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

    @IBAction func date_Action(_ sender: Any) {
        let datePicker = UIDatePicker()
        datePicker.datePickerMode = .date
        datePicker.locale = .current
        if #available(iOS 14, *) {
            datePicker.preferredDatePickerStyle = .wheels
            datePicker.sizeToFit()
        }
        date_fld.inputView = datePicker
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        date_fld.text = formatter.string(from: datePicker.date)
        self.contentView.endEditing(true)


    }
}
