//
//  insightFeedCell4.swift
//  Baby_JournalApp
//
//  Created by Silstone on 24/02/21.
//

import UIKit

class insightFeedCell4: UITableViewCell,UITextFieldDelegate,UIPickerViewDelegate {

    @IBOutlet weak var timeFld: UITextField!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        timeFld.delegate = self
        self.timeFld.addTarget(self, action: #selector(setTimeMode), for: UIControl.Event.touchDown )
//        setTimeMode()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

    @objc func setTimeMode(textField: UITextField)  {
        //For Time
        let timePicker = UIDatePicker()
        timePicker.maximumDate = Date()
        if #available(iOS 13.4, *) {
            
            timePicker.preferredDatePickerStyle = .wheels
            timePicker.sizeToFit()
        }

        timeFld.inputView = timePicker
        let formatter1 = DateFormatter()
        formatter1.timeStyle = .short
        timePicker.datePickerMode = .time
        //timeField.text = formatter1.string(from: timePicker.date)
        timePicker.addTarget(self, action: #selector(handleTimePicker(sender:)), for: .valueChanged)
        self.contentView.endEditing(true)
    }
    
    @objc func handleTimePicker(sender: UIDatePicker) {
        let formatter1 = DateFormatter()
        formatter1.timeStyle = .short
        sender.datePickerMode = .time
        timeFld.text = formatter1.string(from: sender.date)
    }

}
