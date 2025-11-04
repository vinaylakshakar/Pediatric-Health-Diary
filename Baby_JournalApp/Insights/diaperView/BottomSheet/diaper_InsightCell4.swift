//
//  diaper_InsightCell4.swift
//  Baby_JournalApp
//
//  Created by Silstone on 26/02/21.
//

import UIKit

class diaper_InsightCell4: UITableViewCell {

    @IBOutlet weak var datefld: UITextField!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

    @IBAction func dateselect(_ sender: Any) {
        let datePicker = UIDatePicker()
        datePicker.datePickerMode = .date
        datePicker.locale = .current
        if #available(iOS 14, *) {
            datePicker.preferredDatePickerStyle = .wheels
            datePicker.sizeToFit()
        }
        datefld.inputView = datePicker
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        datefld.text = formatter.string(from: datePicker.date)
        self.contentView.endEditing(true)

    }
}
