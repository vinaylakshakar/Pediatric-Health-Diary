//
//  visitCell5.swift
//  Baby_JournalApp
//
//  Created by Silstone on 22/02/21.
//

import UIKit

class visitCell5: UITableViewCell {

    @IBOutlet weak var timeField: UITextField!
    @IBOutlet weak var timeLabel: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        setTimeMode()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func setTimeMode()  {
        //For Time
        let timePicker = UIDatePicker()
        //timePicker.maximumDate = Date()
        if #available(iOS 13.4, *) {

            timePicker.preferredDatePickerStyle = .wheels
            timePicker.sizeToFit()
        }

        timeField?.inputView = timePicker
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
        formatter1.dateFormat = "hh:mm a"

        timeField?.text = formatter1.string(from: sender.date)
    }

}
