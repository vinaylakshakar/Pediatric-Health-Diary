//
//  circumferencePickerVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 11/06/21.
//

import UIKit

protocol GrowthHeadDelegate {
    func growthHeadData(head_length: String, isLength_cm: Bool)
}

class circumferencePickerVC: UIViewController, UIPickerViewDelegate, UIPickerViewDataSource {
    
    var IN_Option = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10","11", "12", "13", "14", "15", "16", "17" ,"18", "19", "20"] //array for 2nd textfield
    var IN1_Option = [".00",".01", ".02", ".03", ".04", ".05", ".06", ".07", ".08", ".09"] //array for 2nd
    var CM_Option = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10","11", "12", "13", "14", "15", "16", "17" ,"18", "19", "20","21", "22", "23", "24", "25","26","27","28","29","30","31","32","33","34","35"] //array for 2nd textfield
    var CM2_Option = [".00",".01", ".02", ".03", ".04", ".05", ".06", ".07", ".08", ".09"] //array for 2nd textfield
    var IN  = "1"
    var IN1 =  ".00"
    var CM  = "1"
    var CM2 =  ".00"

    var delegate: GrowthHeadDelegate!

    @IBOutlet weak var segmentView: UISegmentedControl!
    @IBOutlet weak var incPicker: UIPickerView!
    @IBOutlet weak var cmPicker: UIPickerView!
    override func viewDidLoad() {
        super.viewDidLoad()
        incPicker.delegate = self
        incPicker.dataSource = self
        cmPicker.delegate = self
        cmPicker.dataSource = self
        cmPicker.isHidden = true
        // Do any additional setup after loading the view.
    }
    


    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        if pickerView == incPicker {
        return 2
        }
        else if pickerView == cmPicker {
            return 2
        }
        
        return 2

    }
    
    func pickerView(_ pickerView: UIPickerView, widthForComponent component: Int) -> CGFloat {
        if pickerView == incPicker{

        return incPicker.frame.size.width/2
        }
        
        else if pickerView == cmPicker {
            return cmPicker.frame.size.width/2

        }
        else {
            return cmPicker.frame.size.width/2

        }
        

    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if pickerView == incPicker {

        switch component {
        case 0:
            return IN_Option.count
        case 1:
            return IN1_Option.count
        default:
            return 0
        }
        }
        else if pickerView == cmPicker {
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
    
    if pickerView == incPicker {

        switch component {
        case 0:
            
             return IN_Option[row]
        case 1:

            return "\(IN1_Option[row]) in"
        default:
            return ""
        }

    }
    else if pickerView == cmPicker {
        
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
        
        if pickerView == incPicker {
            
        switch component {
        case 0:
            IN = String(IN_Option[row])
            

        case 1:
            IN1  = String(IN1_Option[row])


        default:

            break;
        }

        }
        
    
        else if pickerView == cmPicker {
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
    
    @IBAction func cancelMove(_ sender: Any) {
        self.delegate.growthHeadData(head_length: "", isLength_cm: false)

    }
    @IBAction func doneMove(_ sender: Any) {
        if segmentView.selectedSegmentIndex == 0  {
            self.delegate.growthHeadData(head_length: "\(IN)\(IN1)", isLength_cm: false)
            
        }
        else if segmentView.selectedSegmentIndex == 1  {
 
            
            self.delegate.growthHeadData(head_length: "\(CM)\(CM2)", isLength_cm: true)

        }


    }
    
    @IBAction func segmentAction(_ sender: Any) {
        if segmentView.selectedSegmentIndex == 0 {
            incPicker.isHidden = false
            cmPicker.isHidden = true
        }
        else if segmentView.selectedSegmentIndex == 1 {
            cmPicker.isHidden = false
            incPicker.isHidden = true

        }
        else {
            print("error")
        }

    }
}
