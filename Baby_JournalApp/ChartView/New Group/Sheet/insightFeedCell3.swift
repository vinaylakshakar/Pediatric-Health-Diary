//
//  insightFeedCell3.swift
//  Baby_JournalApp
//
//  Created by Silstone on 24/02/21.
//

import UIKit

class insightFeedCell3: UITableViewCell,UITextFieldDelegate, UIPickerViewDelegate {
    

    @IBOutlet weak var datepicker: UITextField!
    override func awakeFromNib() {
        super.awakeFromNib()
        datepicker.delegate = self
        datepicker.addTarget(self, action: #selector(setBreastFeedDate), for: UIControl.Event.touchDown)
//        setBreastFeedDate()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        

        // Configure the view for the selected state
    }
    
    @objc func setBreastFeedDate(textField: UITextField) {
            let datePicker = UIDatePicker()
        datePicker.maximumDate = Date()
            datePicker.datePickerMode = .date
            datePicker.locale = .current
        if #available(iOS 13.4, *) {
                datePicker.preferredDatePickerStyle = .wheels
                datePicker.sizeToFit()
            }
            datepicker.inputView = datePicker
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
        datepicker.text = formatter.string(from: sender.date)
    }


    

}
