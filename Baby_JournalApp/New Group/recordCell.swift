//
//  recordCell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 17/03/21.
//

import UIKit

class recordCell: UITableViewCell,UITextFieldDelegate, UIPickerViewDelegate {

    @IBOutlet weak var datefield: UITextField!
    @IBOutlet weak var timeField: UITextField!
    @IBOutlet weak var drop: UIButton!
    
    var timePicker = UIDatePicker()
    var datePickerView = UIDatePicker()

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    @IBAction func dateTap(_ sender: UITextField) {
        let datePicker = UIDatePicker()
        datePicker.datePickerMode = .date
        datePicker.locale = .current
        if #available(iOS 14, *) {
            datePicker.preferredDatePickerStyle = .wheels
            datePicker.sizeToFit()
        }
        datefield.inputView = datePicker
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        datefield.text = formatter.string(from: datePicker.date)
        self.contentView.endEditing(true)

    }
    
    @IBAction func timeTap(_ sender: UITextField) {
        let timePicker = UIDatePicker()
        
        if #available(iOS 14, *) {
            
            timePicker.preferredDatePickerStyle = .wheels
            timePicker.sizeToFit()
        }

        timeField.inputView = timePicker
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        timePicker.datePickerMode = .time
        timeField.text = formatter.string(from: timePicker.date)
        self.contentView.endEditing(true)

        
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
