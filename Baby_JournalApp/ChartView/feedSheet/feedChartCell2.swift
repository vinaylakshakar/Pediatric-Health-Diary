//
//  feedChartCell2.swift
//  Baby_JournalApp
//
//  Created by Silstone on 24/02/21.
//

import UIKit

class feedChartCell2: UITableViewCell,UITextFieldDelegate, UIPickerViewDelegate {
    

    @IBOutlet weak var datefld: UITextField!
    override func awakeFromNib() {
        super.awakeFromNib()
        setDate()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        if selected {
            self.contentView.backgroundColor = .white
        } else {
            self.contentView.backgroundColor = .white
        }

        // Configure the view for the selected state
    }
    
    @objc func setDate() {
            let datePicker = UIDatePicker()
        datePicker.maximumDate = Date()
            datePicker.datePickerMode = .date
            datePicker.locale = .current
        if #available(iOS 13.4, *) {
                datePicker.preferredDatePickerStyle = .wheels
                datePicker.sizeToFit()
            }
            datefld.inputView = datePicker
            let formatter = DateFormatter()
            formatter.dateStyle = .medium
            formatter.timeStyle = .none
        datePicker.addTarget(self, action: #selector(handleDatePicker(sender:)), for: .valueChanged)
        self.contentView.endEditing(true)

            
        

    }
    
    @objc func handleDatePicker(sender: UIDatePicker) {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        datefld.text = formatter.string(from: sender.date)
    }



}
