//
//  headVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 01/03/21.
//

import UIKit

class headVC: UIViewController,UITableViewDelegate,UITableViewDataSource,GrowthHeadDelegate
{
    
    @IBOutlet weak var current_dateLable: UILabel!
    @IBOutlet weak var current_headGrowthLabel: UILabel!
    @IBOutlet weak var birth_headGrowthLable: UILabel!
    @IBOutlet weak var birth_dateLable: UILabel!
    var isLength_cm = false
    @IBOutlet weak var segmentView: UISegmentedControl!
    
    var IN_Option = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10"] //array for 2nd textfield
    var IN1_Option = [".01", ".02", ".03", ".04", ".05", ".06", ".07", ".08", ".09", ".10"] //array for 2nd
    var IN  = "1"
    var IN1 =  ".00"
//    var CM = Float()
//    var CM2 = Float()
    var CM  = "1"
    var CM2 =  ".00"


    @IBOutlet weak var popup_Sheet: UIView!
    var arrHead = [Growth_head]()
    @IBOutlet weak var headChart: headView!
    var isEditHeadData = false
    var EditIndexPathValue = 0

    @IBOutlet weak var editPopupLabel: UILabel!
    @IBOutlet weak var headTable: UITableView!
    @IBOutlet weak var addHeadView: UIView!
    @IBOutlet weak var backSheet: UIButton!
    @IBOutlet weak var addHeadCircumference: UIButton!
    @IBOutlet weak var table: UITableView!
    @IBOutlet weak var empty_View: UIView!
    
    var isFromTimeLine = false
    var isEditFromTimeLine = false
    var EditTimeLineDict = [String:Any]()
    @IBOutlet weak var viewWithTable: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        popup_Sheet.isHidden = true
        addHeadView.isHidden = true
        backSheet.isHidden = true
        table.tableFooterView = UIView(frame: .zero)

