//
//  recordCell.swift
//  Baby_JournalApp
//
//  Created on 17/03/21.
//

import UIKit

class recordCell: UITableViewCell,UITextFieldDelegate {

    @IBOutlet weak var datefield: UITextField!
    @IBOutlet weak var timeField: UITextField!
    @IBOutlet weak var drop: UIButton!
    @IBOutlet weak var addBabyBtn: UIButton!
    @IBOutlet weak var removeBabyBtn: UIButton!
    @IBOutlet weak var addBabyStackBtn: UIButton!
    @IBOutlet weak var removeBabyStackBtn: UIButton!
    @IBOutlet weak var addBabyView: UIView!
    @IBOutlet weak var removeBabyView: UIView!
    @IBOutlet weak var stackBtnView: UIStackView!
    @IBOutlet weak var babyNameField: UITextField!
    @IBOutlet weak var babyBoyBtn: UIButton!
    @IBOutlet weak var babyGirlBtn: UIButton!
    var myPickerView: UIPickerView! = UIPickerView()
    @IBOutlet weak var birthModeField: UITextField!
    @IBOutlet weak var bornHospitalField: UITextField!
    var activePickerView: Int = 0
    var deliveryModeArray = ["Cesarean", "Normal"]
//    var selectedDate = NSDate()
    var datePicker = UIDatePicker()
    var timePicker = UIDatePicker()
    @IBOutlet weak var searchLocation_Btn: UIButton!
   

    override func awakeFromNib() {
        super.awakeFromNib()
        
        self.datefield.inputView = self.datePicker
        self.datePicker.maximumDate = Date()
        self.datePicker.datePickerMode = .date
        self.datePicker.date = Date()
        self.datePicker.preferredDatePickerStyle = .wheels
        self.datePicker.addTarget(self, action: #selector(handleDatePicker(sender:)), for: .valueChanged)

        self.timeField.inputView = self.timePicker
       self.timePicker.datePickerMode = .time
        self.timePicker.maximumDate = Date()
        self.timePicker.date = Date()

        self.timePicker.preferredDatePickerStyle = .wheels
        self.timePicker.addTarget(self, action: #selector(handleTimePicker(sender:)), for: .valueChanged)
        self.timeField.isUserInteractionEnabled = false
        birthModeField.delegate = self
        // Initialization code
        setPickerView()
    }
    

    @objc func handleDatePicker(sender: UIDatePicker) {
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "MMMM dd, yyyy"
        dateFormatter.timeZone = TimeZone(abbreviation: "UTC")
        datefield.text = dateFormatter.string(from: sender.date)
        self.timePicker.date = sender.date
        self.timeField.text = ""
        self.timeField.isUserInteractionEnabled = true
    }
    
    @objc func handleTimePicker(sender: UIDatePicker) {
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "hh:mm a"
        timeField.text = dateFormatter.string(from: sender.date)
    }
    
    func setPickerView()  {
        //birthModeField.text = deliveryModeArray[0]
        myPickerView.delegate = self
        myPickerView.dataSource = self
        birthModeField.inputView = myPickerView
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        if birthModeField.text == "" {
            birthModeField.text = deliveryModeArray[0]
        }
            print("done click ")
     }
    

//    @IBAction func dateTap(_ sender: UITextField) {
//        let datePicker = UIDatePicker()
//        datePicker.datePickerMode = .date
//        datePicker.locale = .current
//        if #available(iOS 13.4, *) {
//            datePicker.preferredDatePickerStyle = .wheels
//            datePicker.sizeToFit()
//        }
//        datefield.inputView = datePicker
//        let formatter = DateFormatter()
//        formatter.dateStyle = .medium
//        formatter.timeStyle = .none
//        datefield.text = formatter.string(from: datePicker.date)
//        self.contentView.endEditing(true)
//
//    }
    
//    @IBAction func timeTap(_ sender: UITextField) {
//        let timePicker = UIDatePicker()
//
//        if #available(iOS 13.4, *) {
//
//            timePicker.preferredDatePickerStyle = .wheels
//            timePicker.sizeToFit()
//        }
//
//        timeField.inputView = timePicker
//        let formatter = DateFormatter()
//        formatter.timeStyle = .short
//        timePicker.datePickerMode = .time
//        timeField.text = formatter.string(from: timePicker.date)
//        self.contentView.endEditing(true)
//
//
//    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
extension recordCell: UIPickerViewDataSource {
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return 2
    }
}

extension recordCell: UIPickerViewDelegate {

    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String?
    {
        return deliveryModeArray[row]
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int)
    {
        birthModeField.text = deliveryModeArray[row]
    }
}
