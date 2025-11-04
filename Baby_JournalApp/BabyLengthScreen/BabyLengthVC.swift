//
//  BabyLengthVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 01/06/21.
//

import UIKit

protocol PassLengthDelegate {
    func passLengthData(length: String, isLength_cm: Bool)
}

class BabyLengthVC: UIViewController,UIPickerViewDelegate, UIPickerViewDataSource  {
    
    @IBOutlet weak var picker_cm: UIPickerView!
    @IBOutlet weak var picker_inches: UIPickerView!
    @IBOutlet weak var segment1: UISegmentedControl!
    var IN_Option = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10","11", "12", "13", "14", "15", "16", "17", "18", "19", "20","21","22", "23", "23", "24", "25", "26", "27", "28", "29", "30","31","32", "33", "34", "35", "36", "37", "38", "39", "40", "41","42", "43", "44", "45", "46", "47", "48", "49", "50"] //array for 2nd textfield
    var IN1_Option = [".00",".01", ".02", ".03", ".04", ".05", ".06", ".07", ".08", ".09"] //array for 2nd
    var CM_Option = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10","11", "12", "13", "14", "15", "16", "17", "18", "19", "20","21","22", "23", "23", "24", "25", "26", "27", "28", "29", "30","31","32", "33", "34", "35", "36", "37", "38", "39", "40", "41","42", "43", "44", "45", "46", "47", "48", "49", "50","51", "52", "53", "54", "55", "56", "57", "58", "59", "60","61", "62", "63", "64", "65", "66", "67", "68", "69", "70","71","72", "73", "74", "75", "76", "77", "78", "79", "80","81","82", "83", "84", "85", "86", "87", "88", "89", "90", "91","92", "93", "94", "95", "96", "97", "98", "99", "100"] //array for 2nd textfield
    var CM2_Option = [".00",".01", ".02", ".03", ".04", ".05", ".06", ".07", ".08", ".09"] //array for 2nd textfield
    var IN  = "1"
    var IN1 =  ".00"
//    var CM = Float()
//    var CM2 = Float()
    var CM  = "1"
    var CM2 =  ".00"

    var delegate: PassLengthDelegate!

    override func viewDidLoad() {
        super.viewDidLoad()
        picker_cm.delegate = self
        picker_cm.dataSource = self
        picker_inches.dataSource = self
        picker_inches.delegate = self
        picker_cm.isHidden = true
        picker_inches.tag = 1
        picker_cm.tag = 2

        // Do any additional setup after loading the view.
    }
    

    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        if pickerView == picker_inches {
        return 2
        }
        else if pickerView == picker_cm {
            return 2
        }
        
        return 2

    }
    
    func pickerView(_ pickerView: UIPickerView, widthForComponent component: Int) -> CGFloat {
        if pickerView == picker_inches{

        return picker_inches.frame.size.width/2
        }
        
        else if pickerView == picker_cm {
            return picker_cm.frame.size.width/2

        }
        else {
            return picker_cm.frame.size.width/2

        }
        

    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if pickerView == picker_inches {

        switch component {
        case 0:
            return IN_Option.count
        case 1:
            return IN1_Option.count
        default:
            return 0
        }
        }
        else if pickerView == picker_cm {
            switch component {
            case 0:
                return CM_Option.count
            case 1:
                return CM2_Option.count
            default:
                return 0
            }

        }
        
        
    return 0
        
    }

func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
    
    if pickerView == picker_inches {

        switch component {
        case 0:
            
             return IN_Option[row]
        case 1:

            return "\(IN1_Option[row]) in"
        default:
            return ""
        }

    }
    else if pickerView == picker_cm {
        
        switch component {
        

        case 0:

            return CM_Option[row]
        case 1:

            return "\(CM2_Option[row]) cm"
            
        default:
            return ""
        }

    }
    
    return String()
    }


    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        
        if pickerView == picker_inches {
            
        switch component {
        case 0:
            IN = String(IN_Option[row])
            

        case 1:
            IN1  = String(IN1_Option[row])


        default:

            break;
        }

        }
        
    
        else if pickerView == picker_cm {
            switch component {
            case 0:
//                CM = Float(CM_Option[row]) ?? 0
                CM = String(CM_Option[row])

            case 1:
//                CM2  = Float(CM2_Option[row]) ?? 0
                CM2 = String(CM2_Option[row])

            default:

                break;
            }

        }
    }

    @IBAction func cancel_action(_ sender: Any) {
        
        self.delegate.passLengthData(length: "", isLength_cm: false)
    }
    
    @IBAction func done_action(_ sender: Any) {
        if segment1.selectedSegmentIndex == 0  {
           // let row = self.pickerView.selectedRow(inComponent: 0)

        //self.delegate.passLengthData(length: "\(IN) \(IN1) ")
            self.delegate.passLengthData(length: "\(IN)\(IN1)", isLength_cm: false)
            
        }
        else if segment1.selectedSegmentIndex == 1  {
 
            
            //let row = self.pickerView.selectedRow(inComponent: 1)

           // self.delegate.passLengthData(length: "\(CM) \(CM2) ")
            self.delegate.passLengthData(length: "\(CM)\(CM2)", isLength_cm: true)

        }

    }
    @IBAction func segment_action(_ sender: Any)
    {
        if segment1.selectedSegmentIndex == 0 {
            picker_inches.isHidden = false
            picker_cm.isHidden = true
        }
        else if segment1.selectedSegmentIndex == 1 {
            picker_cm.isHidden = false
            picker_inches.isHidden = true

        }
        else {
            print("error")
        }
    }
}
