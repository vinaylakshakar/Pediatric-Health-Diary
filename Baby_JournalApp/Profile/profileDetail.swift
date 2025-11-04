//
//  profileDetail.swift
//  Baby_JournalApp
//
//  Created by Silstone on 15/02/21.
//

import UIKit

class profileDetail: UITableViewCell,UITextFieldDelegate, UIPickerViewDelegate {
    
    var timePicker = UIDatePicker()
    var datePickerView = UIDatePicker()

    
    @IBOutlet weak var dateTextField1: UITextField!
    @IBOutlet weak var boyView1: UIView!
    @IBOutlet weak var girlView1: UIView!
    @IBOutlet weak var timepicker1: UITextField!
    @IBOutlet weak var datepickerbtn1: UIButton!
    @IBOutlet weak var girlBtn1: UIButton!
    @IBOutlet weak var boyBtn1: UIButton!
    

    
    
    @IBAction func dateTapped(sender: UITextField) {
        let datePicker = UIDatePicker()
        datePicker.datePickerMode = .date
        datePicker.locale = .current
        if #available(iOS 14, *) {
            datePicker.preferredDatePickerStyle = .wheels
            datePicker.sizeToFit()
        }
        dateTextField1.inputView = datePicker
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        dateTextField1.text = formatter.string(from: datePicker.date)
        self.contentView.endEditing(true)
    }
    

    
    
    @IBAction func timeTapped(_ sender: UITextField) {
        
        let timePicker = UIDatePicker()
        
        if #available(iOS 14, *) {
            
            timePicker.preferredDatePickerStyle = .wheels
            timePicker.sizeToFit()
        }

        timepicker1.inputView = timePicker
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        timePicker.datePickerMode = .time
        timepicker1.text = formatter.string(from: timePicker.date)
        self.contentView.endEditing(true)



    }
    

        
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
