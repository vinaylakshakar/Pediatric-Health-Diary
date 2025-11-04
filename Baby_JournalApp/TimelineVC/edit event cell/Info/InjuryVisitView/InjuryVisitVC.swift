//
//  HealthCellVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 09/02/21.
//

import UIKit
import Kingfisher
import UserNotifications

class InjuryVisitVC: UIViewController, UITableViewDelegate, UITableViewDataSource, UIImagePickerControllerDelegate & UINavigationControllerDelegate,UIActionSheetDelegate,EditVisitDelegateProtocol,InjuryWeightDelegate, TemperatureDataDelegate {
    
    
    
    var isWeight_kg = false
    var isTemp_C = false
    
    @IBOutlet weak var scrollview: UIScrollView!
    
    @IBOutlet weak var popupSheet: UIView!
    var arrOtherVisit = [OtherVisit]()
    var arrayofArrayOtherVisit = [NSArray]()
    var arrSectionArrayOtherVisit = [String]()
    let sections : [String: [String]] = [
      "Today": ["list1", "list2", "list3","list4", "list5", "list6"],
      "Yesterday": ["list1", "list2", "list3", "list4", "list5", "list6", "list7"]
      // and continue
    ]

    var imagePicker = UIImagePickerController()
    var imagePathUrl : URL?

    @IBOutlet weak var saveButton: UIButton!
    @IBOutlet weak var crossBtn: UIButton!
    @IBOutlet weak var backSheet: UIButton!
    @IBOutlet weak var backTable: UITableView!
    @IBOutlet weak var bottomTable: UITableView!
    @IBOutlet weak var bottomSheet: UIView!
    

    var wellness_Dict = [String:Any]()
    var isEditInjuryVisit = false
    var editVisitDict = OtherVisit()
    @IBOutlet weak var editVisitLable: UILabel!
    @IBOutlet weak var empty_view: UIView!
    var isFromTimeLine = false
    var isEditFromTimeLine = false
    var EditTimeLineDict = [String:Any]()

    override func viewDidLoad() {
        super.viewDidLoad()
        scrollview.delegate = self
//        scrollToFirstRow()
        popupSheet.isHidden = true
        bottomSheet.isHidden = true
        backSheet.isHidden = true
        bottomTable.delegate = self
        bottomTable.dataSource =  self
        backTable.delegate = self
        backTable.dataSource = self
        
        

//        self.table.separatorColor = UIColor.clear
        // Do any additional setup after loading the view.
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        //bottomTable.reloadData()
        if imagePicker.sourceType == .camera {
            
        }else{
            if isFromTimeLine {
                showTimeLinePopup()
            }else{
                getOtherVisitData()
            }
        }
        
    }
    
    func showTimeLinePopup()  {
        if isEditFromTimeLine {
            setEditLayoutForTimeLine(editDictionary: EditTimeLineDict as NSDictionary)
        }else{
            self.add_NewVisit(self)
        }
    }
    
