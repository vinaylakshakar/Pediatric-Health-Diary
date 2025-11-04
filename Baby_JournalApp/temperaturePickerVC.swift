//
//  temperaturePickerVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 14/06/21.
//

import UIKit

protocol TempDataDelegate {
func tempDelegate(temperature: String, isTemp_C: Bool)
    
}

class temperaturePickerVC: UIViewController, UIPickerViewDelegate, UIPickerViewDataSource {
    
    var C_Option = ["32", "33", "34", "35", "36", "37", "38", "39", "40"] //array for 2nd textfield
    var C2_Option = [".00",".01", ".02", ".03", ".04", ".05", ".06", ".07", ".08", ".09"] //array for 2nd
    var F_Option = ["90", "91", "92", "93", "94", "95", "96", "97", "98", "99","100", "101", "102", "103", "104"] //array for 2nd textfield
    var F2_Option = [".00",".01", ".02", ".03", ".04", ".05", ".06", ".07", ".08", ".09"]
    var C  = "1"
    var C1 =  ".00"
    var F  = "1"
    var F2 =  ".00"


    var delegate : TempDataDelegate!
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        
        return 2

    }
    
    func pickerView(_ pickerView: UIPickerView, widthForComponent component: Int) -> CGFloat {
        if pickerView == celsiusPicker{

        return celsiusPicker.frame.size.width/2
        }
        
        else if pickerView == fahrenheitPicker {
            return fahrenheitPicker.frame.size.width/2

        }
        else {
            return fahrenheitPicker.frame.size.width/2

        }
        

    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if pickerView == celsiusPicker {

        switch component {
        case 0:
            return C_Option.count
        case 1:
            return C2_Option.count
        default:
            return 0
        }
        }
        else if pickerView == fahrenheitPicker {
            switch component {
            case 0:
                return F_Option.count
            case 1:
                return F2_Option.count
            default:
                return 0
            }

        }
        
        
    return 0
        
    }

func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
    
    if pickerView == celsiusPicker {

        switch component {
        case 0:
            
             return C_Option[row]
        case 1:

            return "\(C2_Option[row]) °C"
        default:
            return ""
        }

    }
    else if pickerView == fahrenheitPicker {
        
        switch component {
        

        case 0:

            return F_Option[row]
        case 1:

            return "\(F2_Option[row]) °F "
            
        default:
            return ""
        }

    }
    
    return String()
    }


    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        
        if pickerView == celsiusPicker {
            
        switch component {
        case 0:
            C = String(C_Option[row])
            

        case 1:
            C1  = String(C2_Option[row])


        default:

            break;
        }

        }
        
    
        else if pickerView == fahrenheitPicker {
            switch component {
            case 0:
//                CM = Float(CM_Option[row]) ?? 0
                F = String(F_Option[row])

            case 1:
//                CM2  = Float(CM2_Option[row]) ?? 0
                F2 = String(F2_Option[row])

            default:

                break;
            }

        }
    }


    @IBOutlet weak var fahrenheitPicker: UIPickerView!
    @IBOutlet weak var celsiusPicker: UIPickerView!
    @IBOutlet weak var temp_Segment: UISegmentedControl!
    override func viewDidLoad() {
        super.viewDidLoad()
        celsiusPicker.delegate = self
        celsiusPicker.dataSource = self
        fahrenheitPicker.delegate = self
        fahrenheitPicker.dataSource = self
        fahrenheitPicker.isHidden = true
        // Do any additional setup after loading the view.
    }
    
    @IBAction func cancelAction(_ sender: Any) {
        
        self.delegate.tempDelegate(temperature: "", isTemp_C: true )

        
    }
    @IBAction func doneAtion(_ sender: Any) {
        if temp_Segment.selectedSegmentIndex == 0  {

            self.delegate.tempDelegate(temperature: "\(C)\(C1)", isTemp_C: true)

        }
        else if temp_Segment.selectedSegmentIndex == 1  {


            self.delegate.tempDelegate(temperature: "\(F)\(F2)", isTemp_C: false)


     }

        
    }
    
    @IBAction func tempSegment_Action(_ sender: Any) {
        if temp_Segment.selectedSegmentIndex == 0 {
            celsiusPicker.isHidden = false
            fahrenheitPicker.isHidden = true
        }
        else if temp_Segment.selectedSegmentIndex == 1 {
            fahrenheitPicker.isHidden = false
            celsiusPicker.isHidden = true

        }
        else {
            print("error")
        }

    }

}
