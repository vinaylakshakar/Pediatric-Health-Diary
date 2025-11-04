//
//  visitCell6.swift
//  Baby_JournalApp
//
//  Created by Silstone on 22/02/21.
//

import UIKit

class visitCell6: UITableViewCell,UITextFieldDelegate, UIPickerViewDelegate {

    @IBOutlet weak var followLabel: UILabel!
    @IBOutlet weak var followField: UITextField!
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
        datePicker.minimumDate = Date()

            datePicker.datePickerMode = .date
            datePicker.locale = .current
        if #available(iOS 13.4, *) {
            
                datePicker.preferredDatePickerStyle = .wheels
                datePicker.sizeToFit()
            }
         followField?.inputView = datePicker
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
        followField?.text = formatter.string(from: sender.date)
    }

}