    func setEditLayoutForTimeLine(editDictionary:NSDictionary) {
        bottomTable.reloadData()
        isEditInjuryVisit = true
        forpopupEditLayout()
        
//        let ArrayFromid = DatabaseHelper.shareInstance.getImageFromInjuryVisit(wellness_id: editDictionary["visitInfo_id"] as! Int64)
//        let Dict = ArrayFromid[0]
//
        let array = DatabaseHelper.shareInstance.getSingleVisitData(visitInfo_id: editDictionary["visitInfo_id"] as! Int64)
        let indexPath = NSIndexPath(row: 0, section: 0)

        let visitCell = bottomTable.cellForRow(at: indexPath as IndexPath) as! visitCell1
        if let imagePath = URL(string: array[0].newVisit_Image ?? "") {
            imagePathUrl = imagePath
            visitCell.uploadImage1.kf.setImage(with: imagePathUrl)
        }
        
        visitCell.uploadButton1.backgroundColor = UIColor.clear
        visitCell.uploadButton1.setImage(nil, for: .normal)
        visitCell.uploadButton1.isHidden = false
//        guard visitCell.uploadImage1.image != nil  else{
//            self.showSnackBarAlert(messageStr: "Please select Image")
//            return
//        }
        visitCell.pediatic_textfld.text = editDictionary["visitInfo_PediatricianName"] as? String
        
//        guard let FeedingType = visitCell.pediatic_textfld.text, FeedingType.trimmingCharacters(in: .whitespaces).count > 0  else {
//
//            self.showSnackBarAlert(messageStr: "Please enter Pediatrician Name")
//            return
//        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let visit_Cell1 = bottomTable.cellForRow(at: indexPath1 as IndexPath)! as! visitCell2
        visit_Cell1.reasonField.text = editDictionary["visitInfo_reason_for_Visit"] as? String
        
//        guard let FeedingType1 = visit_Cell1.reasonField.text, FeedingType1.trimmingCharacters(in: .whitespaces).count > 0  else {
//            self.showSnackBarAlert(messageStr: "Please enter reasonVisit")
//            return
//        }

        let colorPath1 = NSIndexPath(row: 2, section: 0)
        let color_Cell2 = bottomTable.cellForRow(at: colorPath1 as IndexPath)! as! visitCell3
        color_Cell2.textnote.text = editDictionary["visitInfo_Notes"] as? String
        
//        guard let FeedingType11 = color_Cell2.textnote.text, FeedingType11.trimmingCharacters(in: .whitespaces).count > 0  else {
//
//            self.showSnackBarAlert(messageStr: "Please select Note")
//            return
//        }

        let indexPath2 = NSIndexPath(row: 3, section: 0)
        let visit_Cell2 = bottomTable.cellForRow(at: indexPath2 as IndexPath)! as! visitCell4
        visit_Cell2.datefld.text = editDictionary["visitInfo_visit_Date"] as? String
        
//        guard let FeedingType2 = visit_Cell2.datefld.text, FeedingType2.trimmingCharacters(in: .whitespaces).count > 0  else {
//            self.showSnackBarAlert(messageStr: "Please enter date")
//            return
//        }
        
        let indexPath3 = NSIndexPath(row: 4, section: 0)
        let visit_Cell3 = bottomTable.cellForRow(at: indexPath3 as IndexPath)! as! visitCell5
        visit_Cell3.timeField.text = editDictionary["visitInfo_visit_Time"] as? String
        
//        guard let FeedingType3 = visit_Cell3.timeField.text, FeedingType3.trimmingCharacters(in: .whitespaces).count > 0  else {
//            self.showSnackBarAlert(messageStr: "Please enter time")
//            return
//        }
            let indexPath4 = NSIndexPath(row: 5, section: 0)
            let visit_Cell4 = bottomTable.cellForRow(at: indexPath4 as IndexPath)! as! visitCell6
        visit_Cell4.followField.text = editDictionary["visitInfo_followup_Date"] as? String
        
//            guard let FeedingType4 = visit_Cell4.followField.text, FeedingType4.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter followDate")
//                return
//            }
        
            let indexPath5 = NSIndexPath(row: 0, section: 1)
            let visit_Cell5 = bottomTable.cellForRow(at: indexPath5 as IndexPath)! as! visitCell7
        visit_Cell5.ageField.text = editDictionary["visitInfo_age_Months"] as? String
        
//            guard let FeedingType5 = visit_Cell5.ageField.text, FeedingType5.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Age")
//                return
//            }
        
            let indexPath6 = NSIndexPath(row: 1, section: 1)
            let visit_Cell6 = bottomTable.cellForRow(at: indexPath6 as IndexPath)! as! visitCell8
        visit_Cell6.tempField.text =  editDictionary["visitInfo_Temperature"] as? String
        
//            guard let FeedingType6 = visit_Cell6.tempField.text, FeedingType6.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Temperature")
//                return
//            }
        
            let indexPath7 = NSIndexPath(row: 2, section: 1)
            let visit_Cell7 = bottomTable.cellForRow(at: indexPath7 as IndexPath)! as! visitCell9
            //visit_Cell7.weightField.text = "\(String(describing: editDictionary["visitInfo_weight_lbs"]!))"
            //visit_Cell7.weightunit.text = "lbs"
        
        if editDictionary["isWeight_kg"] as! Bool {
            //OtherVisitModel.visitInfo_weight_kg = Float(FeedingType7!)
            visit_Cell7.weightField.text = "\(editDictionary["visitInfo_weight_kg"]!)"
            visit_Cell7.weightunit.text = "kgs"
        }else{
            //OtherVisitModel.visitInfo_weight_lbs = Float(FeedingType7!)
            visit_Cell7.weightField.text = "\(editDictionary["visitInfo_weight_lbs"]!)"
            visit_Cell7.weightunit.text = "lbs"
        }
//            guard let FeedingType7 = visit_Cell7.weightField.text, FeedingType7.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Weight")
//                return
//            }
        
            let indexPath8 = NSIndexPath(row: 3, section: 1)
            let visit_Cell8 = bottomTable.cellForRow(at: indexPath8 as IndexPath)! as! visitCell10
        visit_Cell8.hrField.text = editDictionary["visitInfo_HR"] as? String
        
//            guard let FeedingType8 = visit_Cell8.hrField.text, FeedingType8.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter HR")
//                return
//            }
        
            let indexPath9 = NSIndexPath(row: 4, section: 1)
            let visit_Cell9 = bottomTable.cellForRow(at: indexPath9 as IndexPath)! as! visitCell11
         visit_Cell9.rrField.text = editDictionary["visitInfo_RR"] as? String
        
//            guard let FeedingType9 = visit_Cell9.rrField.text, FeedingType9.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter RR")
//                return
//            }
            let indexPath10 = NSIndexPath(row: 5, section: 1)
            let visit_Cell10 = bottomTable.cellForRow(at: indexPath10 as IndexPath)! as! visitCell12
        visit_Cell10.poField.text = editDictionary["visitInfo_PO"] as? String
        
//            guard let FeedingType10 = visit_Cell10.poField.text, FeedingType10.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter PO")
//                return
//            }
        
        let indexPath11 = NSIndexPath(row: 6, section: 1)
        let visit_Cell11 = bottomTable.cellForRow(at: indexPath11 as IndexPath)! as! visitCell13
        visit_Cell11.BpFiled.text = editDictionary["visitInfo_BP"] as? String
        
//        guard let FeedingType12 = visit_Cell11.BpFiled.text, FeedingType12.trimmingCharacters(in: .whitespaces).count > 0  else {
//            self.showSnackBarAlert(messageStr: "Please enter BP")
//            return
//        }
    }
    
    func getOtherVisitData() {
        
        self.arrOtherVisit = DatabaseHelper.shareInstance.getOtherVisitData()
        backTable.reloadData()
        
        if arrOtherVisit.count == 0 {
            self.empty_view.isHidden = false
        }
        else{
            self.empty_view.isHidden = true
        }
        
    }
    
    
    
    @IBAction func save(_ sender: Any) {
//        bottomView.isHidden = true
//        backview.isHidden = true
//        self.tabBarController?.tabBar.isHidden = false
        self.scrollview.setContentOffset(CGPoint(x: 0, y: 0), animated: true)

        if isEditInjuryVisit {
            self.EditOtherTable()
        }else{
            self.SaveOtherTable()
        }
        
        
    }
    
    func SaveOtherTable() {
        
        

        let indexPath = NSIndexPath(row: 0, section: 0)

        let visitCell = bottomTable.cellForRow(at: indexPath as IndexPath)! as! visitCell1

        guard visitCell.uploadImage1.image != nil  else{
            self.showSnackBarAlert(messageStr: "Please Take a picture of the baby during the visit")
            return
        }
        guard let FeedingType = visitCell.pediatic_textfld.text, FeedingType.trimmingCharacters(in: .whitespaces).count > 0  else {

            self.showSnackBarAlert(messageStr: "Please enter Pediatrician Name")
            return
        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let visit_Cell1 = bottomTable.cellForRow(at: indexPath1 as IndexPath)! as! visitCell2
        guard let FeedingType1 = visit_Cell1.reasonField.text, FeedingType1.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter reason for Visit")
            return
        }

        let colorPath1 = NSIndexPath(row: 2, section: 0)
        let color_Cell2 = bottomTable.cellForRow(at: colorPath1 as IndexPath)! as! visitCell3
        guard let FeedingType11 = color_Cell2.textnote.text, FeedingType1.trimmingCharacters(in: .whitespaces).count > 0  else {

            self.showSnackBarAlert(messageStr: "Please select Note")
            return
        }

        let indexPath2 = NSIndexPath(row: 3, section: 0)
        let visit_Cell2 = bottomTable.cellForRow(at: indexPath2 as IndexPath)! as! visitCell4
        guard let FeedingType2 = visit_Cell2.datefld.text, FeedingType2.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter date")
            return
        }
        let indexPath3 = NSIndexPath(row: 4, section: 0)
        let visit_Cell3 = bottomTable.cellForRow(at: indexPath3 as IndexPath)! as! visitCell5
        guard let FeedingType3 = visit_Cell3.timeField.text, FeedingType3.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter time")
            return
        }
            let indexPath4 = NSIndexPath(row: 5, section: 0)
            let visit_Cell4 = bottomTable.cellForRow(at: indexPath4 as IndexPath)! as! visitCell6
            let FeedingType4 = visit_Cell4.followField.text
