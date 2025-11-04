//
//  btnCell4.swift
//  Baby_JournalApp
//
//  Created by Silstone on 11/02/21.
//

import UIKit

class btnCell4: UITableViewCell,UITextFieldDelegate, UIPickerViewDelegate {
    
    
    @IBOutlet weak var timetxt_fld: UITextField!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func timepick_Action(_ sender: Any) {
        let timePicker = UIDatePicker()
        
        if #available(iOS 14, *) {
            
            timePicker.preferredDatePickerStyle = .wheels
            timePicker.sizeToFit()
        }

        timetxt_fld.inputView = timePicker
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        timePicker.datePickerMode = UIDatePicker.Mode.time
        timetxt_fld.text = formatter.string(from: timePicker.date)
        self.contentView.endEditing(true)

    }

    }

