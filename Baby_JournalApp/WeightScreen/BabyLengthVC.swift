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
    var IN_Option = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10"] //array for 2nd textfield
    var IN1_Option = [".01", ".02", ".03", ".04", ".05", ".06", ".07", ".08", ".09", ".10"] //array for 2nd
    var CM_Option = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10"] //array for 2nd textfield
    var CM2_Option = [".01", ".02", ".03", ".04", ".05", ".06", ".07", ".08", ".09", ".10"] //array for 2nd textfield
    var IN  = String()
    var IN1 =  String ()
    var CM = Float()
    var CM2 = Float()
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
        if picker_inches.tag ==  1 {
        return 2
        }
        else if picker_cm.tag == 2 {
            return 2
        }
        
        return 2

    }
    
    func pickerView(_ pickerView: UIPickerView, widthForComponent component: Int) -> CGFloat {
        if picker_inches.tag ==  1 {

        return picker_inches.frame.size.width/2
        }
        
        else if picker_cm.tag == 2 {
            return picker_cm.frame.size.width/2

        }
        else {
            return picker_cm.frame.size.width/2

        }
        

    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if picker_inches.tag ==  1 {

        switch component {
        case 0:
            return IN_Option.count
        case 1:
            return IN1_Option.count
        default:
            return 0
        }
        }
        else if picker_cm.tag ==  2 {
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
    
    if picker_inches.tag == 1 {

        switch component {
        case 0:
            
             return IN_Option[row]
        case 1:

            return "\(IN1_Option[row]) In"
        default:
            return ""
        }

    }
    else if picker_cm.tag == 2 {
        
        switch component {
        

        case 0:

            return CM_Option[row]
        case 1:

            return "\(CM2_Option[row]) IN "
            
        default:
            return ""
        }

    }
    
    return String()
    }


    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        
        if picker_inches.tag == 1 {
            
        switch component {
        case 0:
            IN = String(IN_Option[row])
            

        case 1:
            IN1  = String(IN1_Option[row])


        default:

            break;
        }

        }
        
    
        else if picker_cm.tag == 2 {
            switch component {
            case 0:
                CM = Float(CM_Option[row]) ?? 0

            case 1:
                CM2  = Float(CM2_Option[row]) ?? 0

            default:

                break;
            }

        }
    }

    @IBAction func done_action(_ sender: Any) {
        if picker_inches.tag == 1 {
           // let row = self.pickerView.selectedRow(inComponent: 0)

        //self.delegate.passLengthData(length: "\(IN) \(IN1) ")
            self.delegate.passLengthData(length: "\(IN)\(IN1)", isLength_cm: false)
            
        }
        else if picker_cm.tag == 2 {
            
            //let row = self.pickerView.selectedRow(inComponent: 1)

           // self.delegate.passLengthData(length: "\(CM) \(CM2) ")
            self.delegate.passLengthData(length: "\(IN)\(IN1)", isLength_cm: true)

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