//            guard let FeedingType4 = visit_Cell4.followField.text, FeedingType4.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter followDate")
//                return
//            }
            let indexPath5 = NSIndexPath(row: 0, section: 1)
            let visit_Cell5 = bottomTable.cellForRow(at: indexPath5 as IndexPath)! as! visitCell7
            let FeedingType5 = visit_Cell5.ageField.text
        
//            guard let FeedingType5 = visit_Cell5.ageField.text, FeedingType5.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Age")
//                return
//            }
            let indexPath6 = NSIndexPath(row: 1, section: 1)
            let visit_Cell6 = bottomTable.cellForRow(at: indexPath6 as IndexPath)! as! visitCell8
            let FeedingType6 = visit_Cell6.tempField.text
        
//            guard let FeedingType6 = visit_Cell6.tempField.text, FeedingType6.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Temperature")
//                return
//            }
            let indexPath7 = NSIndexPath(row: 2, section: 1)
            let visit_Cell7 = bottomTable.cellForRow(at: indexPath7 as IndexPath)! as! visitCell9
            let FeedingType7 = visit_Cell7.weightField.text
        
//            guard let FeedingType7 = visit_Cell7.weightField.text, FeedingType7.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Weight")
//                return
//            }
            let indexPath8 = NSIndexPath(row: 3, section: 1)
            let visit_Cell8 = bottomTable.cellForRow(at: indexPath8 as IndexPath)! as! visitCell10
            let FeedingType8 = visit_Cell8.hrField.text
        
//            guard let FeedingType8 = visit_Cell8.hrField.text, FeedingType8.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter HR")
//                return
//            }
            let indexPath9 = NSIndexPath(row: 4, section: 1)
            let visit_Cell9 = bottomTable.cellForRow(at: indexPath9 as IndexPath)! as! visitCell11
            let FeedingType9 = visit_Cell9.rrField.text
        
//            guard let FeedingType9 = visit_Cell9.rrField.text, FeedingType9.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter RR")
//                return
//            }
            let indexPath10 = NSIndexPath(row: 5, section: 1)
            let visit_Cell10 = bottomTable.cellForRow(at: indexPath10 as IndexPath)! as! visitCell12
            let FeedingType10 = visit_Cell10.poField.text
        
//            guard let FeedingType10 = visit_Cell10.poField.text, FeedingType10.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter PO")
//                return
//            }
        let indexPath11 = NSIndexPath(row: 6, section: 1)
        let visit_Cell11 = bottomTable.cellForRow(at: indexPath11 as IndexPath)! as! visitCell13
        let FeedingType12 = visit_Cell11.BpFiled.text
        
//        guard let FeedingType12 = visit_Cell11.BpFiled.text, FeedingType11.trimmingCharacters(in: .whitespaces).count > 0  else {
//            self.showSnackBarAlert(messageStr: "Please enter BP")
//            return
//        }
                    backSheet.isHidden = true
                    bottomSheet.isHidden = true
                    self.tabBarController?.tabBar.isHidden = false

        let OtherVisitModel = Other_Visit_infoViewModel()
        OtherVisitModel.newVisit_Image = imagePathUrl?.absoluteString
        OtherVisitModel.visitInfo_PediatricianName = FeedingType
        OtherVisitModel.visitInfo_reason_for_Visit = FeedingType1
        OtherVisitModel.visitInfo_Notes = FeedingType11
        OtherVisitModel.visitInfo_visit_Date = FeedingType2
        OtherVisitModel.visitInfo_followup_Date = FeedingType4
        OtherVisitModel.visitInfo_age_Months = FeedingType5
        OtherVisitModel.visitInfo_Temperature = FeedingType6
        if self.isWeight_kg {
            OtherVisitModel.visitInfo_weight_kg = Float(FeedingType7!)
        }else{
            OtherVisitModel.visitInfo_weight_lbs = Float(FeedingType7!)
        }
        OtherVisitModel.isWeight_kg = self.isWeight_kg
        OtherVisitModel.visitInfo_HR = FeedingType8
        OtherVisitModel.visitInfo_RR = FeedingType9
        OtherVisitModel.visitInfo_PO = FeedingType10
        OtherVisitModel.visitInfo_BP = FeedingType12
        OtherVisitModel.visitInfo_visit_Time = FeedingType3
        OtherVisitModel.baby_id = _APP_MANAGER.selectedBabyid
        OtherVisitModel.visitInfo_id = Int64(Date().timeIntervalSince1970)
        OtherVisitModel.CreateOtherVisitData()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            // your code here
            self.createNotification(dateString: FeedingType4!)
        }
        self.showSnackBarAlert(messageStr: "OTHER VISIT LOGGED SUCCESSFULLY")
        getOtherVisitData()
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
        
    }
    
    func createNotification(dateString: String)
    {
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "MMMM dd, yyyy"
        //dateFormatter.locale = Locale.init(identifier: "en_GB")
        dateFormatter.timeZone = TimeZone(abbreviation: "UTC")

        let dateObj = dateFormatter.date(from: dateString)
        dateFormatter.timeZone = TimeZone.current
        dateFormatter.dateFormat = "MMMM dd, yyyy"
       // print("Dateobj: \(dateFormatter.string(from: dateObj!))")
        print("Dateobj:",dateObj!)
        

        createLocalNotification(notificationTitle: "", date: dateObj!, isrepeat: true)
    }
    
    func createLocalNotification(notificationTitle:String,date:Date,isrepeat:Bool)  {
//        let center = UNUserNotificationCenter.current()

        let content = UNMutableNotificationContent()
        content.title = "Illness/Injury visit"
       // content.body = "Lots of text"
        content.sound = UNNotificationSound.default
      //  content.categoryIdentifier = "yourIdentifier"
      //  content.userInfo = ["example": "information"] // You can retrieve this when displaying notification

        // Setup trigger time
        var calendar = Calendar.current
        calendar.timeZone = TimeZone.current
        //let testDate = Date() + 10 // Set this to whatever date you need
       // let date = Date(timeIntervalSinceNow: 3600)
//        let triggerDate = Calendar.current.dateComponents([.year, .month, .day, .hour, .minute, .second], from: date)
        let triggerDate = Calendar.current.dateComponents([.year, .month, .day], from: date)
        let notificationTrigger = UNCalendarNotificationTrigger(dateMatching: triggerDate, repeats: isrepeat)

        // Create Notification Request
        let notificationRequest = UNNotificationRequest(identifier: "notificationTitle", content: content, trigger: notificationTrigger)

        // Add Request to User Notification Center
        UNUserNotificationCenter.current().add(notificationRequest) { (error) in
            if let error = error {
                print("Unable to Add Notification Request (\(error), \(error.localizedDescription))")
            }
        }

        }
    
    func EditOtherTable() {

        let indexPath = NSIndexPath(row: 0, section: 0)

        let visitCell = bottomTable.cellForRow(at: indexPath as IndexPath)! as! visitCell1

        guard visitCell.uploadImage1.image != nil  else{
            self.showSnackBarAlert(messageStr: "Please Take a picture of the baby during the visit")
            return
        }
        guard let Pediatrician = visitCell.pediatic_textfld.text, Pediatrician.trimmingCharacters(in: .whitespaces).count > 0  else {

            self.showSnackBarAlert(messageStr: "Please enter Pediatrician Name")
            return
        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let visit_Cell1 = bottomTable.cellForRow(at: indexPath1 as IndexPath)! as! visitCell2
        guard let FeedingType1 = visit_Cell1.reasonField.text, FeedingType1.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter reason for Visit")
            return
        }

        let colorPath1 = NSIndexPath(row: 2, section: 0)
        let color_Cell2 = bottomTable.cellForRow(at: colorPath1 as IndexPath)! as! visitCell3
        guard let FeedingType11 = color_Cell2.textnote.text, FeedingType1.trimmingCharacters(in: .whitespaces).count > 0  else {

            self.showSnackBarAlert(messageStr: "Please select Note")
            return
        }

        let indexPath2 = NSIndexPath(row: 3, section: 0)
        let visit_Cell2 = bottomTable.cellForRow(at: indexPath2 as IndexPath)! as! visitCell4
        guard let FeedingType2 = visit_Cell2.datefld.text, FeedingType2.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter date")
            return
        }
        let indexPath3 = NSIndexPath(row: 4, section: 0)
        let visit_Cell3 = bottomTable.cellForRow(at: indexPath3 as IndexPath)! as! visitCell5
        guard let FeedingType3 = visit_Cell3.timeField.text, FeedingType3.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter time")
            return
        }
        let indexPath4 = NSIndexPath(row: 5, section: 0)
        let visit_Cell4 = bottomTable.cellForRow(at: indexPath4 as IndexPath)! as! visitCell6
        let FeedingType4 = visit_Cell4.followField.text
