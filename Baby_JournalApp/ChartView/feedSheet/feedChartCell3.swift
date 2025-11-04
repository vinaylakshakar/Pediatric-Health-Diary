//
//  feedChartCell3.swift
//  Baby_JournalApp
//
//  Created by Silstone on 24/02/21.
//

import UIKit

class feedChartCell3: UITableViewCell,UITextFieldDelegate,UIPickerViewDelegate {

    @IBOutlet weak var timefld: UITextField!
    override func awakeFromNib() {
        super.awakeFromNib()
        self.setTimeMode()
        timefld.addTarget(self, action: #selector(setTimeMode), for: UIControl.Event.touchDown)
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
    
    @objc func setTimeMode()  {
        //For Time
        let timePicker = UIDatePicker()
        timePicker.maximumDate = Date()
        if #available(iOS 13.4, *) {
            
            timePicker.preferredDatePickerStyle = .wheels
            timePicker.sizeToFit()
        }

        timefld.inputView = timePicker
        let formatter1 = DateFormatter()
        formatter1.timeStyle = .short
        timePicker.datePickerMode = .dateAndTime
        //timeField.text = formatter1.string(from: timePicker.date)
        timePicker.addTarget(self, action: #selector(handleTimePicker(sender:)), for: .valueChanged)
        self.contentView.endEditing(true)
    }
    
    @objc func handleTimePicker(sender: UIDatePicker) {
        let formatter1 = DateFormatter()
        formatter1.timeStyle = .short
        sender.datePickerMode = .dateAndTime
        formatter1.dateFormat = "MMMM dd, yyyy hh:mm a"
        timefld.text = formatter1.string(from: sender.date)
    }

    
}
