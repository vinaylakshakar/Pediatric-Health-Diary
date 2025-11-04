//
//  VisitCell4.swift
//  Baby_JournalApp
//
//  Created by Silstone on 12/02/21.
//

import UIKit

class VisitCell4: UITableViewCell,UITextFieldDelegate,UIPickerViewDelegate {

    @IBOutlet weak var datetxt_field: UITextField!
    override func awakeFromNib() {
        super.awakeFromNib()
//        datetxt_field.delegate = self
//        datetxt_field.addTarget(self, action: #selector(setDate), for: UIControl.Event.touchDown)

        setDate()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @objc func setDate() {
        let datePicker = UIDatePicker()

        datePicker.datePickerMode = UIDatePicker.Mode.date
        datePicker.locale = .current
        datePicker.maximumDate = Date()
        if #available(iOS 13.4, *) {
                datePicker.preferredDatePickerStyle = .wheels
                datePicker.sizeToFit()
            }
        datetxt_field.inputView = datePicker
            let formatter = DateFormatter()
            formatter.dateFormat = "MMMM dd, yyyy"
//            formatter.dateStyle = .medium
//            formatter.timeStyle = .none
        datePicker.addTarget(self, action: #selector(handleDatePicker(sender:)), for: .valueChanged)
        self.contentView.endEditing(true)

            
        

    }
    
    @objc func handleDatePicker(sender: UIDatePicker) {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM dd, yyyy"
//        formatter.dateStyle = .medium
//        formatter.timeStyle = .none
        datetxt_field.text = formatter.string(from: sender.date)
    }


}
