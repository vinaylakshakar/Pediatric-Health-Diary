//
//  FeedingChartVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 17/02/21.
//

import UIKit

class cell: UIViewController,UITableViewDelegate, UITableViewDataSource, UITextViewDelegate {
    

    @IBOutlet weak var type_SaveBtn: UIButton!
    @IBOutlet weak var typeCross_View: UIButton!
    @IBOutlet weak var typeView: UIView!
    @IBOutlet weak var typeTable: UITableView!
    @IBOutlet weak var logFeeding: UIButton!
    @IBOutlet weak var historyHeaderView: UIView!
    @IBOutlet weak var historyLabel: UILabel!
    @IBOutlet weak var chartView: UIView!
    @IBOutlet weak var solidLabel: UILabel!
    @IBOutlet weak var formulaBtn: UIButton!
    @IBOutlet weak var SolidBtn: UIButton!
    @IBOutlet weak var weekDropBtn: UIButton!
    @IBOutlet weak var weekLabel: UILabel!
    @IBOutlet weak var feeding_chartLabel: UILabel!
    @IBOutlet weak var empty_view: UIView!
    @IBOutlet weak var history_Table: UITableView!
    @IBOutlet weak var feedTable: UITableView!
    @IBOutlet weak var feedView: UIView!
    @IBOutlet weak var backview: UIButton!
    @IBOutlet weak var formulaLabel: UILabel!
    
    var arrayFeed = [Feeding]()
    var arrayofArrayFeed = [NSArray]()
    var arrFeedSectionArray = [String]()
    var isEditFeedData = false
    var EditIndexPathValue:IndexPath?
    var array : Date?
    @IBOutlet weak var editFeedLable: UILabel!
    let currentCalendar = NSCalendar.current
    let timePicker = UIDatePicker()
    let datePicker = UIDatePicker()
    let typeArray = ["Solid", "Formula"]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        feedView.isHidden = true
        backview.isHidden = true
        typeView.isHidden = true
//        feedTable.estimatedRowHeight = 70
//        feedTable.rowHeight = UITableView.automaticDimension
//        logFeeding.isHidden = true
        let nib = UINib(nibName: "historyHeader", bundle: nil)
        history_Table.register(nib, forHeaderFooterViewReuseIdentifier: "historyHeader")
        
        feedView.layer.cornerRadius = 32
        feedView.layer.maskedCorners = [.layerMaxXMinYCorner, .layerMinXMinYCorner]
        

    }
    
    

