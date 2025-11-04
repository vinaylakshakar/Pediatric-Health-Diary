//
//  historyVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 01/03/21.
//

import UIKit

class historyVC: UIViewController,UITableViewDelegate, UITableViewDataSource, GrowthLengthDelegate{
    
    @IBOutlet weak var current_dateLable: UILabel!
    @IBOutlet weak var current_heightLabel: UILabel!
    @IBOutlet weak var birth_heightLable: UILabel!
    @IBOutlet weak var birth_dateLable: UILabel!
    var isLength_cm = false

    @IBOutlet weak var segmentView: UISegmentedControl!
    @IBOutlet weak var popupView: UIView!
    var arrHeight = [Growth_height]()
    @IBOutlet weak var backSheet: UIButton!
    @IBOutlet weak var addHeightView: UIView!
    @IBOutlet weak var AddHeightTable: UITableView!
    @IBOutlet weak var addHeight: UIButton!
    @IBOutlet weak var HistoryChart: HistoryView!
    @IBOutlet weak var table: UITableView!
    var isEditHeight = false
    var EditIndexValue = 0
    @IBOutlet weak var editHeightLable: UILabel!
    @IBOutlet weak var empty_View: UIView!
    
    var isFromTimeLine = false
    var isEditFromTimeLine = false
    var EditTimeLineDict = [String:Any]()
    @IBOutlet weak var viewWithTable: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        table.tableFooterView = UIView(frame: .zero)

        addHeightView.isHidden = true
        backSheet.isHidden = true
        popupView.isHidden = true
        
