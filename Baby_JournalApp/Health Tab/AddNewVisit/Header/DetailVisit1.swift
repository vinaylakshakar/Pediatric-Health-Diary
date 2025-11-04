//
//  DetailVisit1.swift
//  Baby_JournalApp
//
//  Created by Silstone on 12/02/21.
//

import UIKit

class DetailVisit1: UITableViewCell,UITextFieldDelegate, UIPickerViewDelegate {

    @IBOutlet weak var follow_datefld: UITextField!
    override func awakeFromNib() {
        super.awakeFromNib()

        setDate()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @objc func setDate() {
            let datePicker = UIDatePicker()
//        datePicker.maximumDate = Date()
        //vinay here-
        datePicker.minimumDate = Date()
            datePicker.datePickerMode = .date
            datePicker.locale = .current
        if #available(iOS 13.4, *) {
                datePicker.preferredDatePickerStyle = .wheels
                datePicker.sizeToFit()
            }
        follow_datefld.inputView = datePicker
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
        follow_datefld.text = formatter.string(from: sender.date)
    }

}