//    func getFeedData() {
//
//        self.arrayFeed = DatabaseHelper.shareInstance.getFeedData()
//    }

    override func viewWillAppear(_ animated: Bool) {
        feedTable.reloadData()
        history_Table.reloadData()
        getFeedData()
    }
    
    @IBAction func AddnewEvent(_ sender: Any) {
        backview.isHidden = false
        feedView.isHidden = false
        self.tabBarController?.tabBar.isHidden = true

    }
    // MARK: UITextViewDelegate

    private func textViewDidChange(textView: UITextView) {

        // Calculate if the text view will change height, then only force
        // the table to update if it does.  Also disable animations to
        // prevent "jankiness".
        feedTable.beginUpdates()
        feedTable.endUpdates()
    }

    func getFeedData() {
        
        self.arrayFeed = DatabaseHelper.shareInstance.getFeedData()
//        self.arrayFeed = arrayFeed.sorted(by: { $0.feeding_id  > $1.feeding_id })

        arrFeedSectionArray.removeAll()
        arrayofArrayFeed.removeAll()
        
        if arrayFeed.count == 0 {
            print("error")
            self.empty_view.isHidden = false
        }
        else{
            self.empty_view.isHidden = true

            let FeedDataDictionary = Dictionary(grouping: arrayFeed, by: { $0.feeding_date! })

            for (key, value) in FeedDataDictionary {
                print("\(key) -> \(value)")
                arrFeedSectionArray.append(key)
                arrayofArrayFeed.append(value as NSArray)

            }

        }
        history_Table.reloadData()
        
       }

    @IBAction func save_View(_ sender: Any) {
        
        if isEditFeedData {
            EditFeedingTable()
        }else{
            SaveFeedingTable()
        }
        
    }
    
    func SaveFeedingTable() {
        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = feedTable.cellForRow(at: indexPath as IndexPath)! as! feedChartCell

        guard let FeedingType = feedCell.select.text, FeedingType.trimmingCharacters(in: .whitespaces).count > 0  else {
            
            self.showSnackBarAlert(messageStr: "Please enter feeding type")
            return
        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let feed_Cell1 = feedTable.cellForRow(at: indexPath1 as IndexPath)! as! feedChartCell1
        guard let FeedingType1 = feed_Cell1.source_fld.text, FeedingType1.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter feeding source")
            return
        }
        let indexPath2 = NSIndexPath(row: 2, section: 0)
        let feed_Cell2 = feedTable.cellForRow(at: indexPath2 as IndexPath)! as! DateCell
        guard let FeedingType2 = feed_Cell2.datefld.text, FeedingType2.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter feeding date")
            return
        }
        let indexPath3 = NSIndexPath(row: 3, section: 0)
        let feed_Cell3 = feedTable.cellForRow(at: indexPath3 as IndexPath)! as! TimeCell
        guard let FeedingType3 = feed_Cell3.time_fld.text, FeedingType3.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter feeding time")
            return
        }
        let indexPath4 = NSIndexPath(row: 4, section: 0)
        let feed_Cell4 = feedTable.cellForRow(at: indexPath4 as IndexPath)! as! note_InsightCell
        guard let FeedingType4 = feed_Cell4.notefld.text, FeedingType4.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter feeding note")
            return
        }

                    backview.isHidden = true
                    feedView.isHidden = true
                    self.tabBarController?.tabBar.isHidden = false

        let FeedModel = FeedingViewModel()
        FeedModel.feeding_type = FeedingType
        FeedModel.feeding_source = FeedingType1
        FeedModel.feeding_date = FeedingType2
        FeedModel.feeding_time = FeedingType3
        FeedModel.feeding_note = FeedingType4
        FeedModel.baby_id = 101
        FeedModel.feeding_id = Int64(Date().timeIntervalSince1970)
        FeedModel.SaveFeedingTable()
        self.showSnackBarAlert(messageStr: "FEEDING LOGGED SUCCESSFULLY")

        getFeedData()
        

        // SaveFeedingTable()
    }
    
    func EditFeedingTable() {
        isEditFeedData = false
        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = feedTable.cellForRow(at: indexPath as IndexPath)! as! feedChartCell
        
        guard let FeedingType = feedCell.select.text, FeedingType.trimmingCharacters(in: .whitespaces).count > 0  else {
            
            self.showSnackBarAlert(messageStr: "Please enter feeding type")
            return
        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let feed_Cell1 = feedTable.cellForRow(at: indexPath1 as IndexPath)! as! feedChartCell1
        guard let FeedingType1 = feed_Cell1.source_fld.text, FeedingType1.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter feeding source")
            return
        }
        let indexPath2 = NSIndexPath(row: 2, section: 0)
        let feed_Cell2 = feedTable.cellForRow(at: indexPath2 as IndexPath)! as! DateCell
        guard let FeedingType2 = feed_Cell2.datefld.text, FeedingType2.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter feeding date")
            return
        }
        let indexPath3 = NSIndexPath(row: 3, section: 0)
        let feed_Cell3 = feedTable.cellForRow(at: indexPath3 as IndexPath)! as! TimeCell

        guard let FeedingType3 = feed_Cell3.time_fld.text, FeedingType3.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter feeding time")
            return
        }
        let indexPath4 = NSIndexPath(row: 4, section: 0)
        let feed_Cell4 = feedTable.cellForRow(at: indexPath3 as IndexPath)! as! note_InsightCell
        guard let FeedingType4 = feed_Cell4.notefld.text, FeedingType4.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter feeding note")
            return
        }

                    backview.isHidden = true
                    feedView.isHidden = true
                    self.tabBarController?.tabBar.isHidden = false

        let FeedModel = FeedingViewModel()
        FeedModel.feeding_type = FeedingType
        FeedModel.feeding_source = FeedingType1
        FeedModel.feeding_date = FeedingType2
        FeedModel.feeding_time = FeedingType3
        FeedModel.feeding_note = FeedingType4
        
        let array = arrayofArrayFeed[EditIndexPathValue!.section] as? [Feeding]
        let EditDataDict = array![EditIndexPathValue!.row]
        
        FeedModel.baby_id = EditDataDict.baby_id
        FeedModel.feeding_id = EditDataDict.feeding_id
        FeedModel.editFeedInfo()
        self.showSnackBarAlert(messageStr: "Data updated successfully")

        getFeedData()

        // SaveFeedingTable()
    }
    

    // Do any additional setup after loading the view.
    @IBAction func back_action(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func action_Cross(_ sender: Any) {
        
        isEditFeedData = false
        feedView.isHidden = true
        backview.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    func numberOfSections(in tableView: UITableView) -> Int {
        if tableView == feedTable {
            
            return 1
        }
        else if tableView == history_Table {
            
            return arrFeedSectionArray.count
        }
        else if tableView == typeTable {
            
            return 1
        }
        
        
        return 1
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if tableView == feedTable {
            
            return UITableViewHeaderFooterView()
        }
        
        else if tableView == history_Table {
            let headerCell1 = Bundle.main.loadNibNamed("historyHeader", owner: self, options: nil)?.first as? historyHeader
            headerCell1?.headerDateLabel.text = arrFeedSectionArray[section]
        return headerCell1

        }
        else if tableView == typeTable {
            
            return UITableViewHeaderFooterView()
        }

        
        return UITableViewHeaderFooterView()

     }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if tableView == feedTable {
            return 0
        }
        
        else if tableView == history_Table {
            return 40
        }
        
        else if tableView == typeTable {
            
            return 0
        }

        
        return CGFloat(Int())
    }


    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == feedTable {
            
            return 5
        }
        else if tableView == history_Table {
            
            let array = arrayofArrayFeed[section]
            return array.count
        }
        
        else if tableView == typeTable {
            
            return typeArray.count
        }

        
        return Int(CGFloat())
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if tableView == feedTable {
//            return UITableView.automaticDimension
            if indexPath.row == 0 {
                return 70
            }
            else if indexPath.row ==  1 {
                return 50
            }
            else if indexPath.row ==  2 {
                return 50
            }
            else if indexPath.row ==  3 {
                return 50
            }
            else if indexPath.row ==  4 {

//                return UITableView.automaticDimension
                return 100
            }

        }
        else if tableView == history_Table {
            
            
                return 40
            
        }
        else if tableView == typeTable {
            
            return 40
        }

        
        return CGFloat()


    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if tableView == feedTable {
            
        if indexPath.row == 0 {
            
            let cell = tableView.dequeueReusableCell(withIdentifier: "feedChartCell") as! feedChartCell
            cell.select.text = ""
            cell.select.isUserInteractionEnabled = false
            cell.dropBtn.addTarget(self, action: #selector(TypeView), for: .touchUpInside)

            return cell

        }
        else if indexPath.row == 1 {
            let cell1 = tableView.dequeueReusableCell(withIdentifier: "feedChartCell1", for: indexPath) as! feedChartCell1
            
            cell1.source_fld.text = ""
            return cell1

        }
        else if indexPath.row == 2 {
            let cell2 = tableView.dequeueReusableCell(withIdentifier: "DateCell", for: indexPath) as! DateCell

            let indexPath3 = NSIndexPath(row: 3, section: 0)
            let cell3 = tableView.dequeueReusableCell(withIdentifier: "TimeCell")

    

            cell2.datefld.text = ""
            cell2.datefld.inputView = self.datePicker
            self.datePicker.maximumDate = Date()
            self.datePicker.locale = .current
            self.datePicker.datePickerMode = .date
            self.datePicker.preferredDatePickerStyle = .wheels
            self.datePicker.addTarget(self, action: #selector(handleDatePicker(sender:)), for: .valueChanged)

            return cell2

        }
        else if indexPath.row == 3 {
            let cell3 = tableView.dequeueReusableCell(withIdentifier: "TimeCell", for: indexPath) as! TimeCell
            

            cell3.time_fld.text = ""
            cell3.time_fld.inputView = self.timePicker
           self.timePicker.datePickerMode = .time
            self.timePicker.maximumDate = Date()
            self.timePicker.preferredDatePickerStyle = .wheels
            self.timePicker.addTarget(self, action: #selector(handleTimePicker(sender:)), for: .valueChanged)
            cell3.time_fld.isUserInteractionEnabled = true

            
            return cell3

          }
        else if indexPath.row == 4 {
            let cell4 = tableView.dequeueReusableCell(withIdentifier: "note_InsightCell", for: indexPath) as! note_InsightCell
        
            cell4.notefld.text = ""
            cell4.notefld.delegate = self
            
            return cell4

          }

        }
        else if tableView == history_Table {
            let cell4 = tableView.dequeueReusableCell(withIdentifier: "HistoryCell", for: indexPath) as! HistoryCell
            
            let array = arrayofArrayFeed[indexPath.section] as? [Feeding]
            cell4.source_lbl.text = array![indexPath.row].feeding_source
            cell4.type_lbl.text = array![indexPath.row].feeding_type
            cell4.date_label.text = array![indexPath.row].feeding_time
            
            //cell4.editFeedView.addTarget(self, action: #selector(buttonAction), for: .touchUpInside)
           return cell4
        }
        else if tableView == typeTable {
            let cell5 = tableView.dequeueReusableCell(withIdentifier: "typeCell", for: indexPath) as! typeCell
            cell5.type_label.text = typeArray[indexPath.row]
            
            return cell5
        }

        
        return UITableViewCell()

    }
    
    
    @objc func TypeView () {
        
        feedView.isHidden = true
        backview.isHidden = false
        typeView.isHidden = false
    }
    
    @IBAction func save_type(_ sender: Any) {
        
        typeView.isHidden = true
        backview.isHidden = false
        feedView.isHidden = false
        self.tabBarController?.tabBar.isHidden = true

    }
    @IBAction func cross_typeView(_ sender: Any) {
        typeView.isHidden = true
        backview.isHidden = false
        feedView.isHidden = false
        self.tabBarController?.tabBar.isHidden = true
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
         
        if tableView == history_Table
         {
            let array = arrayofArrayFeed[indexPath.section] as? [Feeding]
            buttonAction(feed_id: array![indexPath.row].feeding_id, indexPath: indexPath)
         }
        
        else if tableView == typeTable {
           
       let cell1 = feedTable.cellForRow(at: NSIndexPath(row: 0, section: 0) as IndexPath) as! feedChartCell
          cell1.select.text = typeArray[indexPath.row]
          print("select event-",cell1.select.text!)
        }

        
    }
    @objc func handleDatePicker(sender: UIDatePicker) {
        
        let indexPath2 = NSIndexPath(row: 2, section: 0)
        let feed_Cell2 = feedTable.cellForRow(at: indexPath2 as IndexPath)! as! DateCell
        let indexPath3 = NSIndexPath(row: 3, section: 0)

        let feed_Cell3 = feedTable.cellForRow(at: indexPath3 as IndexPath)! as! TimeCell

        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd MMM yyyy"
        feed_Cell2.datefld.text = dateFormatter.string(from: sender.date)
        self.timePicker.date = sender.date
        feed_Cell3.time_fld.text = ""
        feed_Cell3.time_fld.isUserInteractionEnabled = true
    }
    
    
    @objc func handleTimePicker(sender: UIDatePicker) {
        let indexPath3 = NSIndexPath(row: 3, section: 0)

        let feed_Cell3 = feedTable.cellForRow(at: indexPath3 as IndexPath)! as! TimeCell

        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "hh:mm"
        feed_Cell3.time_fld.text = dateFormatter.string(from: sender.date)
    }


    @objc func buttonAction (feed_id:Int64, indexPath:IndexPath) {
        
        let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

        let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                        
        {
            (alert: UIAlertAction!) -> Void in
            let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this data?", preferredStyle: .alert)
            alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
            alertmessage.addAction(UIAlertAction(title: "Delete", style: .default, handler: { (alert: UIAlertAction!) -> Void in
                print("Delete data")
                
                let FeedingModel = FeedingViewModel()
                FeedingModel.feeding_id = feed_id
                
                FeedingModel.deleteFeedInfo()
                self.showSnackBarAlert(messageStr: "DATA DELETED SUCCESSFULLY")
                self.getFeedData()
            }))

            self.present(alertmessage, animated: true, completion: nil)
            print("Delete")
            

        })
        saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")



        let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
        {
            (alert: UIAlertAction!) -> Void in
            print("Edit")
            //self.tabBarController?.tabBar.isHidden = true
            
            self.isEditFeedData = true
            self.action_log(self)
            self.setEditFeedingLayout(indexPath: indexPath)
            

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
    
    
    func setEditFeedingLayout(indexPath: IndexPath)  {

        EditIndexPathValue = indexPath
        let array = arrayofArrayFeed[indexPath.section] as? [Feeding]
        let EditDataDict = array![indexPath.row]

        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = feedTable.cellForRow(at: indexPath as IndexPath)! as! feedChartCell
        feedCell.select.text = EditDataDict.feeding_type

        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let feed_Cell1 = feedTable.cellForRow(at: indexPath1 as IndexPath)! as! feedChartCell1
        feed_Cell1.source_fld.text = EditDataDict.feeding_source

        let indexPath2 = NSIndexPath(row: 2, section: 0)
        let feed_Cell2 = feedTable.cellForRow(at: indexPath2 as IndexPath)! as! DateCell
        feed_Cell2.datefld.text = EditDataDict.feeding_date

        let indexPath3 = NSIndexPath(row: 3, section: 0)
        let feed_Cell3 = feedTable.cellForRow(at: indexPath3 as IndexPath)! as! TimeCell
        feed_Cell3.time_fld.text = EditDataDict.feeding_time


    }
    
    @IBAction func action_log(_ sender: Any) {
        
        if isEditFeedData {
            editFeedLable.text = "Edit Feeding"
        }else{
            editFeedLable.text = "Feeding"
            feedTable.reloadData()
        }
        
        self.empty_view.isHidden = true
        backview.isHidden = false
        feedView.isHidden = false
        self.tabBarController?.tabBar.isHidden = true

    }
    
}
    
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    

    
