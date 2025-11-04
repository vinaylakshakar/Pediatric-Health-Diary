//
//  heightCell1.swift
//  Baby_JournalApp
//
//  Created by Silstone on 01/03/21.
//

import UIKit

class heightCell1: UITableViewCell, UIPickerViewDelegate,UITextFieldDelegate {

    @IBOutlet weak var datefld: UITextField!
    override func awakeFromNib() {
        super.awakeFromNib()
        setDateMode()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

    @objc func setDateMode()  {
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
        //datefield.text = formatter.string(from: datePicker.date)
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