//            guard let FeedingType4 = visit_Cell4.followField.text, FeedingType4.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter followDate")
//                return
//            }
        let indexPath5 = NSIndexPath(row: 0, section: 1)
        let visit_Cell5 = bottomTable.cellForRow(at: indexPath5 as IndexPath)! as! visitCell7
        let FeedingType5 = visit_Cell5.ageField.text
    
//            guard let FeedingType5 = visit_Cell5.ageField.text, FeedingType5.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Age")
//                return
//            }
        let indexPath6 = NSIndexPath(row: 1, section: 1)
        let visit_Cell6 = bottomTable.cellForRow(at: indexPath6 as IndexPath)! as! visitCell8
        let FeedingType6 = visit_Cell6.tempField.text
    
//            guard let FeedingType6 = visit_Cell6.tempField.text, FeedingType6.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Temperature")
//                return
//            }
        let indexPath7 = NSIndexPath(row: 2, section: 1)
        let visit_Cell7 = bottomTable.cellForRow(at: indexPath7 as IndexPath)! as! visitCell9
        let FeedingType7 = visit_Cell7.weightField.text
    
//            guard let FeedingType7 = visit_Cell7.weightField.text, FeedingType7.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Weight")
//                return
//            }
        let indexPath8 = NSIndexPath(row: 3, section: 1)
        let visit_Cell8 = bottomTable.cellForRow(at: indexPath8 as IndexPath)! as! visitCell10
        let FeedingType8 = visit_Cell8.hrField.text
    
//            guard let FeedingType8 = visit_Cell8.hrField.text, FeedingType8.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter HR")
//                return
//            }
        let indexPath9 = NSIndexPath(row: 4, section: 1)
        let visit_Cell9 = bottomTable.cellForRow(at: indexPath9 as IndexPath)! as! visitCell11
        let FeedingType9 = visit_Cell9.rrField.text
    
//            guard let FeedingType9 = visit_Cell9.rrField.text, FeedingType9.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter RR")
//                return
//            }
        let indexPath10 = NSIndexPath(row: 5, section: 1)
        let visit_Cell10 = bottomTable.cellForRow(at: indexPath10 as IndexPath)! as! visitCell12
        let FeedingType10 = visit_Cell10.poField.text
    
//            guard let FeedingType10 = visit_Cell10.poField.text, FeedingType10.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter PO")
//                return
//            }
    let indexPath11 = NSIndexPath(row: 6, section: 1)
    let visit_Cell11 = bottomTable.cellForRow(at: indexPath11 as IndexPath)! as! visitCell13
    let FeedingType12 = visit_Cell11.BpFiled.text
    
//        guard let FeedingType12 = visit_Cell11.BpFiled.text, FeedingType11.trimmingCharacters(in: .whitespaces).count > 0  else {
//            self.showSnackBarAlert(messageStr: "Please enter BP")
//            return
//        }
                    backSheet.isHidden = true
                    bottomSheet.isHidden = true
                    self.tabBarController?.tabBar.isHidden = false

        let OtherVisitModel = Other_Visit_infoViewModel()
        OtherVisitModel.newVisit_Image = imagePathUrl?.absoluteString
        OtherVisitModel.visitInfo_PediatricianName = Pediatrician
        OtherVisitModel.visitInfo_reason_for_Visit = FeedingType1
        OtherVisitModel.visitInfo_Notes = FeedingType11
        OtherVisitModel.visitInfo_visit_Date = FeedingType2
        OtherVisitModel.visitInfo_followup_Date = FeedingType4
        OtherVisitModel.visitInfo_age_Months = FeedingType5
        OtherVisitModel.visitInfo_Temperature = FeedingType6
        if self.isWeight_kg {
            OtherVisitModel.visitInfo_weight_kg = Float(FeedingType7!)
        }else{
            OtherVisitModel.visitInfo_weight_lbs = Float(FeedingType7!)
        }
        OtherVisitModel.isWeight_kg = self.isWeight_kg