        // Do any additional setup after loading the view.
        //HistoryChart.data.removeAll()
        // Register to receive notification in your class
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(self.updateHeightLayout),
            name: NSNotification.Name(rawValue: "updateHeightLayout"),
            object: nil)


        setBabyBirthInfo()
    }
    
    // handle notification
    @objc func updateHeightLayout(notification: NSNotification) {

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
        birth_heightLable.text = "\(_APP_MANAGER.savedBabyHeightcm)" + " cms"
        print("savedBabyHeightcm - \(_APP_MANAGER.savedBabyHeightcm)")
        
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        AddHeightTable.reloadData()
        
        if isFromTimeLine {
            self.showTimeLinePopup()
        }else{
            getHeightData()
        }
    }
    
    func showTimeLinePopup()  {
        if isEditFromTimeLine {
            setEditLayoutForTimeLine(editDictionary: EditTimeLineDict as NSDictionary)
        }else{
            self.CreateHeight(self)
        }
    }
    
    func setEditLayoutForTimeLine(editDictionary:NSDictionary) {
        
        AddHeightTable.reloadData()
        self.isEditHeight = true
        self.CreateHeight(self)
        
        let indexpathForPass = NSIndexPath(row: 0, section: 0)
        let passCell =  AddHeightTable.cellForRow(at: indexpathForPass as IndexPath)! as! feedChartCell3
    
        passCell.timefld.text = editDictionary["growth_date_height"] as? String
        
        
        
        let indexpathForTimeCell = NSIndexPath(row: 1, section: 0)
        let HeightCell =  AddHeightTable.cellForRow(at: indexpathForTimeCell as IndexPath)! as! heightCell2
        
        if segmentView.selectedSegmentIndex == 0{
            HeightCell.height.text =  "\(String(describing: editDictionary["growth_length_cm"]!))"
            HeightCell.lengthUnit.text = "cms"
        }else{
            HeightCell.height.text =  "\(String(describing: editDictionary["growth_length_inc"]!))"
            HeightCell.lengthUnit.text = "inchs"
        }
        
    }
    
    @IBAction func segmentValueChanged(_ sender: UISegmentedControl) {
        
        if arrHeight.count > 0{
            table.reloadData()
            setChartLayout()
        }else{
            current_heightLabel.text =  "XX cms"
            if segmentView.selectedSegmentIndex == 0  {
                birth_heightLable.text = "\(_APP_MANAGER.savedBabyHeightcm)" + " cms"
            }else{
                birth_heightLable.text = "\(_APP_MANAGER.savedBabyHeightInc)" + " inc"
            }
        }
        
    }
    
    func setChartLayout() {
    
        HistoryChart.data.removeAll()
        if segmentView.selectedSegmentIndex == 0  {
            for Dict in arrHeight {
                HistoryChart.data.append(CGFloat(Dict.growth_length_cm))
            }
            
            let LastIndexDict = self.arrHeight[self.arrHeight.count-1]
            let height = "\(LastIndexDict.growth_length_cm)"
            current_heightLabel.text = height + " cms"
            birth_heightLable.text = "\(_APP_MANAGER.savedBabyHeightcm)" + " cms"
            
        }else{
            for Dict in arrHeight {
                HistoryChart.data.append(CGFloat(Dict.growth_length_inc))
            }
            
            let LastIndexDict = self.arrHeight[self.arrHeight.count-1]
            let height = "\(LastIndexDict.growth_length_inc)"
            current_heightLabel.text = height + " inc"
            birth_heightLable.text = "\(_APP_MANAGER.savedBabyHeightInc)" + " inc"
            
        }
    }
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        if tableView == table {
            
            //buttonAction(heightid: array![indexPath.row].height_id, indexPath: indexPath)
            buttonAction(heightid: arrHeight[indexPath.row].height_id, index: indexPath.row)

        }

    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        if tableView == table {
            
            return self.arrHeight.count
            
        }
        else if tableView == AddHeightTable {
            return 2
            
        }
        return 2
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        return 50
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if tableView == table {
                let cell = tableView.dequeueReusableCell(withIdentifier: "heightCell", for: indexPath) as! heightCell
            print("growth_date_height-",self.arrHeight[indexPath.row].growth_date_height!)
            cell.time_lbl.text = _APP_MANAGER.convertDateTimeFormater(self.arrHeight[indexPath.row].growth_date_height!)
            if segmentView.selectedSegmentIndex == 0 {
                let height = "\(self.arrHeight[indexPath.row].growth_length_cm)"
                cell.height_lbl.text = height + " cms"
                //let FirstIndexDict = self.arrHeight[0]
                let difference = self.arrHeight[indexPath.row].growth_length_cm - _APP_MANAGER.savedBabyHeightcm
                cell.changeLabel.text = String(format: "%.2f", difference) + " cms"
                print("Data", height)


            }
            else if segmentView.selectedSegmentIndex == 1 {
                
                let height = "\(self.arrHeight[indexPath.row].growth_length_inc)"
                cell.height_lbl.text = height + " inc"
                //let FirstIndexDict = self.arrHeight[0]
                let difference = self.arrHeight[indexPath.row].growth_length_inc - _APP_MANAGER.savedBabyHeightInc
                cell.changeLabel.text = String(format: "%.2f", difference) + " inc"

            }
            return cell

      }
        
        else if tableView == AddHeightTable {
            
            if indexPath.row == 0 {
                
//                let cell = tableView.dequeueReusableCell(withIdentifier: "DateCell", for: indexPath) as! DateCell
//                cell.datefld.text = ""
                let cell = tableView.dequeueReusableCell(withIdentifier: "feedChartCell3", for: indexPath) as! feedChartCell3
                let formatter1 = DateFormatter()
                formatter1.timeStyle = .short
//                sender.datePickerMode = .dateAndTime
                formatter1.dateFormat = "MMMM dd, yyyy hh:mm a"
                cell.timefld.text = formatter1.string(from: NSDate() as Date)
                //cell.timefld.text = ""
                return cell

            }
            else if indexPath.row == 1
            
            {
                let cell = tableView.dequeueReusableCell(withIdentifier: "heightCell2", for: indexPath) as! heightCell2
                cell.height.text = ""
                cell.lengthUnit.text = ""
                cell.heightBtn.addTarget(self, action: #selector(OpenpopupView), for: .touchUpInside)
                return cell

            }

        }
          return UITableViewCell()
    }

       @objc func OpenpopupView() {
        
        self.view.endEditing(true)
        popupView.isHidden = false
        backSheet.isHidden = false
        addHeightView.isHidden = true
        
                    let popOverVC = UIStoryboard(name: "Insights", bundle: nil).instantiateViewController(withIdentifier: "heightPickerVC") as! heightPickerVC
                    self.addChild(popOverVC)
                    popOverVC.view.frame = self.view.frame
                    self.popupView.addSubview(popOverVC.view)
                    popOverVC.didMove(toParent: self)
            popOverVC.delegate = self

    }
    
    


    
    @IBAction func CrossView(_ sender: Any) {
        if arrHeight.count == 0 {

        isEditHeight = false
        backSheet.isHidden = true
        addHeightView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
            self.empty_View.isHidden = false
        }
        else {
            isEditHeight = false
            backSheet.isHidden = true
            addHeightView.isHidden = true
            self.tabBarController?.tabBar.isHidden = false
                self.empty_View.isHidden = true

        }

        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
        self.view.endEditing(true)
    }
    
    
    @IBAction func CreateHeight(_ sender: Any) {
        
        if isEditHeight {
            editHeightLable.text  = "Edit Height"
        }else{
            editHeightLable.text  = "Add Height"
            AddHeightTable.reloadData()
        }
        self.empty_View.isHidden = true
        backSheet.isHidden = false
        addHeightView.isHidden = false
        self.tabBarController?.tabBar.isHidden = true

    }
    
    
    @objc func buttonAction (heightid: Int64, index:Int) {
        let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

        let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                        
        {
            (alert: UIAlertAction!) -> Void in
            let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this event?", preferredStyle: .alert)
            alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
            alertmessage.addAction(UIAlertAction(title: "Delete", style: .default, handler: { (alert: UIAlertAction!) -> Void in
                
                print("Delete data")

            let HeightModel = GrowthHeigthModel()
            HeightModel.height_id = heightid
            HeightModel.deleteHeightInfo()
            self.showSnackBarAlert(messageStr: "DATA DELETED SUCCESSFULLY")
            self.getHeightData()
        }))

            self.present(alertmessage, animated: true, completion: nil)
            print("Delete")
            

        })
        saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")

        let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
        {
            (alert: UIAlertAction!) -> Void in
            print("Edit")
            
            self.isEditHeight = true
            self.CreateHeight(self)
            self.setEditHeightLayout(index: index)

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
    
    
    func setEditHeightLayout(index: Int)  {
        
        EditIndexValue = index
        let HeightData = arrHeight[index]
        
        let indexpathForPass = NSIndexPath(row: 0, section: 0)
        let passCell =  AddHeightTable.cellForRow(at: indexpathForPass as IndexPath)! as! feedChartCell3
    
        passCell.timefld.text = HeightData.growth_date_height
        
        
        
        let indexpathForTimeCell = NSIndexPath(row: 1, section: 0)
        let HeightCell =  AddHeightTable.cellForRow(at: indexpathForTimeCell as IndexPath)! as! heightCell2
        
        if segmentView.selectedSegmentIndex == 0{
            HeightCell.height.text =  "\(HeightData.growth_length_cm)"
            HeightCell.lengthUnit.text = "cms"
        }else{
            HeightCell.height.text =  "\(HeightData.growth_length_inc)"
            HeightCell.lengthUnit.text = "inchs"
        }
                

        
    }
    
    @IBAction func saveData(_ sender: Any) {
        
        if isEditHeight {
            EditHeightTable()
            
        }
        
        else {
            SaveHeightTable()
        }
        
        self.tabBarController?.tabBar.isHidden = false

    }
    func getHeightData() {
        
        let array = DatabaseHelper.shareInstance.getHeightData()
        
        self.arrHeight = array.sorted(by:{ (firstItem, secondItem) -> Bool in
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "MMMM dd, yyyy"

            if let dateAString = firstItem.growth_date_height,
               let dateBString = secondItem.growth_date_height,
                let dateA = dateFormatter.date(from: dateAString),
                let dateB = dateFormatter.date(from: dateBString){
                return dateA.compare(dateB) == .orderedAscending
            }
            return false
        } )
        
        
        if arrHeight.count == 0 {
            self.empty_View.isHidden = false
            table.reloadData()
            HistoryChart.isHidden = true
        }
        else{
            self.empty_View.isHidden = true
            table.reloadData()
            HistoryChart.isHidden = false
            setChartLayout()
        }
        
        
        
        print("arrayHeight-",self.arrHeight)

    }

    func SaveHeightTable() {
        let indexPath = NSIndexPath(row: 0, section: 0)
        let WeightCell1 = AddHeightTable.cellForRow(at: indexPath as IndexPath) as? feedChartCell3
        
        guard let Heightdate = WeightCell1?.timefld.text, Heightdate.trimmingCharacters(in: .whitespaces).count > 0  else {
            
            self.showSnackBarAlert(messageStr: "Please enter date ")
            return
        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let WeightCell2 = AddHeightTable.cellForRow(at: indexPath1 as IndexPath)! as? heightCell2
        
        guard let growth_height = WeightCell2?.height.text, growth_height.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter  Height ")
            return
        }
        
        backSheet.isHidden = true
        addHeightView.isHidden = true
                        self.tabBarController?.tabBar.isHidden = false

        
        let HeightModel = GrowthHeigthModel()
        HeightModel.growth_date_height = Heightdate
       // For Length
        HeightModel.isLength_cm = isLength_cm
        if isLength_cm {
            HeightModel.growth_length_cm =  Float(growth_height)
            //need to convert cm to inch
            HeightModel.growth_length_inc = _APP_MANAGER.convertCmToInch(cmValue: Float(growth_height) ?? 0)
        }else{
            HeightModel.growth_length_inc = Float(growth_height)
            //need to convert inch to cm
            HeightModel.growth_length_cm = _APP_MANAGER.convertInchToCm(inchValue: Float(growth_height) ?? 0)
        }

        HeightModel.baby_id = _APP_MANAGER.selectedBabyid
        HeightModel.height_id = Int64(Date().timeIntervalSince1970)
        
        HeightModel.SaveHeightTable()
        getHeightData()
        self.showSnackBarAlert(messageStr: "HEIGHT LOGGED SUCCESSFULLY")
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
    }

    func EditHeightTable() {
        
        let indexPath = NSIndexPath(row: 0, section: 0)
        let WeightCell1 = AddHeightTable.cellForRow(at: indexPath as IndexPath) as? feedChartCell3
        
        guard let Heightdate = WeightCell1?.timefld.text, Heightdate.trimmingCharacters(in: .whitespaces).count > 0  else {
            
            self.showSnackBarAlert(messageStr: "Please enter date ")
            return
        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let WeightCell2 = AddHeightTable.cellForRow(at: indexPath1 as IndexPath)! as? heightCell2
        
        guard let growth_height = WeightCell2?.height.text, growth_height.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter  Height ")
            return
        }
        
        backSheet.isHidden = true
        addHeightView.isHidden = true
                        self.tabBarController?.tabBar.isHidden = false

        
        let HeightModel = GrowthHeigthModel()
        HeightModel.growth_date_height = Heightdate
//        HeightModel.growth_length_cm = Float(growth_height)
        HeightModel.isLength_cm = isLength_cm
        if isLength_cm {
            HeightModel.growth_length_cm =  Float(growth_height)
            //need to convert cm to inch
            HeightModel.growth_length_inc = _APP_MANAGER.convertCmToInch(cmValue: Float(growth_height) ?? 0)
        }else{
            HeightModel.growth_length_inc = Float(growth_height)
            //need to convert inch to cm
            HeightModel.growth_length_cm = _APP_MANAGER.convertInchToCm(inchValue: Float(growth_height) ?? 0)
        }

        if isEditFromTimeLine {
            let babyid = EditTimeLineDict["baby_id"] as? Int64
            let height_id = EditTimeLineDict["height_id"] as? Int64
            print(babyid!,height_id!)
            HeightModel.baby_id = babyid
            HeightModel.height_id = height_id
        }else{
            let HeightData = arrHeight[EditIndexValue]
            HeightModel.baby_id = HeightData.baby_id
            HeightModel.height_id = HeightData.height_id
        }

        
        
        HeightModel.editHeightInfo()
        self.showSnackBarAlert(messageStr: "DATA UPDATED SUCCESSFULLY")
        isEditHeight = false
        getHeightData()
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
    }


    func growthLengthData(growth_length: String, isLength_cm: Bool) {
        
        if growth_length != "" {
            self.isLength_cm = isLength_cm
            let indexpathForInformationCell1 = NSIndexPath(row: 1, section: 0)
            let passInformationCell =  AddHeightTable.cellForRow(at: indexpathForInformationCell1 as IndexPath)! as! heightCell2
            passInformationCell.height.text = growth_length
            
            if self.isLength_cm {
                passInformationCell.lengthUnit.text = "cms"
            }else{
                passInformationCell.lengthUnit.text = "inchs"
            }
            
            print(passInformationCell.height.text ?? "height")
        }
        backSheet.isHidden = false
        popupView.isHidden = true
        addHeightView.isHidden = false

    }


    }


