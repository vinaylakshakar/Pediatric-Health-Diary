//
//  BabyWeightVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 31/05/21.
//

import UIKit

protocol PassDelegate {
    func passdata1(weight: String, isWeight_kg: Bool)
}

class BabyWeightVC: UIViewController,UIPickerViewDelegate, UIPickerViewDataSource {
//    let pickOption = ["kg","lb"] //first array for first textfield
    @IBOutlet weak var pickerView1: UIPickerView!
    var Lb_Option = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10","11", "12", "13", "14", "15", "16", "17", "18", "19", "20","21", "22", "23", "24", "25", "26", "27", "28", "29", "30","31", "32", "33", "34", "35", "36", "37", "38", "39", "40","41", "42", "43", "44", "45", "46", "47", "48", "49", "50"] //array for 2nd textfield
    var Lbs1_Option = [".00",".01", ".02", ".03", ".04", ".05", ".06", ".07", ".08", ".09", ".10",".11",".12",".13",".14",".15",".16"] //array for 2nd
    var Kg_Option = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10","11", "12", "13", "14", "15", "16", "17", "18", "19", "20","21", "22", "23"] //array for 2nd textfield
    var Kg2_Option = [ ".00",".01", ".02", ".03", ".04", ".05", ".06", ".07", ".08", ".09"] //array for 2nd textfield
    var KG  = "1"
    var KG1 =  ".00"
//    var Lb = Float()
//    var Lb1 = Float()
        var Lb = "1"
        var Lb1 = ".00"

    var delegate: PassDelegate!
    var mainViewController:  WeightCell1?

//    var Kg:Int = 0
//    var Lbs: Int = 0
    
    
    @IBOutlet weak var pickerView2: UIPickerView!
    @IBOutlet weak var segment: UISegmentedControl!
    override func viewDidLoad() {
        super.viewDidLoad()
        pickerView1.delegate = self
        pickerView1.dataSource = self
        pickerView2.delegate = self
        pickerView2.dataSource = self
        pickerView1.isHidden = true
//        pickerView.tag = 1
//        pickerView1.tag = 2

//        weightTextField.inputView = pickerView
//        weightTextField.text = pickOption[0]

        // Do any additional setup after loading the view.
    }
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        if pickerView == pickerView2 {
        return 2
        }
        else if pickerView == pickerView1 {
            return 2
        }
        
        return 2
    }

    func pickerView(_ pickerView: UIPickerView, widthForComponent component: Int) -> CGFloat {
        if pickerView ==  pickerView2 {

        return pickerView.frame.size.width/2
        }
        else if pickerView == pickerView1 {
            return pickerView1.frame.size.width/2

        }
        else {
            return pickerView1.frame.size.width/2

        }
    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if pickerView ==  pickerView2 {

        switch component {
        case 0:
            return Kg_Option.count
        case 1:
            return Kg2_Option.count
        default:
            return 0
        }
        }
        else if pickerView == pickerView1 {
            switch component {
            case 0:
                return Lb_Option.count
            case 1:
                return Lbs1_Option.count
            default:
                return 0
            }

        }
        
        
    return 0
        
    }

func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
     if pickerView == pickerView2 {

        switch component {
        case 0:
            
             return Kg_Option[row]
        case 1:

            return "\(Kg2_Option[row]) kg"
        default:
            return ""
        }

    }
     else if pickerView == pickerView1 {
        switch component {
        

        case 0:

            return Lb_Option[row]
        case 1:

            return "\(Lbs1_Option[row]) oz"
            
        default:
            return ""
        }

    }
    
    return String()
    }


    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        
         if pickerView == pickerView2 {

        switch component {
        case 0:
            KG = String(Kg_Option[row])
            

        case 1:
            KG1  = String(Kg2_Option[row])


        default:

            break;
        }

        }
        
    
         else if pickerView == pickerView1 {
            switch component {
            case 0:
//                Lb = Float(Lbs_Option[row]) ?? 0
                Lb = String(Lb_Option[row])

            case 1:
//                Lb1  = Float(Lbs1_Option[row]) ?? 0
                Lb1 = String(Lbs1_Option[row])

            default:

                break;
            }

        }
    }


    @IBAction func cancel_action(_ sender: Any) {
        
        self.delegate.passdata1(weight: "", isWeight_kg: true)
    }
    
    @IBAction func done_Action(_ sender: Any) {
        
        if segment.selectedSegmentIndex == 0 {
    // let row = self.pickerView.selectedRow(inComponent: 0)

        self.delegate.passdata1(weight: "\(KG)\(KG1)", isWeight_kg: true)
           // self.delegate.passdata1(weight: "\(KG)  kg \(KG1) gm", isWeight_kg: true)
            
        }
        else if segment.selectedSegmentIndex == 1 {
            
            //let row = self.pickerView.selectedRow(inComponent: 1)

            self.delegate.passdata1(weight: "\(Lb)\(Lb1)", isWeight_kg: false)
            //self.delegate.passdata1(weight: "\(Lb) pound \(Lb1) Ounces", isWeight_kg: false)

        }
    }
    
    @IBAction func segmentAction(_ sender: Any) {
        if segment.selectedSegmentIndex == 0 {
            pickerView2.isHidden = false
            pickerView1.isHidden = true
        }
        else if segment.selectedSegmentIndex == 1 {
            pickerView1.isHidden = false
            pickerView2.isHidden = true

        }
        else {
            print("error")
        }
    }
}