//        OtherVisitModel.visitInfo_Weight = FeedingType7
        OtherVisitModel.visitInfo_HR = FeedingType8
        OtherVisitModel.visitInfo_RR = FeedingType9
        OtherVisitModel.visitInfo_PO = FeedingType10
        OtherVisitModel.visitInfo_BP = FeedingType12
        OtherVisitModel.visitInfo_visit_Time = FeedingType3
        
        if isEditFromTimeLine {
            let babyid = EditTimeLineDict["baby_id"] as? Int64
            let visitInfo_id = EditTimeLineDict["visitInfo_id"] as? Int64
            print(babyid!,visitInfo_id!)
            OtherVisitModel.baby_id = babyid
            OtherVisitModel.visitInfo_id = visitInfo_id
        }else{
            OtherVisitModel.baby_id = editVisitDict.baby_id
            OtherVisitModel.visitInfo_id = editVisitDict.visitInfo_id
        }
        
        OtherVisitModel.editOtherVisitInfo()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            // your code here
            self.createNotification(dateString: FeedingType4!)
        }
        self.showSnackBarAlert(messageStr: "DATA UPDATED SUCCESSFULLY")
        isEditInjuryVisit = false
        getOtherVisitData()
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }

    }
    
    func sendVisitDataToFirstVC(detailVisitDict: OtherVisit) {
        isEditInjuryVisit = true
        editVisitDict = detailVisitDict
        //add_NewVisit(self)
        forpopupEditLayout()
        setEditVisitLayout()
    }
    

    func setEditVisitLayout()  {
        
        print("editVisitDict-",editVisitDict)
        let indexPath = NSIndexPath(row: 0, section: 0)

        let visitCell = bottomTable.cellForRow(at: indexPath as IndexPath) as! visitCell1
        imagePathUrl = URL(string: editVisitDict.newVisit_Image!)
        visitCell.uploadImage1.kf.setImage(with: imagePathUrl)
        
        visitCell.uploadButton1.backgroundColor = UIColor.clear
        visitCell.uploadButton1.setImage(nil, for: .normal)
        visitCell.uploadButton1.isHidden = false
//        guard visitCell.uploadImage1.image != nil  else{
//            self.showSnackBarAlert(messageStr: "Please select Image")
//            return
//        }
        visitCell.pediatic_textfld.text = editVisitDict.visitInfo_PediatricianName
        
//        guard let FeedingType = visitCell.pediatic_textfld.text, FeedingType.trimmingCharacters(in: .whitespaces).count > 0  else {
//
//            self.showSnackBarAlert(messageStr: "Please enter Pediatrician Name")
//            return
//        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let visit_Cell1 = bottomTable.cellForRow(at: indexPath1 as IndexPath)! as! visitCell2
        visit_Cell1.reasonField.text = editVisitDict.visitInfo_reason_for_Visit
        
//        guard let FeedingType1 = visit_Cell1.reasonField.text, FeedingType1.trimmingCharacters(in: .whitespaces).count > 0  else {
//            self.showSnackBarAlert(messageStr: "Please enter reasonVisit")
//            return
//        }

        let colorPath1 = NSIndexPath(row: 2, section: 0)
        let color_Cell2 = bottomTable.cellForRow(at: colorPath1 as IndexPath)! as! visitCell3
        color_Cell2.textnote.text = editVisitDict.visitInfo_Notes
        
//        guard let FeedingType11 = color_Cell2.textnote.text, FeedingType11.trimmingCharacters(in: .whitespaces).count > 0  else {
//
//            self.showSnackBarAlert(messageStr: "Please select Note")
//            return
//        }

        let indexPath2 = NSIndexPath(row: 3, section: 0)
        let visit_Cell2 = bottomTable.cellForRow(at: indexPath2 as IndexPath)! as! visitCell4
        visit_Cell2.datefld.text = editVisitDict.visitInfo_visit_Date
        
//        guard let FeedingType2 = visit_Cell2.datefld.text, FeedingType2.trimmingCharacters(in: .whitespaces).count > 0  else {
//            self.showSnackBarAlert(messageStr: "Please enter date")
//            return
//        }
        
        let indexPath3 = NSIndexPath(row: 4, section: 0)
        let visit_Cell3 = bottomTable.cellForRow(at: indexPath3 as IndexPath)! as! visitCell5
        visit_Cell3.timeField.text = editVisitDict.visitInfo_visit_Time
        
//        guard let FeedingType3 = visit_Cell3.timeField.text, FeedingType3.trimmingCharacters(in: .whitespaces).count > 0  else {
//            self.showSnackBarAlert(messageStr: "Please enter time")
//            return
//        }
            let indexPath4 = NSIndexPath(row: 5, section: 0)
            let visit_Cell4 = bottomTable.cellForRow(at: indexPath4 as IndexPath)! as! visitCell6
            visit_Cell4.followField.text = editVisitDict.visitInfo_followup_Date
        
//            guard let FeedingType4 = visit_Cell4.followField.text, FeedingType4.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter followDate")
//                return
//            }
        
            let indexPath5 = NSIndexPath(row: 0, section: 1)
            let visit_Cell5 = bottomTable.cellForRow(at: indexPath5 as IndexPath)! as! visitCell7
            visit_Cell5.ageField.text = editVisitDict.visitInfo_age_Months
        
//            guard let FeedingType5 = visit_Cell5.ageField.text, FeedingType5.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Age")
//                return
//            }
        
            let indexPath6 = NSIndexPath(row: 1, section: 1)
            let visit_Cell6 = bottomTable.cellForRow(at: indexPath6 as IndexPath)! as! visitCell8
            visit_Cell6.tempField.text =  editVisitDict.visitInfo_Temperature
        
//            guard let FeedingType6 = visit_Cell6.tempField.text, FeedingType6.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Temperature")
//                return
//            }
        
            let indexPath7 = NSIndexPath(row: 2, section: 1)
            let visit_Cell7 = bottomTable.cellForRow(at: indexPath7 as IndexPath)! as! visitCell9
        
        if editVisitDict.isWeight_kg {
            //OtherVisitModel.visitInfo_weight_kg = Float(FeedingType7!)
            visit_Cell7.weightField.text = "\(editVisitDict.visitInfo_weight_kg)"
            visit_Cell7.weightunit.text = "kgs"
        }else{
            //OtherVisitModel.visitInfo_weight_lbs = Float(FeedingType7!)
            visit_Cell7.weightField.text = "\(editVisitDict.visitInfo_weight_lbs)"
            visit_Cell7.weightunit.text = "lbs"
        }
            
        
//            guard let FeedingType7 = visit_Cell7.weightField.text, FeedingType7.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Weight")
//                return
//            }
        
            let indexPath8 = NSIndexPath(row: 3, section: 1)
            let visit_Cell8 = bottomTable.cellForRow(at: indexPath8 as IndexPath)! as! visitCell10
            visit_Cell8.hrField.text = editVisitDict.visitInfo_HR
        
//            guard let FeedingType8 = visit_Cell8.hrField.text, FeedingType8.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter HR")
//                return
//            }
        
            let indexPath9 = NSIndexPath(row: 4, section: 1)
            let visit_Cell9 = bottomTable.cellForRow(at: indexPath9 as IndexPath)! as! visitCell11
            visit_Cell9.rrField.text = editVisitDict.visitInfo_RR
        
//            guard let FeedingType9 = visit_Cell9.rrField.text, FeedingType9.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter RR")
//                return
//            }
            let indexPath10 = NSIndexPath(row: 5, section: 1)
            let visit_Cell10 = bottomTable.cellForRow(at: indexPath10 as IndexPath)! as! visitCell12
            visit_Cell10.poField.text = editVisitDict.visitInfo_PO
        
//            guard let FeedingType10 = visit_Cell10.poField.text, FeedingType10.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter PO")
//                return
//            }
        
        let indexPath11 = NSIndexPath(row: 6, section: 1)
        let visit_Cell11 = bottomTable.cellForRow(at: indexPath11 as IndexPath)! as! visitCell13
        visit_Cell11.BpFiled.text = editVisitDict.visitInfo_BP
        
//        guard let FeedingType12 = visit_Cell11.BpFiled.text, FeedingType12.trimmingCharacters(in: .whitespaces).count > 0  else {
//            self.showSnackBarAlert(messageStr: "Please enter BP")
//            return
//        }
        
    }

    func numberOfSections(in tableView: UITableView) -> Int {
        
         if tableView == bottomTable {
            
               return sections.count


        }
        
        return 1
    }
    

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        if tableView == backTable {
            
            return arrOtherVisit.count

        }
        else if tableView == bottomTable {
            
            if section == 0 {
               return 6
            }
            else if section == 1 {
                return 7

            }
        }
        
        return 2
        
    }
