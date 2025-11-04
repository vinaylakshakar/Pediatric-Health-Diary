//
//  DateCell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 04/02/21.
//

import UIKit



class DateCell: UITableViewCell, UITextFieldDelegate, UIPickerViewDelegate {


    
    
    @IBOutlet weak var datefld: UITextField!
    override func awakeFromNib() {
        super.awakeFromNib()
        datefld.delegate = self
        datefld.addTarget(self, action: #selector(setDateMode), for: UIControl.Event.touchDown)
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        if selected {
            self.contentView.backgroundColor = .clear
        } else {
            self.contentView.backgroundColor = .clear
        }

        // Configure the view for the selected state
    }

    
    
    @objc func setDateMode(textField: UITextField)  {
        let datePicker = UIDatePicker()
    datePicker.maximumDate = Date()
        datePicker.datePickerMode = .date
        datePicker.locale = .current
    if #available(iOS 13.4, *) {
            datePicker.preferredDatePickerStyle = .wheels
            datePicker.sizeToFit()
        }
        datefld.inputView = datePicker
//            let formatter = DateFormatter()
//            formatter.dateStyle = .medium
//            formatter.timeStyle = .none
    datePicker.addTarget(self, action: #selector(handleDatePicker(sender:)), for: .valueChanged)
    self.contentView.endEditing(true)


        
    }
    
    @objc func handleDatePicker(sender: UIDatePicker) {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        formatter.dateFormat = "MMMM dd, yyyy"
        datefld.text = formatter.string(from: sender.date)

    }
    
//    @IBAction func selectDate_Action(_ sender: Any) {
//        let datePicker = UIDatePicker()
//        datePicker.datePickerMode = .date
//        datePicker.locale = .current
//        if #available(iOS 14, *) {
//            datePicker.preferredDatePickerStyle = .wheels
//            datePicker.sizeToFit()
//        }
//        datefld.inputView = datePicker
//        let formatter = DateFormatter()
//        formatter.dateStyle = .medium
//        formatter.timeStyle = .none
//        datefld.text = formatter.string(from: datePicker.date)
//        self.contentView.endEditing(true)
//
//
//    }
}
