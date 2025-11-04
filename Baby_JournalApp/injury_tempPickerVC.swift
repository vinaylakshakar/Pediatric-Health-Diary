//
//  injury_tempPickerVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 14/06/21.
//

import UIKit


protocol TemperatureDataDelegate {
    func temperatureDelegate(temperature_injury: String, isTemp_C: Bool)
    
}


class injury_tempPickerVC: UIViewController, UIPickerViewDelegate, UIPickerViewDataSource {
    
    var C_Option = ["32", "33", "34", "35", "36", "37", "38", "39", "40"] //array for 2nd textfield
    var C2_Option = [".00",".01", ".02", ".03", ".04", ".05", ".06", ".07", ".08", ".09"] //array for 2nd
    var F_Option = ["90", "91", "92", "93", "94", "95", "96", "97", "98", "99","100", "101", "102", "103", "104"] //array for 2nd textfield
    var F2_Option = [".00",".01", ".02", ".03", ".04", ".05", ".06", ".07", ".08", ".09"]
    var C  = "1"
    var C1 =  ".00"
    var F  = "1"
    var F2 =  ".00"

    var delegate: TemperatureDataDelegate!
    

    @IBOutlet weak var fahrenheit_Picker: UIPickerView!
    @IBOutlet weak var celsius_Picker: UIPickerView!
    @IBOutlet weak var injury_tempSegment: UISegmentedControl!
    override func viewDidLoad() {
        super.viewDidLoad()
        fahrenheit_Picker.delegate = self
        fahrenheit_Picker.dataSource = self
        celsius_Picker.delegate = self
        celsius_Picker.dataSource = self
        fahrenheit_Picker.isHidden = true
        // Do any additional setup after loading the view.
    }
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        
        return 2

    }
    
    func pickerView(_ pickerView: UIPickerView, widthForComponent component: Int) -> CGFloat {
        if pickerView == celsius_Picker{

        return celsius_Picker.frame.size.width/2
        }
        
        else if pickerView == fahrenheit_Picker {
            return fahrenheit_Picker.frame.size.width/2

        }
        else {
            return fahrenheit_Picker.frame.size.width/2

        }
        

    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if pickerView == celsius_Picker {

        switch component {
        case 0:
            return C_Option.count
        case 1:
            return C2_Option.count
        default:
            return 0
        }
        }
        else if pickerView == fahrenheit_Picker {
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
    
    if pickerView == celsius_Picker {

        switch component {
        case 0:
            
             return C_Option[row]
        case 1:

            return "\(C2_Option[row]) °C"
        default:
            return ""
        }

    }
    else if pickerView == fahrenheit_Picker {
        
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
        
        if pickerView == celsius_Picker {
            
        switch component {
        case 0:
            C = String(C_Option[row])
            

        case 1:
            C1  = String(C2_Option[row])


        default:

            break;
        }

        }
        
    
        else if pickerView == fahrenheit_Picker {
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

    
    @IBAction func injury_CancelAction(_ sender: Any) {
        self.delegate.temperatureDelegate(temperature_injury: "", isTemp_C: true)

        
    }
    @IBAction func injury_DoneAction(_ sender: Any) {
        
        if injury_tempSegment.selectedSegmentIndex == 0  {

            self.delegate.temperatureDelegate(temperature_injury: "\(C)\(C1)", isTemp_C: true)

        }
        else if injury_tempSegment.selectedSegmentIndex == 1  {


            self.delegate.temperatureDelegate(temperature_injury: "\(F)\(F2)", isTemp_C: false)


     }

    }
    
    @IBAction func injurySegment_Action(_ sender: Any) {
        if injury_tempSegment.selectedSegmentIndex == 0 {
            celsius_Picker.isHidden = false
            fahrenheit_Picker.isHidden = true
        }
        else if injury_tempSegment.selectedSegmentIndex == 1 {
            fahrenheit_Picker.isHidden = false
            celsius_Picker.isHidden = true

        }
        else {
            print("error")
        }

        
    }

}
