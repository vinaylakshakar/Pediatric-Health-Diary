//
//  weightVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 01/03/21.
//

import UIKit
import Charts

class weightVC: UIViewController,UITableViewDelegate, UITableViewDataSource,GrowthWeightDelegate {
    
    var isWeight_kg = false

    @IBOutlet weak var current_dateLable: UILabel!
    @IBOutlet weak var current_weightLabel: UILabel!
    @IBOutlet weak var birth_weightLable: UILabel!
    @IBOutlet weak var birth_dateLable: UILabel!
    
    @IBOutlet weak var segmentview: UISegmentedControl!
    
    @IBOutlet weak var popupWeight: UIView!
    var arrWeight = [Growth_weight]()
    
    @IBOutlet weak var weightChart: weightView!
    @IBOutlet weak var backSheet: UIButton!
    @IBOutlet weak var addWeightView: UIView!
    @IBOutlet weak var addWeight: UITableView!
    
    @IBOutlet weak var table: UITableView!
    
    var isEditWeight = false
    var EditIndexValue = 0
    @IBOutlet weak var editWeightLable: UILabel!
    @IBOutlet weak var empty_View: UIView!
    
    var isFromTimeLine = false
    var isEditFromTimeLine = false
    var EditTimeLineDict = [String:Any]()
    @IBOutlet weak var viewWithTable: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        table.tableFooterView = UIView(frame: .zero)

