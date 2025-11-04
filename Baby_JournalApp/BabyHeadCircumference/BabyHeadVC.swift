//
//  BabyHeadVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 09/06/21.
//

import UIKit

protocol PassCircumferenceDelegate {
    func passCircumferenceData(Circumference: String, isCircumference_cm: Bool)
}

class BabyHeadVC: UIViewController, UIPickerViewDataSource,UIPickerViewDelegate {
    
    var IN_Option = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10","11", "12", "13", "14", "15", "16", "17" ,"18", "19", "20"] //array for 2nd textfield
    var IN1_Option = [".00",".01", ".02", ".03", ".04", ".05", ".06", ".07", ".08", ".09"] //array for 2nd
    var CM_Option = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10","11", "12", "13", "14", "15", "16", "17" ,"18", "19", "20","21", "22", "23", "24", "25","26","27","28","29","30","31","32","33","34","35"] //array for 2nd textfield
    var CM2_Option = [".00",".01", ".02", ".03", ".04", ".05", ".06", ".07", ".08", ".09"] //array for 2nd textfield
    var IN  = "1"
    var IN1 =  ".00"
//    var CM = Float()
//    var CM2 = Float()
    var CM  = "1"
    var CM2 =  ".00"
    var delegate: PassCircumferenceDelegate!

    @IBOutlet weak var segment_view: UISegmentedControl!
    @IBOutlet weak var picker_INC: UIPickerView!
    @IBOutlet weak var picker_CM: UIPickerView!
    override func viewDidLoad() {
        super.viewDidLoad()
        picker_CM.delegate = self
        picker_CM.dataSource = self
        picker_INC.dataSource = self
        picker_INC.delegate = self
        picker_CM.isHidden = true
        picker_INC.tag = 1
        picker_INC.tag = 2

        // Do any additional setup after loading the view.
    }
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        if pickerView == picker_INC {
        return 2
        }
        else if pickerView == picker_CM {
            return 2
        }
        
        return 2

    }
    
    func pickerView(_ pickerView: UIPickerView, widthForComponent component: Int) -> CGFloat {
        if pickerView == picker_INC{

        return picker_INC.frame.size.width/2
        }
        
        else if pickerView == picker_CM {
            return picker_CM.frame.size.width/2

        }
        else {
            return picker_CM.frame.size.width/2

        }
        

    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if pickerView == picker_INC {

        switch component {
        case 0:
            return IN_Option.count
        case 1:
            return IN1_Option.count
        default:
            return 0
        }
        }
        else if pickerView == picker_CM {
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
    
    if pickerView == picker_INC {

        switch component {
        case 0:
            
             return IN_Option[row]
        case 1:

            return "\(IN1_Option[row]) in"
        default:
            return ""
        }

    }
    else if pickerView == picker_CM {
        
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
        
        if pickerView == picker_INC {
            
        switch component {
        case 0:
            IN = String(IN_Option[row])
            

        case 1:
            IN1  = String(IN1_Option[row])


        default:

            break;
        }

        }
        
    
        else if pickerView == picker_CM {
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

    @IBAction func actionCancel(_ sender: Any) {
        self.delegate.passCircumferenceData(Circumference: "", isCircumference_cm: false)

    }
    
    @IBAction func actionDone(_ sender: Any) {
        if segment_view.selectedSegmentIndex == 0  {
           // let row = self.pickerView.selectedRow(inComponent: 0)

        //self.delegate.passLengthData(length: "\(IN) \(IN1) ")
            self.delegate.passCircumferenceData(Circumference: "\(IN)\(IN1)", isCircumference_cm: false)
            
        }
        else if segment_view.selectedSegmentIndex == 1  {
 
            self.delegate.passCircumferenceData(Circumference: "\(CM)\(CM2)", isCircumference_cm: true)

            //let row = self.pickerView.selectedRow(inComponent: 1)

           // self.delegate.passLengthData(length: "\(CM) \(CM2) ")

        }

    }
    
    @IBAction func segmentAction(_ sender: Any) {
        if segment_view.selectedSegmentIndex == 0 {
            picker_INC.isHidden = false
            picker_CM.isHidden = true
        }
        else if segment_view.selectedSegmentIndex == 1 {
            picker_CM.isHidden = false
            picker_INC.isHidden = true

        }
        else {
            print("error")
        }

    }
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
