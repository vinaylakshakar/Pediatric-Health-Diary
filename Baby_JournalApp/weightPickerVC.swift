//
//  weightPickerVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 11/06/21.
//

import UIKit

protocol GrowthWeightDelegate {
    func growthWeightData(growth_weight: String, isWeight_kg: Bool)
}

class weightPickerVC: UIViewController,UIPickerViewDelegate, UIPickerViewDataSource {
    
    var Kg_Option = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10","11", "12", "13", "14", "15", "16", "17", "18", "19", "20","21","22"] //array for 2nd textfield
    var Kg2_Option = [ ".00",".01", ".02", ".03", ".04", ".05", ".06", ".07", ".08", ".09"] //array for 2nd textfield
    var LB_Option = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10","11", "12", "13", "14", "15", "16", "17", "18", "19", "20","21", "22", "23", "24", "25", "26", "27", "28", "29", "30","31", "32", "33", "34", "35", "36", "37", "38", "39", "40","41", "42", "43", "44", "45", "46", "47", "48", "49", "50"] //array for 2nd textfield
    var LB2_Option = [".00",".01", ".02", ".03", ".04", ".05", ".06", ".07", ".08", ".09", ".10",".11",".12",".13",".14",".15",".16"] //array for 2nd textfield

    var KG  = "1"
    var KG1 =  ".00"
        var Lb = "1"
        var Lb1 = ".00"

    var delegate: GrowthWeightDelegate!


    @IBOutlet weak var weightSegment: UISegmentedControl!
    @IBOutlet weak var pickerKg: UIPickerView!
    @IBOutlet weak var pickerLbs: UIPickerView!
    override func viewDidLoad() {
        super.viewDidLoad()
        pickerKg.delegate = self
        pickerKg.dataSource = self
        pickerLbs.delegate = self
        pickerLbs.dataSource = self
        pickerLbs.isHidden = true
        // Do any additional setup after loading the view.
    }
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        if pickerView == pickerKg {
        return 2
        }
        else if pickerView == pickerLbs {
            return 2
        }
        
        return 2
    }

    func pickerView(_ pickerView: UIPickerView, widthForComponent component: Int) -> CGFloat {
        if pickerView ==  pickerKg {

        return pickerKg.frame.size.width/2
        }
        else if pickerView == pickerLbs {
            return pickerLbs.frame.size.width/2

        }
        else {
            return pickerLbs.frame.size.width/2

        }
    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if pickerView ==  pickerKg {

        switch component {
        case 0:
            return Kg_Option.count
        case 1:
            return Kg2_Option.count
        default:
            return 0
        }
        }
        else if pickerView == pickerLbs {
            switch component {
            case 0:
                return LB_Option.count
            case 1:
                return LB2_Option.count
            default:
                return 0
            }

        }
        
        
    return 0
        
    }

func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
     if pickerView == pickerKg {

        switch component {
        case 0:
            
             return Kg_Option[row]
        case 1:

            return "\(Kg2_Option[row]) kg"
        default:
            return ""
        }

    }
     else if pickerView == pickerLbs {
        switch component {
        

        case 0:

            return LB_Option[row]
        case 1:

            return "\(LB2_Option[row]) oz"
            
        default:
            return ""
        }

    }
    
    return String()
    }


    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        
         if pickerView == pickerKg {

        switch component {
        case 0:
            KG = String(Kg_Option[row])
            

        case 1:
            KG1  = String(Kg2_Option[row])


        default:

            break;
        }

        }
        
    
         else if pickerView == pickerLbs {
            switch component {
            case 0:
//                Lb = Float(Lbs_Option[row]) ?? 0
                Lb = String(LB_Option[row])

            case 1:
//                Lb1  = Float(Lbs1_Option[row]) ?? 0
                Lb1 = String(LB2_Option[row])

            default:

                break;
            }

        }
    }

    @IBAction func segmentAction(_ sender: Any) {
        if weightSegment.selectedSegmentIndex == 0 {
            pickerKg.isHidden = false
            pickerLbs.isHidden = true
        }
        else if weightSegment.selectedSegmentIndex == 1 {
            pickerLbs.isHidden = false
            pickerKg.isHidden = true

        }
        else {
            print("error")
        }

    }
    @IBAction func cancel(_ sender: Any) {
        self.delegate.growthWeightData(growth_weight: "", isWeight_kg: true)

    }
    @IBAction func doneAction(_ sender: Any) {
        if weightSegment.selectedSegmentIndex == 0 {
    // let row = self.pickerView.selectedRow(inComponent: 0)

        //self.delegate.passdata1(weight: "\(KG) \(KG1)")
            //self.delegate.growthWeightData(growth_weight: "\(KG)k\(KG1)gm", isWeight_kg: true)
            self.delegate.growthWeightData(growth_weight: "\(KG)\(KG1)", isWeight_kg: true)
            
        }
        else if weightSegment.selectedSegmentIndex == 1 {
            
            //let row = self.pickerView.selectedRow(inComponent: 1)

            //self.delegate.passdata1(weight: "\(Lb) \(Lb1)")
            self.delegate.growthWeightData(growth_weight: "\(Lb)\(Lb1)", isWeight_kg: false)

        }

    }
    
}