        self.tabBarController?.tabBar.isHidden = false
        table.reloadData()
        // Do any additional setup after loading the view.
        //headChart.data.removeAll()
        setBabyBirthInfo()
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(self.updateHeadLayout),
            name: NSNotification.Name(rawValue: "updateHeadLayout"),
            object: nil)
    }
    
    // handle notification
    @objc func updateHeadLayout(notification: NSNotification) {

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
        birth_headGrowthLable.text = "\(_APP_MANAGER.savedBabyHeadGrowthCm)" + " cms"
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        headTable.reloadData()
        table.reloadData()
        
        if isFromTimeLine {
            self.showTimeLinePopup()
        }else{
            getHeadData()
        }
        
    }
    
    func showTimeLinePopup()  {
        if isEditFromTimeLine {
            setEditLayoutForTimeLine(editDictionary: EditTimeLineDict as NSDictionary)
        }else{
            self.createHeadData(self)
        }
    }
    
    func setEditLayoutForTimeLine(editDictionary:NSDictionary) {
        headTable.reloadData()
        self.isEditHeadData = true
        self.createHeadData(self)
        
        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = headTable.cellForRow(at: indexPath as IndexPath)! as! feedChartCell3
        feedCell.timefld.text = editDictionary["growth_head_date"] as? String
        
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let feed_Cell1 = headTable.cellForRow(at: indexPath1 as IndexPath)! as! headCell2
        
        if segmentView.selectedSegmentIndex == 0{
            feed_Cell1.heighttext.text =  "\(String(describing: editDictionary["growth_head_height_cm"]!))"
            feed_Cell1.lengthUnit.text = "cms"
        }else{
            feed_Cell1.heighttext.text =  "\(String(describing: editDictionary["growth_head_height_inc"]!))"
            feed_Cell1.lengthUnit.text = "inchs"
        }
        
    }
    
    
    @IBAction func crossView(_ sender: Any) {
        if arrHead.count == 0 {

        isEditHeadData = false
        addHeadView.isHidden = true
        backSheet.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
            self.empty_View.isHidden = false
            
        }
        else {
            isEditHeadData = false
            addHeadView.isHidden = true
            backSheet.isHidden = true
            self.tabBarController?.tabBar.isHidden = false
                self.empty_View.isHidden = true

        }
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }

        self.view.endEditing(true)
    }

    
    @IBAction func segmentValueChanged(_ sender: UISegmentedControl) {
        
        if arrHead.count > 0{
            table.reloadData()
            setChartLayout()
        }else{
            current_headGrowthLabel.text =  "XX cms"
            if segmentView.selectedSegmentIndex == 0  {
                birth_headGrowthLable.text = "\(_APP_MANAGER.savedBabyHeadGrowthCm)" + " cms"
            }else{
                birth_headGrowthLable.text = "\(_APP_MANAGER.savedBabyHeadGrowthInc)" + " inc"
            }
        }
        
    }
    
    func setChartLayout() {
    
        headChart.data.removeAll()
        if segmentView.selectedSegmentIndex == 0  {
            for Dict in arrHead {
                headChart.data.append(CGFloat(Dict.growth_head_height_cm))
            }
            
            let LastIndexDict = self.arrHead[self.arrHead.count-1]
            let height = "\(LastIndexDict.growth_head_height_cm)"
            current_headGrowthLabel.text = height + " cms"
            birth_headGrowthLable.text = "\(_APP_MANAGER.savedBabyHeadGrowthCm)" + " cms"
            
        }else{
            for Dict in arrHead {
                headChart.data.append(CGFloat(Dict.growth_head_height_inc))
            }
            
            let LastIndexDict = self.arrHead[self.arrHead.count-1]
            let height = "\(LastIndexDict.growth_head_height_inc)"
            current_headGrowthLabel.text = height + " inc"
            birth_headGrowthLable.text = "\(_APP_MANAGER.savedBabyHeadGrowthInc)" + " inc"
        }
    }
    
    @IBAction func saveHeadData(_ sender: Any) {
        if isEditHeadData {
            EditHeadTable()
        }else{
            SaveHeadTable()
        }
        
//        self.tabBarController?.tabBar.isHidden = false


    }


    @IBAction func createHeadData(_ sender: Any) {
        if isEditHeadData{
            editPopupLabel.text = "Edit HeadData"
        }else{
            editPopupLabel.text = "HeadData"
            headTable.reloadData()
        }
        
        self.empty_View.isHidden = true
        backSheet.isHidden = false
        addHeadView.isHidden = false
        self.tabBarController?.tabBar.isHidden = true

    }
    func getHeadData() {
        
        let array = DatabaseHelper.shareInstance.getHeadData()
        
        self.arrHead = array.sorted(by:{ (firstItem, secondItem) -> Bool in
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "MMMM dd, yyyy"

            if let dateAString = firstItem.growth_head_date,
               let dateBString = secondItem.growth_head_date,
                let dateA = dateFormatter.date(from: dateAString),
                let dateB = dateFormatter.date(from: dateBString){
                return dateA.compare(dateB) == .orderedAscending
            }
            return false
        } )
        
       
        
        if arrHead.count == 0 {
            self.empty_View.isHidden = false
            table.reloadData()
            headChart.isHidden = true

        }
        else{
            self.empty_View.isHidden = true
            table.reloadData()
            headChart.isHidden = false
            setChartLayout()
            
        }
        
        
        print("arrayHead-",self.arrHead)

    }
    func setEditHeadLayout(index: Int)  {

        EditIndexPathValue = index
        let EditDataDict = arrHead[index]

        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = headTable.cellForRow(at: indexPath as IndexPath)! as! feedChartCell3
        feedCell.timefld.text = EditDataDict.growth_head_date
        
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let feed_Cell1 = headTable.cellForRow(at: indexPath1 as IndexPath)! as! headCell2
        
        if segmentView.selectedSegmentIndex == 0{
            feed_Cell1.heighttext.text =  "\(EditDataDict.growth_head_height_cm)"
            feed_Cell1.lengthUnit.text = "cms"
        }else{
            feed_Cell1.heighttext.text =  "\(EditDataDict.growth_head_height_inc)"
            feed_Cell1.lengthUnit.text = "inchs"
        }
    }
    

    func SaveHeadTable() {
        let indexPath = NSIndexPath(row: 0, section: 0)
        let headCell1 = headTable.cellForRow(at: indexPath as IndexPath) as? feedChartCell3
        
        guard let sleepdate = headCell1?.timefld.text, sleepdate.trimmingCharacters(in: .whitespaces).count > 0  else {
            
            self.showSnackBarAlert(messageStr: "Please enter date ")
            return
        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let headCell2 = headTable.cellForRow(at: indexPath1 as IndexPath)! as? headCell2
        
        guard let sleepStartTime = headCell2?.heighttext.text, sleepStartTime.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter  head Height ")
            return
        }
                            backSheet.isHidden = true
                        addHeadView.isHidden = true
                        self.tabBarController?.tabBar.isHidden = false

        
        let HeadModel = GrowthHeadModel()
        HeadModel.growth_head_date = sleepdate
//        HeadModel.growth_head_height_cm = Float(sleepStartTime)
        HeadModel.isLength_cm = isLength_cm
        if isLength_cm {
            HeadModel.growth_head_height_cm = Float(sleepStartTime)
            //need to convert kg to lbs
            HeadModel.growth_head_height_inc = _APP_MANAGER.convertCmToInch(cmValue: Float(sleepStartTime) ?? 0)
        }else{
            HeadModel.growth_head_height_inc = Float(sleepStartTime)
            //need to convert lbs to kg
            HeadModel.growth_head_height_cm = _APP_MANAGER.convertInchToCm(inchValue: Float(sleepStartTime) ?? 0)
        }

        HeadModel.baby_id = _APP_MANAGER.selectedBabyid
        HeadModel.head_id = Int64(Date().timeIntervalSince1970)
        
        HeadModel.SaveHeadTable()
        getHeadData()
        self.showSnackBarAlert(messageStr: "HEAD LOGGED SUCCESSFULLY")
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
        
        
    }
    
    func EditHeadTable() {
        
        let indexPath = NSIndexPath(row: 0, section: 0)
        let headCell1 = headTable.cellForRow(at: indexPath as IndexPath) as? feedChartCell3
        
        guard let sleepdate = headCell1?.timefld.text, sleepdate.trimmingCharacters(in: .whitespaces).count > 0  else {
            
            self.showSnackBarAlert(messageStr: "Please enter date ")
            return
        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let headCell2 = headTable.cellForRow(at: indexPath1 as IndexPath)! as? headCell2
        
        guard let sleepStartTime = headCell2?.heighttext.text, sleepStartTime.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter  head Height ")
            return
        }
                            backSheet.isHidden = true
                        addHeadView.isHidden = true
                        self.tabBarController?.tabBar.isHidden = false

        
        let HeadModel = GrowthHeadModel()

        HeadModel.growth_head_date = sleepdate
//        HeadModel.growth_head_height_cm = Float(sleepStartTime)
        //For Length
        HeadModel.isLength_cm = isLength_cm
        if isLength_cm {
            HeadModel.growth_head_height_cm = Float(sleepStartTime)
            //need to convert kg to lbs
            HeadModel.growth_head_height_inc = _APP_MANAGER.convertCmToInch(cmValue: Float(sleepStartTime) ?? 0)
        }else{
            //need to convert lbs to kg
            HeadModel.growth_head_height_cm = _APP_MANAGER.convertInchToCm(inchValue: Float(sleepStartTime) ?? 0)
        }

        if isEditFromTimeLine {
            let babyid = EditTimeLineDict["baby_id"] as? Int64
            let head_id = EditTimeLineDict["head_id"] as? Int64
            print(babyid!,head_id!)
            HeadModel.baby_id = babyid
            HeadModel.head_id = head_id
        }else{
            let EditDataDict = arrHead[EditIndexPathValue]
            HeadModel.baby_id = EditDataDict.baby_id
            HeadModel.head_id = EditDataDict.head_id
        }
        
        
        HeadModel.editHeadInfo()
        getHeadData()
        self.showSnackBarAlert(messageStr: "Data updated successfully")
        isEditHeadData = false
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }

    }



    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        if tableView == table {
            
            buttonAction(head_id: arrHead[indexPath.row].head_id, index: indexPath.row)


        }
        else {
            print("error")
        }

    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == table {
            
            return arrHead.count
        }
        
        else if tableView == headTable{
            return 2
    }
        return 2
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if tableView == table {
            
        let cell = tableView.dequeueReusableCell(withIdentifier: "headCell", for: indexPath) as! headCell
            cell.datelbl.text = _APP_MANAGER.convertDateTimeFormater(arrHead[indexPath.row].growth_head_date!)
            
//            if  isLength_cm != false  {
//
//            let height = "\(self.arrHead[indexPath.row].growth_head_height_cm)"
//            cell.headHeightLabel.text = height + " cms"
//            let FirstIndex = self.arrHead[0]
//            let difference = self.arrHead[indexPath.row].growth_head_height_cm - FirstIndex.growth_head_height_cm
//
//            cell.changeLabel.text = String(format: "%.2f", difference) + " cm"
//            }
//            else {
//                let height = "\(self.arrHead[indexPath.row].growth_head_height_inc)"
//                cell.headHeightLabel.text = height + " inc"
//                let FirstIndex = self.arrHead[0]
//                let difference = self.arrHead[indexPath.row].growth_head_height_inc - FirstIndex.growth_head_height_inc
//
//                cell.changeLabel.text = String(format: "%.2f", difference) + " inc"
//
//            }
            
            if segmentView.selectedSegmentIndex == 0 {
                let height = "\(self.arrHead[indexPath.row].growth_head_height_cm)"
                cell.headHeightLabel.text = height + " cms"
                //let FirstIndex = self.arrHead[0]
                let difference = self.arrHead[indexPath.row].growth_head_height_cm - _APP_MANAGER.savedBabyHeadGrowthCm

                cell.changeLabel.text = String(format: "%.2f", difference) + " cm"


            }
            else if segmentView.selectedSegmentIndex == 1 {
                
                let height = "\(self.arrHead[indexPath.row].growth_head_height_inc)"
                cell.headHeightLabel.text = height + " inc"
                //let FirstIndex = self.arrHead[0]
                let difference = self.arrHead[indexPath.row].growth_head_height_inc - _APP_MANAGER.savedBabyHeadGrowthInc

                cell.changeLabel.text = String(format: "%.2f", difference) + " inc"

            }

        return cell
            
        }
        else if tableView == headTable {
            if indexPath.row == 0 {
                
//                let cell = tableView.dequeueReusableCell(withIdentifier: "headCell1", for: indexPath) as! headCell1
//                cell.datefield.text = ""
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
                let cell = tableView.dequeueReusableCell(withIdentifier: "headCell2", for: indexPath) as! headCell2
                cell.heighttext.text = ""
                cell.lengthUnit.text = ""
                cell.heightBtn.addTarget(self, action: #selector(openHeightSheet), for: .touchUpInside)
                return cell

            }

        }
        return UITableViewCell()
    }
    @objc func openHeightSheet() {
        self.view.endEditing(true)
        backSheet.isHidden = false
        popup_Sheet.isHidden = false
        addHeadView.isHidden = true

                    let popOverVC = UIStoryboard(name: "Insights", bundle: nil).instantiateViewController(withIdentifier: "circumferencePickerVC") as! circumferencePickerVC
                    self.addChild(popOverVC)
                    popOverVC.view.frame = self.view.frame
                    self.popup_Sheet.addSubview(popOverVC.view)
                    popOverVC.didMove(toParent: self)
            popOverVC.delegate = self

        
            
    }

    @objc func buttonAction (head_id:Int64, index: Int) {
        let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

        let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                        
        {
            (alert: UIAlertAction!) -> Void in
            let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this event?", preferredStyle: .alert)
            alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
            alertmessage.addAction(UIAlertAction(title: "Delete", style: .default, handler: { (alert: UIAlertAction!) -> Void in
                
                print("Delete data")

            let WeightModel = GrowthHeadModel()
            WeightModel.head_id = head_id
            
            WeightModel.deleteHeadInfo()
            self.showSnackBarAlert(messageStr: "DATA DELETED SUCCESSFULLY")
                self.getHeadData()

        }))

            self.present(alertmessage, animated: true, completion: nil)
            print("Delete")
            

        })
        saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")

        let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
        {
            (alert: UIAlertAction!) -> Void in
            print("Edit")
            

            self.isEditHeadData = true
            self.createHeadData(self)
            self.setEditHeadLayout(index: index)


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
    
    
    func growthHeadData(head_length: String, isLength_cm: Bool) {
        
        if head_length != "" {
            self.isLength_cm = isLength_cm
            let indexpathForInformationCell1 = NSIndexPath(row: 1, section: 0)
            let passInformationCell =  headTable.cellForRow(at: indexpathForInformationCell1 as IndexPath)! as! headCell2
            passInformationCell.heighttext.text = head_length
            if self.isLength_cm {
                passInformationCell.lengthUnit.text = "cms"
            }else{
                passInformationCell.lengthUnit.text = "inchs"
            }
            
            print(passInformationCell.heighttext.text ?? "head_length")
        }
        
        backSheet.isHidden = false
        popup_Sheet.isHidden = true
        addHeadView.isHidden = false
    }

    
}
