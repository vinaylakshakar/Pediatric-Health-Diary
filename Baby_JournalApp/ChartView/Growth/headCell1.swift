//
//  headCell1.swift
//  Baby_JournalApp
//
//  Created by Silstone on 01/03/21.
//

import UIKit

class headCell1: UITableViewCell, UITableViewDelegate, UIPickerViewDelegate {

    @IBOutlet weak var datefield: UITextField!
    override func awakeFromNib() {
        super.awakeFromNib()
        datefield.addTarget(self, action: #selector(setDateMode), for: UIControl.Event.touchDown)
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
        datefield.inputView = datePicker
//        let formatter = DateFormatter()
//        formatter.dateStyle = .medium
//        formatter.timeStyle = .none
//        formatter.dateFormat = "MMMM dd, yyyy"
        //datefield.text = formatter.string(from: datePicker.date)
        datePicker.addTarget(self, action: #selector(handleDatePicker(sender:)), for: .valueChanged)
        self.contentView.endEditing(true)
        
        
    }
    
    @objc func handleDatePicker(sender: UIDatePicker) {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        formatter.dateFormat = "MMMM dd, yyyy"
        datefield.text = formatter.string(from: sender.date)
    }
    



}