        popupWeight.isHidden = true
        addWeightView.isHidden = true
        backSheet.isHidden = true
        addWeight.isHidden = true
        // Do any additional setup after loading the view.
       // weightChart.data.removeAll()
        setBabyBirthInfo()
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(self.updateWeightLayout),
            name: NSNotification.Name(rawValue: "updateWeightLayout"),object: nil)
    }
    
    // handle notification
    @objc func updateWeightLayout(notification: NSNotification) {

        if let Dict = notification.object as? NSDictionary {
      // do something with your image
        let type  = Dict["type"] as! String
        if type == "List" {
            print(type)
            self.viewWithTable.isHidden = false
        }else{
            print(type)
            self.viewWithTable.isHidden = true
        }
      }
     }
    
    func setBabyBirthInfo()  {
        let formatter = DateFormatter()
        // initially set the format based on your datepicker date / server String
        formatter.dateFormat = "MMMM dd, yyyy"

        let DateStr = formatter.string(from: Date())
        current_dateLable.text = _APP_MANAGER.convertDateFormater(DateStr)
        birth_dateLable.text = _APP_MANAGER.convertDateFormater(_APP_MANAGER.savedbayBirthdate)
        birth_weightLable.text = "\(_APP_MANAGER.savedBabyWeightKg)" + " kg"
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        addWeight.reloadData()
        
        if isFromTimeLine {
            self.showTimeLinePopup()
        }else{
            getWeightData()
        }
    }
    
    func showTimeLinePopup()  {
        if isEditFromTimeLine {
            setEditLayoutForTimeLine(editDictionary: EditTimeLineDict as NSDictionary)
        }else{
            self.createWeight(self)
        }
    }
    
    func setEditLayoutForTimeLine(editDictionary:NSDictionary) {
        addWeight.reloadData()
        self.isEditWeight = true
        self.createWeight(self)
        
        let indexpathForPass = NSIndexPath(row: 0, section: 0)
        let passCell =  addWeight.cellForRow(at: indexpathForPass as IndexPath)! as! feedChartCell3
    
        passCell.timefld.text = editDictionary["growth_date_weight"] as? String
        
        
        let indexpathForTimeCell = NSIndexPath(row: 1, section: 0)
        let HeightCell =  addWeight.cellForRow(at: indexpathForTimeCell as IndexPath)! as! weightCell2
        
        if segmentview.selectedSegmentIndex == 0{
            HeightCell.weight.text =  "\(String(describing: editDictionary["growth_weight_kg"]!))"
            HeightCell.weightUnit.text = "kgs"
        }else{
            HeightCell.weight.text =  "\(String(describing: editDictionary["growth_weight_lbs"]!))"
            HeightCell.weightUnit.text = "lbs"
        }
        
    }

    @IBAction func crossView(_ sender: Any) {
        if arrWeight.count == 0 {

        isEditWeight = false
        addWeightView.isHidden = true
        backSheet.isHidden = true
        addWeight.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
            self.empty_View.isHidden = false
        }
        else {
            isEditWeight = false
            addWeightView.isHidden = true
            backSheet.isHidden = true
            addWeight.isHidden = true
            self.tabBarController?.tabBar.isHidden = false
            self.empty_View.isHidden = true

        }
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
        
        self.view.endEditing(true)

    }
    @IBAction func createWeight(_ sender: Any) {
        
        if isEditWeight {
            editWeightLable.text  = "Edit Weight"
        }else{
            editWeightLable.text  = "Add Weight"
            addWeight.reloadData()
        }
        self.empty_View.isHidden = true
        addWeightView.isHidden = false
        addWeight.isHidden = false
        backSheet.isHidden = false
        self.tabBarController?.tabBar.isHidden = true

    }
    @IBAction func segmentValueChanged(_ sender: Any) {
        
        if arrWeight.count>0{
            table.reloadData()
            setChartLayout()
        }else{
            current_weightLabel.text =  "XX kg"
            if segmentview.selectedSegmentIndex == 0  {
                birth_weightLable.text = "\(_APP_MANAGER.savedBabyWeightKg)" + " kg"
            }else{
                birth_weightLable.text = "\(_APP_MANAGER.savedBabyWeightLbs)" + " lbs"
            }
        }
        
    }
    
    func setChartLayout() {
    
        weightChart.data.removeAll()
        if segmentview.selectedSegmentIndex == 0  {
            for Dict in arrWeight {
                weightChart.data.append(CGFloat(Dict.growth_weight_kg))
            }
            
            let LastIndexDict = self.arrWeight[self.arrWeight.count-1]
            let height = "\(LastIndexDict.growth_weight_kg)"
            current_weightLabel.text = height + " kg"
            birth_weightLable.text = "\(_APP_MANAGER.savedBabyWeightKg)" + " kg"
        }else{
            for Dict in arrWeight {
                weightChart.data.append(CGFloat(Dict.growth_weight_lbs))
            }
            
            let LastIndexDict = self.arrWeight[self.arrWeight.count-1]
            let height = "\(LastIndexDict.growth_weight_lbs)"
            current_weightLabel.text = height + " lbs"
            birth_weightLable.text = "\(_APP_MANAGER.savedBabyWeightLbs)" + " lbs"
        }
    }
    

    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        if tableView == table {
           
            buttonAction(weightid: arrWeight[indexPath.row].weight_id, index: indexPath.row)
            //buttonAction(heightid: arrHeight[indexPath.row].height_id, index: indexPath.row)


        }

    }

    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == table {
            return arrWeight.count
//         return 4
        }
        else if tableView == addWeight {
            return 2
        }
        return 2
 }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView == table {
            
        let cell = tableView.dequeueReusableCell(withIdentifier: "weightCell", for: indexPath) as! weightCell
            cell.timeLabel.text = _APP_MANAGER.convertDateTimeFormater(self.arrWeight[indexPath.row].growth_date_weight!)
            
            if segmentview.selectedSegmentIndex == 0 {
            let weight = "\(self.arrWeight[indexPath.row].growth_weight_kg)"
            cell.heightLabel.text = weight + " kg"
           // let FirstIndexDict = self.arrWeight[0]
            let difference = self.arrWeight[indexPath.row].growth_weight_kg - _APP_MANAGER.savedBabyWeightKg
            cell.changeLabel.text = String(format: "%.2f", difference) + " kg"
                

            }
            else if segmentview.selectedSegmentIndex == 1 {
              let weight = "\(self.arrWeight[indexPath.row].growth_weight_lbs)"
               cell.heightLabel.text = weight + " lbs"
              //let FirstIndexDict = self.arrWeight[0]
              let difference = self.arrWeight[indexPath.row].growth_weight_lbs - _APP_MANAGER.savedBabyWeightLbs
              cell.changeLabel.text = String(format: "%.2f", difference) + " lbs"

             }
            
        return cell
    }
        else if tableView == addWeight {
            if indexPath.row == 0 {
                
//                let cell = tableView.dequeueReusableCell(withIdentifier: "weightCell1", for: indexPath) as! weightCell1
//                cell.date_fld.text = ""
                let cell = tableView.dequeueReusableCell(withIdentifier: "feedChartCell3", for: indexPath) as! feedChartCell3
                let formatter1 = DateFormatter()
                formatter1.timeStyle = .short
//                sender.datePickerMode = .dateAndTime
                formatter1.dateFormat = "MMMM dd, yyyy hh:mm a"
                cell.timefld.text = formatter1.string(from: NSDate() as Date)
                //cell.timefld.text = ""
                return cell

            }
            else if indexPath.row == 1{
                let cell = tableView.dequeueReusableCell(withIdentifier: "weightCell2", for: indexPath) as! weightCell2
                cell.weight.text = ""
                cell.weightUnit.text = ""
                cell.addWeightBtn.addTarget(self, action: #selector(openWeightSheet), for: .touchUpInside)
                return cell

            }

        }
        return UITableViewCell()
        
    }
    @objc func openWeightSheet() {
        
        self.view.endEditing(true)
        backSheet.isHidden = false
        popupWeight.isHidden = false
        addWeightView.isHidden = true

                    let popOverVC = UIStoryboard(name: "Insights", bundle: nil).instantiateViewController(withIdentifier: "weightPickerVC") as! weightPickerVC
                    self.addChild(popOverVC)
                    popOverVC.view.frame = self.view.frame
                    self.popupWeight.addSubview(popOverVC.view)
                    popOverVC.didMove(toParent: self)
            popOverVC.delegate = self

            
    }

    @objc func buttonAction (weightid:Int64, index:Int) {
        let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

        let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                        
        {
            (alert: UIAlertAction!) -> Void in
            let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this event?", preferredStyle: .alert)
            alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
            alertmessage.addAction(UIAlertAction(title: "Delete", style: .default, handler: { (alert: UIAlertAction!) -> Void in
                
                print("Delete data")

            let WeightModel = GrowthWeightModel()
            WeightModel.weight_id = weightid
            
            WeightModel.deleteWeightInfo()
            self.showSnackBarAlert(messageStr: "DATA DELETED SUCCESSFULLY")
            self.getWeightData()
        }))

            self.present(alertmessage, animated: true, completion: nil)
            print("Delete")
            

        })
        saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")

        let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
        {
            (alert: UIAlertAction!) -> Void in
            print("Edit")
            
            self.isEditWeight = true
            self.createWeight(self)
            self.setEditWeightLayout(index: index)

        })
        deleteAction.setValue(UIColor.black, forKey: "titleTextColor")


        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler:
        {
            (alert: UIAlertAction!) -> Void in
            print("Cancelled")
        })
        cancelAction.setValue(UIColor.black, forKey: "titleTextColor")

        optionMenu.addAction(deleteAction)
        optionMenu.addAction(saveAction)
        optionMenu.addAction(cancelAction)
        
        self.present(optionMenu, animated: true, completion: nil)



    }
    
    func setEditWeightLayout(index: Int)  {
        
        EditIndexValue = index
        let WeightData = arrWeight[index]
        
        let indexpathForPass = NSIndexPath(row: 0, section: 0)
        let passCell =  addWeight.cellForRow(at: indexpathForPass as IndexPath)! as! feedChartCell3
    
        passCell.timefld.text = WeightData.growth_date_weight
        
        
        
        let indexpathForTimeCell = NSIndexPath(row: 1, section: 0)
        let HeightCell =  addWeight.cellForRow(at: indexpathForTimeCell as IndexPath)! as! weightCell2
        
        if segmentview.selectedSegmentIndex == 0{
            HeightCell.weight.text =  "\(WeightData.growth_weight_kg)"
            HeightCell.weightUnit.text = "kgs"
        }else{
            HeightCell.weight.text =  "\(WeightData.growth_weight_lbs)"
            HeightCell.weightUnit.text = "lbs"
        }
    }
    
    @IBAction func saveWeight(_ sender: Any) {
        
        if isEditWeight {
            EditWeightTable()
        }else{
            SaveWeightTable()
        }
        
        self.tabBarController?.tabBar.isHidden = false

    }
    
    func getWeightData() {
        
        let array = DatabaseHelper.shareInstance.getWeightData()
        
        self.arrWeight = array.sorted(by:{ (firstItem, secondItem) -> Bool in
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "MMMM dd, yyyy"

            if let dateAString = firstItem.growth_date_weight,
               let dateBString = secondItem.growth_date_weight,
                let dateA = dateFormatter.date(from: dateAString),
                let dateB = dateFormatter.date(from: dateBString){
                return dateA.compare(dateB) == .orderedAscending
            }
            return false
        } )
        
        
        if arrWeight.count == 0 {
            table.reloadData()
            self.empty_View.isHidden = false
            weightChart.isHidden = true
        }
        else{
            self.empty_View.isHidden = true
            table.reloadData()
            weightChart.isHidden = false
            setChartLayout()
           
        }
        
       
        
        print("arrayWeight-",self.arrWeight)

    }

    
    func SaveWeightTable() {
        let indexPath = NSIndexPath(row: 0, section: 0)
        let WeightCell1 = addWeight.cellForRow(at: indexPath as IndexPath) as? feedChartCell3
        
        guard let growth_date_weight = WeightCell1?.timefld.text, growth_date_weight.trimmingCharacters(in: .whitespaces).count > 0  else {
            
            self.showSnackBarAlert(messageStr: "Please enter date ")
            return
        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let WeightCell2 = addWeight.cellForRow(at: indexPath1 as IndexPath)! as? weightCell2
        
        guard let growth_weight = WeightCell2?.weight.text, growth_weight.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter  Weight ")
            return
        }
        addWeightView.isHidden = true
                        backSheet.isHidden = true
                        addWeight.isHidden = true
                        self.tabBarController?.tabBar.isHidden = false

        
        let HeadModel = GrowthWeightModel()
        HeadModel.growth_date_weight = growth_date_weight
        //For Weight
        HeadModel.isWeight_kg = isWeight_kg
        if isWeight_kg {
            HeadModel.growth_weight_kg = Float(growth_weight)
            //need to convert kg to lbs
            HeadModel.growth_weight_lbs = _APP_MANAGER.convertKgToLbs(kgValue: Float(growth_weight) ?? 0.0)
        }else{
            HeadModel.growth_weight_lbs = Float(growth_weight)
            //need to convert lbs to kg
            HeadModel.growth_weight_kg = _APP_MANAGER.convertLbsToKg(lbsValue: Float(growth_weight) ?? 0.0)
        }
        

        HeadModel.baby_id = _APP_MANAGER.selectedBabyid
        HeadModel.weight_id = Int64(Date().timeIntervalSince1970)
        HeadModel.SaveWeightTable()
        self.showSnackBarAlert(messageStr: "WEIGHT LOGGED SUCCESSFULLY")
        self.getWeightData()
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
    }

    
    func EditWeightTable() {
        
        let indexPath = NSIndexPath(row: 0, section: 0)
        let WeightCell1 = addWeight.cellForRow(at: indexPath as IndexPath) as? feedChartCell3
        
        guard let growth_date_weight = WeightCell1?.timefld.text, growth_date_weight.trimmingCharacters(in: .whitespaces).count > 0  else {
            
            self.showSnackBarAlert(messageStr: "Please enter date ")
            return
        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let WeightCell2 = addWeight.cellForRow(at: indexPath1 as IndexPath)! as? weightCell2
        
        guard let growth_weight = WeightCell2?.weight.text, growth_weight.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter  Weight ")
            return
        }
        addWeightView.isHidden = true
                        backSheet.isHidden = true
                        addWeight.isHidden = true
                        self.tabBarController?.tabBar.isHidden = false

        
        let HeadModel = GrowthWeightModel()
        HeadModel.growth_date_weight = growth_date_weight
//        HeadModel.growth_weight = Float(growth_weight_kg)
        HeadModel.isWeight_kg = isWeight_kg
        if isWeight_kg {
            HeadModel.growth_weight_kg = Float(growth_weight)
            //need to convert kg to lbs
            HeadModel.growth_weight_lbs = _APP_MANAGER.convertKgToLbs(kgValue: Float(growth_weight) ?? 0)
        }else{
            //need to convert lbs to kg
            HeadModel.growth_weight_kg = _APP_MANAGER.convertLbsToKg(lbsValue: Float(growth_weight) ?? 0)
        }

        if isEditFromTimeLine {
            let babyid = EditTimeLineDict["baby_id"] as? Int64
            let weight_id = EditTimeLineDict["weight_id"] as? Int64
            print(babyid!,weight_id!)
            HeadModel.baby_id = babyid
            HeadModel.weight_id = weight_id
        }else{
            
            let WeightData = arrWeight[EditIndexValue]
            HeadModel.baby_id = WeightData.baby_id
            HeadModel.weight_id = WeightData.weight_id
        }
        
    
        HeadModel.editWeightInfo()
        self.showSnackBarAlert(messageStr: "Data updated successfully")
        isEditWeight = false
        self.getWeightData()
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
    }

    func growthWeightData(growth_weight: String, isWeight_kg: Bool) {
        
        if growth_weight != "" {
            
            self.isWeight_kg = isWeight_kg
            let indexpathForInformationCell1 = NSIndexPath(row: 1, section: 0)
            let passInformationCell =  addWeight.cellForRow(at: indexpathForInformationCell1 as IndexPath)! as! weightCell2
            passInformationCell.weight.text = growth_weight
            
            if self.isWeight_kg {
                passInformationCell.weightUnit.text = "kgs"
            }else{
                passInformationCell.weightUnit.text = "lbs"
            }

            print(passInformationCell.weight.text ?? "growth_weight")
        }
        
        backSheet.isHidden = false
        popupWeight.isHidden = true
        addWeightView.isHidden = false
    }

}