//    func scrollToFirstRow() {
//        let indexPath = NSIndexPath(row: 0, section: 0)
//        self.bottomTable.scrollToRow(at: indexPath as IndexPath, at: .top, animated: true)
//    }

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        
         if tableView == bottomTable {
            
            if section == 0 {
                return 0
             }
            else if section == 1 {
                return 30
            }

        }
        
        return 0
        
    }

    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        

        if tableView == backTable {
            
            
            let cell3 = tableView.dequeueReusableCell(withIdentifier: "cell1", for: indexPath) as! cell1
            
            let wellnessVisitDict = arrOtherVisit[indexPath.row]
            
            if wellnessVisitDict.visitInfo_followup_Date != ""  {
                cell3.follow_datefld.isHidden = false
                let followupDate = "Follow-up Visit: \(String(describing: wellnessVisitDict.visitInfo_followup_Date!))"
                cell3.follow_datefld.setTitle(followupDate, for: .normal)
            }else{
                cell3.follow_datefld.isHidden = true
            }
            
            cell3.pediatrician_name.text = wellnessVisitDict.visitInfo_PediatricianName
            let visitDate = "Visited on: \(String(describing: wellnessVisitDict.visitInfo_visit_Date!)) \(String(describing: wellnessVisitDict.visitInfo_visit_Time!))"
            cell3.datetxt_field.text = visitDate
                
            return cell3
            
//            if indexPath.row == 0 {
//                let cell3 = tableView.dequeueReusableCell(withIdentifier: "injuryCell1") as! injuryCell1
//
//                return cell3
//
//            }
//            else if indexPath.row == 1 {
//                let cell4 = tableView.dequeueReusableCell(withIdentifier: "injuryCell2") as! injuryCell2
//
//                return cell4
//
//            }
            


        }
        
        else if tableView == bottomTable {
            
            
            if indexPath.section == 0 {
                
                if indexPath.row == 0 {
                    let cell1 = tableView.dequeueReusableCell(withIdentifier: "visitCell1", for: indexPath) as! visitCell1
                    cell1.uploadButton1.addTarget(self, action: #selector(OpenGallery), for: .touchUpInside)
                    cell1.pediatic_textfld.text = ""
                    cell1.uploadImage1.image = nil
                    cell1.uploadButton1.backgroundColor = UIColor.lightGray
                    cell1.uploadButton1.setImage(UIImage(named: "camera-1"), for: .normal)
                    cell1.uploadButton1.isHidden = false
                    return cell1

                }
                else if indexPath.row == 1 {
                    let cell2 = tableView.dequeueReusableCell(withIdentifier: "visitCell2", for: indexPath) as! visitCell2
                    cell2.reasonField.text = ""
                    return cell2

                }
                else if indexPath.row == 2 {
                    let cell5 = tableView.dequeueReusableCell(withIdentifier: "visitCell3", for: indexPath) as! visitCell3
                    cell5.textnote.text = ""
                    return cell5

                }
                else if indexPath.row == 3 {
                    let cell6 = tableView.dequeueReusableCell(withIdentifier: "visitCell4", for: indexPath) as! visitCell4
                    let formatter = DateFormatter()
                    formatter.dateFormat = "MMMM dd, yyyy"
            //        formatter.dateStyle = .medium
            //        formatter.timeStyle = .none
                    cell6.datefld.text = formatter.string(from: NSDate() as Date)
                    //cell6.datefld.text = ""
                    return cell6

                }
                else if indexPath.row == 4 {
                    let cell7 = tableView.dequeueReusableCell(withIdentifier: "visitCell5", for: indexPath) as! visitCell5
                    let Timeformatter = DateFormatter()
                    Timeformatter.dateFormat = "hh:mm a"
                    cell7.timeField.text = Timeformatter.string(from: NSDate() as Date)
                    //cell7.timeField.text = ""
                    return cell7

                }
                else if indexPath.row == 5 {
                    let cell8 = tableView.dequeueReusableCell(withIdentifier: "visitCell6", for: indexPath) as! visitCell6
                    let formatter = DateFormatter()
                    formatter.dateFormat = "MMMM dd, yyyy"
            //        formatter.dateStyle = .medium
            //        formatter.timeStyle = .none
                    cell8.followField.text = formatter.string(from: NSDate() as Date)
                    //cell8.followField.text = ""
                    return cell8

                }

                
            }
        
           else if indexPath.section == 1 {
                
                if indexPath.row == 0 {
                   let cell9 = tableView.dequeueReusableCell(withIdentifier: "visitCell7", for: indexPath) as! visitCell7
                    let babyBirthdate = UserDefaults.standard.value(forKey: _savedbayBirthdate)
                    cell9.ageField.text = "\(calcAge(birthday: babyBirthdate as! String).0) Year ,\(calcAge(birthday: babyBirthdate as! String).1) Month, \(calcAge(birthday: babyBirthdate as! String).2) Days "

//                    cell9.ageField.text = "\(calcAge(birthday: babyBirthdate as! String)) Month"
                    cell9.ageField.isUserInteractionEnabled = false
                    //cell9.ageField.text = ""
                   return cell9

               }
               else if indexPath.row == 1 {
                   let cell10 = tableView.dequeueReusableCell(withIdentifier: "visitCell8", for: indexPath) as! visitCell8
                cell10.tempField.text = ""
                cell10.tempBtn.addTarget(self, action: #selector(openWeightSheet1), for: .touchUpInside)

                   return cell10

               }
               else if indexPath.row == 2 {
                   let cell11 = tableView.dequeueReusableCell(withIdentifier: "visitCell9", for: indexPath) as! visitCell9
                cell11.weightField.text = ""
                cell11.dropBtn.addTarget(self, action: #selector(openWeightSheet), for: .touchUpInside)
                   return cell11

               }
               else if indexPath.row == 3 {
                   let cell12 = tableView.dequeueReusableCell(withIdentifier: "visitCell10", for: indexPath) as! visitCell10
                cell12.hrField.text = ""
                   return cell12

               }
               else if indexPath.row == 4 {
                   let cell13 = tableView.dequeueReusableCell(withIdentifier: "visitCell11", for: indexPath) as! visitCell11
                cell13.rrField.text = ""
                   return cell13

               }
               else if indexPath.row == 5 {
                   let cell14 = tableView.dequeueReusableCell(withIdentifier: "visitCell12", for: indexPath) as! visitCell12
                cell14.poField.text = ""
                   return cell14

               }
               else if indexPath.row == 6 {
                   let cell15 = tableView.dequeueReusableCell(withIdentifier: "visitCell13", for: indexPath) as! visitCell13
                cell15.BpFiled.text = ""
                   return cell15

               }




            }

        }


       return UITableViewCell()

}
        
    func calcAge(birthday: String) -> (Int,Int,Int) {
        let dateFormater = DateFormatter()
        dateFormater.dateFormat = "MMMM dd, yyyy"
        dateFormater.timeZone = TimeZone(abbreviation: "UTC")
        let birthdayDate = dateFormater.date(from: birthday)
        let calendar: NSCalendar! = NSCalendar(calendarIdentifier: .gregorian)
        let now = Date()
        let calcAge = calendar.components([.year,.month,.day], from: birthdayDate!, to: now, options: [])
        let age = calcAge.year
        let Month = calcAge.month
        let Days = calcAge.day

        return (calcAge.year!, calcAge.month!, calcAge.day!)

    }
        
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
                let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
        if tableView == backTable {
                let VC = storyBoard.instantiateViewController(withIdentifier: "OtherVisitVC") as! OtherVisitVC
            VC.wellnessDetailDict = arrOtherVisit[indexPath.row]
            VC.delegate = self
        self.navigationController?.pushViewController (VC, animated: true)
        }
        else {
            print("error")
        }

    }
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        if tableView == backTable{
            return "Details"

        }
        return "Details"
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        
        if tableView == backTable {
            
            if arrOtherVisit[indexPath.row].visitInfo_followup_Date != "" {
                return 111
            }
            return 90
            
//            if indexPath.row == 0 {
//                return 111
//            }
//            else if indexPath.row == 1 {
//                return 90
//            }
            

        }
        else if tableView == bottomTable {
            if indexPath.section == 0 {
                
                if indexPath.row == 0 {
                    return 225
                }
                else if indexPath.row == 1 {
                    return 75
                }
                else if indexPath.row == 2 {
                    return 138
                }
                else if indexPath.row == 3 {
                    return 58
                }
                else if indexPath.row == 4 {
                    return 58
                }

            }
            else if indexPath.section == 1 {
                
                if indexPath.row == 0 {
                    return 58
                }
                else if indexPath.row == 1 {
                    return 58
                }
                else if indexPath.row == 2 {
                    return 58
                }
                else if indexPath.row == 3 {
                    return 58
                }
                else if indexPath.row == 4 {
                    return 58
                }
                else if indexPath.row == 5 {
                    return 58
                }
                else if indexPath.row == 6 {
                    return 58
                }



            }

        }
        return 50
        
    }
    
    @objc func openWeightSheet() {
        
        popupSheet.isHidden = false
        bottomSheet.isHidden = true
        backSheet.isHidden = false
        let popOverVC = UIStoryboard(name: "Health", bundle: nil).instantiateViewController(withIdentifier: "injuryPickerVC") as! injuryPickerVC
        self.addChild(popOverVC)
        popOverVC.view.frame = self.view.frame
        self.popupSheet.addSubview(popOverVC.view)
        popOverVC.didMove(toParent: self)
popOverVC.delegate = self


    }
    @objc func openWeightSheet1() {
        
        popupSheet.isHidden = false
        bottomSheet.isHidden = true
        backSheet.isHidden = false
        let popOverVC = UIStoryboard(name: "Health", bundle: nil).instantiateViewController(withIdentifier: "injury_tempPickerVC") as! injury_tempPickerVC
        self.addChild(popOverVC)
        popOverVC.view.frame = self.view.frame
        self.popupSheet.addSubview(popOverVC.view)
        popOverVC.didMove(toParent: self)
popOverVC.delegate = self


    }


    
    @objc func OpenGallery() {

        imagePicker.delegate = self
        let optionMenu = UIAlertController(title: nil, message: "Add Photo", preferredStyle: .actionSheet)

        let galleryAction = UIAlertAction(title: "Gallery", style: .default, handler:{
            (alert: UIAlertAction!) -> Void in
            self.addImageOnTapped()
        })

        let cameraAction = UIAlertAction(title: "Camera", style: .default, handler:{
            (alert: UIAlertAction!) -> Void in
            self.openCameraButton()
        })

        let cancleAction = UIAlertAction(title: "Cancel", style: .cancel, handler:{
            (alert: UIAlertAction!) -> Void in
            print("Cancel")
        })

        optionMenu.addAction(galleryAction)
        optionMenu.addAction(cameraAction)
        optionMenu.addAction(cancleAction)
        self.present(optionMenu, animated: true, completion: nil)


    }


    func openCameraButton(){
        if UIImagePickerController.isSourceTypeAvailable(UIImagePickerController.SourceType.camera)
        {
            imagePicker = UIImagePickerController()
            imagePicker.delegate = self
            imagePicker.sourceType = UIImagePickerController.SourceType.camera;
            imagePicker.allowsEditing = true
            self.present(imagePicker, animated: true, completion: nil)
        }
    }


    func addImageOnTapped(){

        if UIImagePickerController.isSourceTypeAvailable(UIImagePickerController.SourceType.photoLibrary){
            imagePicker = UIImagePickerController()
             imagePicker.delegate = self
            imagePicker.sourceType = UIImagePickerController.SourceType.photoLibrary;
            imagePicker.allowsEditing = true

            self.present(imagePicker, animated: true, completion: nil)
        }

    }

    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {

        if let pickedImage = info[UIImagePickerController.InfoKey.originalImage] as? UIImage {
            
            let fileManager = FileManager.default
            let documentsPath = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first
           
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyyMMddhhmmss"

            let filename = dateFormatter.string(from: Date()).appending(".png")
            let imagePath = documentsPath?.appendingPathComponent(filename)
            imagePathUrl = imagePath

            let imageData = pickedImage.jpegData(compressionQuality: 0.75)
            try! imageData?.write(to: imagePathUrl!)
            guard let userPickedImage = info[.editedImage] as? UIImage else { return }
            
            let cell = bottomTable.cellForRow(at: NSIndexPath(row: 0, section: 0) as IndexPath) as! visitCell1
            cell.uploadButton1.backgroundColor = UIColor.clear
            cell.uploadButton1.setImage(nil, for: .normal)

             cell.uploadImage1.image = userPickedImage
            cell.uploadButton1.isHidden = false
            
        }
        picker.dismiss(animated: true, completion: nil)

    }
    

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {

        imagePicker.dismiss(animated: true, completion: nil)

    }

    @IBAction func cross_Action(_ sender: Any) {
        if arrOtherVisit.count == 0 {

        self.scrollview.setContentOffset(CGPoint(x: 0, y: 0), animated: true)

        backSheet.isHidden = true
        bottomSheet.isHidden =  true
        self.tabBarController?.tabBar.isHidden = false
            self.empty_view.isHidden = false
        
        if isEditInjuryVisit {
            
          let VC = self.storyboard!.instantiateViewController(withIdentifier: "OtherVisitVC") as! OtherVisitVC
          VC.wellnessDetailDict = editVisitDict
          VC.delegate = self
          self.navigationController?.pushViewController (VC, animated: false)
        }
        }
        else {
            self.scrollview.setContentOffset(CGPoint(x: 0, y: 0), animated: true)

            backSheet.isHidden = true
            bottomSheet.isHidden =  true
            self.tabBarController?.tabBar.isHidden = false
            
            if isEditInjuryVisit {
                
              let VC = self.storyboard!.instantiateViewController(withIdentifier: "OtherVisitVC") as! OtherVisitVC
              VC.wellnessDetailDict = editVisitDict
              VC.delegate = self
                self.empty_view.isHidden = true 
              self.navigationController?.pushViewController (VC, animated: false)
            }

        }
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
        
    }
    @IBAction func back_Action(_ sender: Any) {
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
        let VC = storyBoard.instantiateViewController(withIdentifier: "HealthDetailVC") as! HealthDetailVC
            self.navigationController?.popViewController (animated: true)

    }
    
    @IBAction func add_NewVisit(_ sender: Any) {

        isEditInjuryVisit = false
        if isEditInjuryVisit {
            editVisitLable.text = "Edit Illness/Injury Visit"
        }else{
            editVisitLable.text = "Add Illness/Injury Visit"
            bottomTable.reloadData()
        }
        
        self.empty_view.isHidden = true
        bottomSheet.isHidden = false

        backSheet.isHidden = false
        self.tabBarController?.tabBar.isHidden = true

    }

    func forpopupEditLayout(){
        
        if isEditInjuryVisit {
            editVisitLable.text = "Edit Illness/Injury Visit"
        }else{
            editVisitLable.text = "Add Illness/Injury Visit"
            bottomTable.reloadData()
        }
        
        self.empty_view.isHidden = true
        bottomSheet.isHidden = false

        backSheet.isHidden = false
        self.tabBarController?.tabBar.isHidden = true

    }

    func injuryWeightData(injury_weight: String, isWeight_kg: Bool) {
        if injury_weight != "" {
            
            self.isWeight_kg = isWeight_kg
            let indexpathForInformationCell1 = NSIndexPath(row: 2, section: 1)
            let passInformationCell =  bottomTable.cellForRow(at: indexpathForInformationCell1 as IndexPath)! as! visitCell9
            
            if self.isWeight_kg {
                passInformationCell.weightunit.text = "kgs"
            }else{
                passInformationCell.weightunit.text = "lbs"
            }

            passInformationCell.weightField.text = injury_weight
            
            print(passInformationCell.weightField.text ?? "injury_weight")
        }
        
        backSheet.isHidden = false
        popupSheet.isHidden = true
        bottomSheet.isHidden = false
    }
    func temperatureDelegate(temperature_injury: String, isTemp_C : Bool) {
        
        if temperature_injury != "" {
            self.isTemp_C = isTemp_C

        let indexpathForInformationCell1 = NSIndexPath(row: 1, section: 1)
        let passInformationCell =  bottomTable.cellForRow(at: indexpathForInformationCell1 as IndexPath)! as! visitCell8
            if self.isTemp_C {
                //passInformationCell.tempunit.text = "°C"
                passInformationCell.tempField.text = temperature_injury + " °C"
            }
            else{
                //passInformationCell.tempunit.text = "°F"
                passInformationCell.tempField.text = temperature_injury + " °F"
            }

        //passInformationCell.tempField.text = temperature_injury
        
        print(passInformationCell.tempField.text ?? "temperature_injury")
        }
    
    backSheet.isHidden = false
    popupSheet.isHidden = true
    bottomSheet.isHidden = false

    }


    }


 
   

