//
//  pumpingCell1.swift
//  Baby_JournalApp
//
//  Created by Silstone on 26/02/21.
//

import UIKit

class pumpingCell1: UITableViewCell {

    @IBOutlet weak var unitLabel: UILabel!
    @IBOutlet weak var opensheet_Btn: UIButton!
    @IBOutlet weak var duration_fld: UITextField!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

    @IBAction func fld_action(_ sender: Any) {
        let datePicker = UIDatePicker()
        datePicker.datePickerMode = .time
        datePicker.locale = .current
        if #available(iOS 14, *) {
            datePicker.preferredDatePickerStyle = .wheels
            datePicker.sizeToFit()
        }
        duration_fld.inputView = datePicker
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        duration_fld.text = formatter.string(from: datePicker.date)
        self.contentView.endEditing(true)

    }
}
