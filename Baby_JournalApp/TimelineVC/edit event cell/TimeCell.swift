//
//  TimeCell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 04/02/21.
//

import UIKit

class TimeCell: UITableViewCell,UITextFieldDelegate,UIPickerViewDelegate {
    var selectedDate : NSDate!

    @IBOutlet weak var time_fld: UITextField!
    override func awakeFromNib() {
        super.awakeFromNib()
        time_fld.delegate = self
        time_fld.addTarget(self, action: #selector(setTimeMode), for: UIControl.Event.touchDown)
        // Initialization code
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
    
    @objc func setTimeMode(textField: UITextField)  {
        //For Time
        let timePicker = UIDatePicker()
        timePicker.datePickerMode = .time
        //timePicker.maximumDate = Date()
        if #available(iOS 13.4, *) {
            timePicker.date = Date()
            timePicker.preferredDatePickerStyle = .wheels
            timePicker.sizeToFit()
        }

        time_fld.inputView = timePicker

//        timePicker.maximumDate = NSDate(timeIntervalSinceNow:0) as Date
        
        
        //timeField.text = formatter1.string(from: timePicker.date)
        timePicker.addTarget(self, action: #selector(handleTimePicker(sender:)), for: .valueChanged)
        self.contentView.endEditing(true)
    }
    
    @objc func handleTimePicker(sender: UIDatePicker) {
        let formatter1 = DateFormatter()
        formatter1.timeStyle = .short
        sender.datePickerMode = .time
        formatter1.dateFormat = "hh:mm a"

        time_fld.text = formatter1.string(from: sender.date)
    }
//    @IBAction func action_TimeFld(_ sender: Any) {
//        let timePicker = UIDatePicker()
//
//        if #available(iOS 14, *) {
//
//            timePicker.preferredDatePickerStyle = .wheels
//            timePicker.sizeToFit()
//        }
//
//        time_fld.inputView = timePicker
//        let formatter = DateFormatter()
//        formatter.timeStyle = .short
//        timePicker.datePickerMode = UIDatePicker.Mode.time
//        time_fld.text = formatter.string(from: timePicker.date)
//        self.contentView.endEditing(true)
//
//
//    }
}
