//
//  HealthCellVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 09/02/21.
//

import UIKit
import UserNotifications

class HealthCellVC: UIViewController, UITableViewDelegate, UITableViewDataSource, UIImagePickerControllerDelegate & UINavigationControllerDelegate,UIActionSheetDelegate,EditWellnessVisitDelegateProtocol, HealthWeightDelegate, TempDataDelegate, UIScrollViewDelegate {
    
    
    @IBOutlet weak var scroll: UIScrollView!
    
    var kg_Option = ["90", "91", "92", "93", "94", "95", "96", "97", "98", "99","100", "101", "102","103","104"] //array for 2nd textfield
    var kg1_Option = [".01", ".02", ".03", ".04", ".05", ".06", ".07", ".08", ".09", ".10"] //array for 2nd
    var kg  = String()
    var kg1 =  String ()
    var Lbs = String()
    var Lbs2 = String()

    

    
    @IBOutlet weak var popupSheet: UIView!
    var arrWellnessVisit = [WellnessVisit]()
    var arrayofArray = [NSArray]()
    var arrSectionArray = [String]()
    var isWeight_kg = false
    var isTemp_C = false
    let sections : [String: [String]] = [
      "Today": ["list1", "list2", "list3","list4", "list5", "list6"],
      "Yesterday": ["list1", "list2", "list3", "list4", "list5", "list6", "list7"]
      // and continue
    ]

    var imagePicker = UIImagePickerController()
    var imagePathUrl : URL?

    @IBOutlet weak var save: UIButton!
    @IBOutlet weak var cross: UIButton!
    @IBOutlet weak var backview: UIButton!
    @IBOutlet weak var table: UITableView!
    @IBOutlet weak var table1: UITableView!
    @IBOutlet weak var bottomView: UIView!
    
    var wellness_Dict = [String:Any]()
    var isEditWellnessVisit = false
    var editVisitDict = WellnessVisit()
    @IBOutlet weak var editVisitLable: UILabel!
    @IBOutlet weak var empty_view: UIView!
    
    var isFromTimeLine = false
    var isEditFromTimeLine = false
    var EditTimeLineDict = [String:Any]()

    override func viewDidLoad() {
        super.viewDidLoad()
        self.scroll.delegate = self
        popupSheet.isHidden = true
        bottomView.isHidden = true
        backview.isHidden = true
        table1.delegate = self
        table1.dataSource =  self
        table.delegate = self
        table.dataSource = self
        getWellnessVisitData()
        table.reloadData()
//        self.table.separatorColor = UIColor.clear
        // Do any additional setup after loading the view.
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        
        print("viewWillappear")
        if imagePicker.sourceType == .camera {
            
        }else{
            if isFromTimeLine {
                showTimeLinePopup()
            }else{
                getWellnessVisitData()
            }
            
        }
        
        
    }
    
    func showTimeLinePopup()  {
        if isEditFromTimeLine {
            setEditLayoutForTimeLine(editDictionary: EditTimeLineDict as NSDictionary)
        }else{
            self.add_New(self)
        }
    }
    
    func setEditLayoutForTimeLine(editDictionary:NSDictionary) {
        table1.reloadData()
        isEditWellnessVisit = true
        forpopupEditLayout()
        
        let indexPath = NSIndexPath(row: 0, section: 0)

        let visitCell = table1.cellForRow(at: indexPath as IndexPath) as! VisitCell1
        imagePathUrl = URL(string: editDictionary["wellness_newVisit_Image"] as! String)
        visitCell.uploadImage.kf.setImage(with: imagePathUrl!)
        
        visitCell.uploadBtn.backgroundColor = UIColor.clear
        visitCell.uploadBtn.setImage(nil, for: .normal)
        visitCell.uploadBtn.isHidden = false
//        guard visitCell.uploadImage.image != nil  else{
//            self.showSnackBarAlert(messageStr: "Please Take a picture of the baby during the visit")
//            return
//        }
        
        visitCell.pediatrician_name.text = editDictionary["wellness_newVisit_PediatricianName"] as? String
//        guard let FeedingType = visitCell.pediatrician_name.text, FeedingType.trimmingCharacters(in: .whitespaces).count > 0  else {
//
//            self.showSnackBarAlert(messageStr: "Please enter Pediatrician Name")
//            return
//        }
        
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let visit_Cell1 = table1.cellForRow(at: indexPath1 as IndexPath)! as! VisitCell2
        visit_Cell1.reasonvisit_fld.text = editDictionary["wellness_newVisit_ReasonForVisit"] as? String
        
//        guard let FeedingType1 = visit_Cell1.reasonvisit_fld.text, FeedingType1.trimmingCharacters(in: .whitespaces).count > 0  else {
//            self.showSnackBarAlert(messageStr: "Please enter reason Visit")
//            return
//        }

        let colorPath1 = NSIndexPath(row: 2, section: 0)
        let color_Cell2 = table1.cellForRow(at: colorPath1 as IndexPath)! as! VisitCell3
        color_Cell2.text_Note.text = editDictionary["wellness_newVisit_Notes"] as? String
        
//        guard let FeedingType11 = color_Cell2.text_Note.text, FeedingType1.trimmingCharacters(in: .whitespaces).count > 0  else {
//
//            self.showSnackBarAlert(messageStr: "Please select Note")
//            return
//        }

        let indexPath2 = NSIndexPath(row: 3, section: 0)
        let visit_Cell2 = table1.cellForRow(at: indexPath2 as IndexPath)! as! VisitCell4
        visit_Cell2.datetxt_field.text = editDictionary["wellness_newVisit_Date"] as? String
        
//        guard let FeedingType2 = visit_Cell2.datetxt_field.text, FeedingType2.trimmingCharacters(in: .whitespaces).count > 0  else {
//            self.showSnackBarAlert(messageStr: "Please enter visit date")
//            return
//        }
        
        let indexPath3 = NSIndexPath(row: 4, section: 0)
        let visit_Cell3 = table1.cellForRow(at: indexPath3 as IndexPath)! as! VisitCell5
        visit_Cell3.timepick_fld.text = editDictionary["wellness_visitInfo_time"] as? String
        
//        guard let FeedingType3 = visit_Cell3.timepick_fld.text, FeedingType3.trimmingCharacters(in: .whitespaces).count > 0  else {
//            self.showSnackBarAlert(messageStr: "Please enter visit time")
//            return
//        }
            let indexPath4 = NSIndexPath(row: 5, section: 0)
            let visit_Cell4 = table1.cellForRow(at: indexPath4 as IndexPath)! as! DetailVisit1
        visit_Cell4.follow_datefld.text = editDictionary["wellness_newVisit_FollowUpVisitDate"] as? String
        
//            guard let FeedingType4 = visit_Cell4.follow_datefld.text, FeedingType4.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter followDate")
//                return
//            }
            let indexPath5 = NSIndexPath(row: 0, section: 1)
            let visit_Cell5 = table1.cellForRow(at: indexPath5 as IndexPath)! as! DetailVisit2
            visit_Cell5.age_textfield.text = editDictionary["wellness_visitInfo_Age_Months"] as? String
        
//            guard let FeedingType5 = visit_Cell5.age_textfield.text, FeedingType5.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Age")
//                return
//            }
            let indexPath6 = NSIndexPath(row: 1, section: 1)
            let visit_Cell6 = table1.cellForRow(at: indexPath6 as IndexPath)! as! DetailVisit3
            visit_Cell6.temp_fld.text = editDictionary["wellness_visitInfo_Temperature"] as? String
        
//            guard let FeedingType6 = visit_Cell6.temp_fld.text, FeedingType6.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Temperature")
//                return
//            }
            let indexPath7 = NSIndexPath(row: 2, section: 1)
            let visit_Cell7 = table1.cellForRow(at: indexPath7 as IndexPath)! as! DetailVisit4
       // visit_Cell7.weight_fld.text = "\(String(describing: editDictionary["wellness_VisitInfo_weight_lbs"]!))"
        
        if (editDictionary["isWeight_kg"] as? Bool)! {
            //OtherVisitModel.visitInfo_weight_kg = Float(FeedingType7!)
            visit_Cell7.weight_fld.text = "\(String(describing: editDictionary["wellness_VisitInfo_weight_kg"]!))"
            visit_Cell7.weightunit.text = "kgs"
        }else{
            //OtherVisitModel.visitInfo_weight_lbs = Float(FeedingType7!)
            visit_Cell7.weight_fld.text = "\(String(describing: editDictionary["wellness_VisitInfo_weight_lbs"]!))"
            visit_Cell7.weightunit.text = "lbs"
        }
        
//            guard let FeedingType7 = visit_Cell7.weight_fld.text, FeedingType7.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Weight")
//                return
//            }
            let indexPath8 = NSIndexPath(row: 3, section: 1)
            let visit_Cell8 = table1.cellForRow(at: indexPath8 as IndexPath)! as! DetailVisit5
        visit_Cell8.hr_fld.text = editDictionary["wellness_visitInfo_HR"] as? String
        
//            guard let FeedingType8 = visit_Cell8.hr_fld.text, FeedingType8.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter HR")
//                return
//            }
            let indexPath9 = NSIndexPath(row: 4, section: 1)
            let visit_Cell9 = table1.cellForRow(at: indexPath9 as IndexPath)! as! DetailVisit6
           visit_Cell9.rr_fld.text = editDictionary["wellness_visitInfo_RR"] as? String
        
//            guard let FeedingType9 = visit_Cell9.rr_fld.text, FeedingType9.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter RR")
//                return
//            }
            let indexPath10 = NSIndexPath(row: 5, section: 1)
            let visit_Cell10 = table1.cellForRow(at: indexPath10 as IndexPath)! as! DetailVisit7
           visit_Cell10.po_fld.text = editDictionary["wellness_visitInfo_PO"] as? String
        
//            guard let FeedingType10 = visit_Cell10.po_fld.text, FeedingType10.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter PO")
//                return
//            }
        let indexPath11 = NSIndexPath(row: 6, section: 1)
        let visit_Cell11 = table1.cellForRow(at: indexPath11 as IndexPath)! as! DetailVisit8
        visit_Cell11.bp_fld.text = editDictionary["wellness_VisitInfo_BP"] as? String
        
//        var VisitDict = WellnessVisit()
//
//        VisitDict.baby_id = editDictionary["baby_id"] as! Int64
//        VisitDict.isWeight_kg = editDictionary["isWeight_kg"] as! Bool
//        //VisitDict.wellness_VisitInfo_BP = editDictionary["wellness_VisitInfo_BP"] as? String
//        VisitDict.wellness_VisitInfo_weight_kg = editDictionary["wellness_VisitInfo_weight_kg"] as! Float
//        VisitDict.wellness_VisitInfo_weight_lbs = editDictionary["wellness_VisitInfo_weight_lbs"] as! Float
        
        
//        editDictionary["ActivityType"] = "Wellness Visit"
//        editDictionary["TimeStamp"] = editDictionary.wellness_id
    }
    
    
    
    
    func getWellnessVisitData() {
        
        self.arrWellnessVisit = DatabaseHelper.shareInstance.getVisitData()
        table.reloadData()
        
        if arrWellnessVisit.count == 0 {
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
        self.scroll.setContentOffset(CGPoint(x: 0, y: 0), animated: true)

        if isEditWellnessVisit {
            self.EditWellnessTable()
        }else{
            self.SaveWellnessTable()
            
        }
        
        
    }

    func SaveWellnessTable() {
        
        let indexPath = NSIndexPath(row: 0, section: 0)

        let visitCell = table1.cellForRow(at: indexPath as IndexPath)! as! VisitCell1

        guard visitCell.uploadImage.image != nil  else{
            self.showSnackBarAlert(messageStr: "Please Take a picture of the baby during the visit")
            return
        }
        guard let FeedingType = visitCell.pediatrician_name.text, FeedingType.trimmingCharacters(in: .whitespaces).count > 0  else {

            self.showSnackBarAlert(messageStr: "Please enter Pediatrician Name")
            return
        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let visit_Cell1 = table1.cellForRow(at: indexPath1 as IndexPath)! as! VisitCell2
        guard let FeedingType1 = visit_Cell1.reasonvisit_fld.text, FeedingType1.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter reason for Visit")
            return
        }

        let colorPath1 = NSIndexPath(row: 2, section: 0)
        let color_Cell2 = table1.cellForRow(at: colorPath1 as IndexPath)! as! VisitCell3
        guard let FeedingType11 = color_Cell2.text_Note.text, FeedingType1.trimmingCharacters(in: .whitespaces).count > 0  else {

            self.showSnackBarAlert(messageStr: "Please select Note")
            return
        }

        let indexPath2 = NSIndexPath(row: 3, section: 0)
        let visit_Cell2 = table1.cellForRow(at: indexPath2 as IndexPath)! as! VisitCell4
        guard let FeedingType2 = visit_Cell2.datetxt_field.text, FeedingType2.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter visit date")
            return
        }
        let indexPath3 = NSIndexPath(row: 4, section: 0)
        let visit_Cell3 = table1.cellForRow(at: indexPath3 as IndexPath)! as! VisitCell5
        guard let FeedingType3 = visit_Cell3.timepick_fld.text, FeedingType3.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter visit time")
            return
        }
            let indexPath4 = NSIndexPath(row: 5, section: 0)
            let visit_Cell4 = table1.cellForRow(at: indexPath4 as IndexPath)! as! DetailVisit1
            let FeedingType4 = visit_Cell4.follow_datefld.text
//            guard let FeedingType4 = visit_Cell4.follow_datefld.text, FeedingType4.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter followDate")
//                return
//            }
            let indexPath5 = NSIndexPath(row: 0, section: 1)
            let visit_Cell5 = table1.cellForRow(at: indexPath5 as IndexPath)! as! DetailVisit2
            let FeedingType5 = visit_Cell5.age_textfield.text
        
//            guard let FeedingType5 = visit_Cell5.age_textfield.text, FeedingType5.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Age")
//                return
//            }
            let indexPath6 = NSIndexPath(row: 1, section: 1)
            let visit_Cell6 = table1.cellForRow(at: indexPath6 as IndexPath)! as! DetailVisit3
            let FeedingType6 = visit_Cell6.temp_fld.text
        
//            guard let FeedingType6 = visit_Cell6.temp_fld.text, FeedingType6.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Temperature")
//                return
//            }
            let indexPath7 = NSIndexPath(row: 2, section: 1)
            let visit_Cell7 = table1.cellForRow(at: indexPath7 as IndexPath)! as! DetailVisit4
            let FeedingType7 = visit_Cell7.weight_fld.text
        
//            guard let FeedingType7 = visit_Cell7.weight_fld.text, FeedingType7.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Weight")
//                return
//            }
            let indexPath8 = NSIndexPath(row: 3, section: 1)
            let visit_Cell8 = table1.cellForRow(at: indexPath8 as IndexPath)! as! DetailVisit5
            let FeedingType8 = visit_Cell8.hr_fld.text
        
//            guard let FeedingType8 = visit_Cell8.hr_fld.text, FeedingType8.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter HR")
//                return
//            }
            let indexPath9 = NSIndexPath(row: 4, section: 1)
            let visit_Cell9 = table1.cellForRow(at: indexPath9 as IndexPath)! as! DetailVisit6
            let FeedingType9 = visit_Cell9.rr_fld.text
        
//            guard let FeedingType9 = visit_Cell9.rr_fld.text, FeedingType9.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter RR")
//                return
//            }
            let indexPath10 = NSIndexPath(row: 5, section: 1)
            let visit_Cell10 = table1.cellForRow(at: indexPath10 as IndexPath)! as! DetailVisit7
            let FeedingType10 = visit_Cell10.po_fld.text
        
//            guard let FeedingType10 = visit_Cell10.po_fld.text, FeedingType10.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter PO")
//                return
//            }
        let indexPath11 = NSIndexPath(row: 6, section: 1)
        let visit_Cell11 = table1.cellForRow(at: indexPath11 as IndexPath)! as! DetailVisit8
        let FeedingType12 = visit_Cell11.bp_fld.text
        
//        guard let FeedingType12 = visit_Cell11.bp_fld.text, FeedingType11.trimmingCharacters(in: .whitespaces).count > 0  else {
//            self.showSnackBarAlert(messageStr: "Please enter BP")
//            return
//        }

        let WellnessModel = Wellness_VisitViewModel()
        WellnessModel.wellness_newVisit_Image = imagePathUrl?.absoluteString
        WellnessModel.wellness_newVisit_PediatricianName = FeedingType
        WellnessModel.wellness_newVisit_ReasonForVisit = FeedingType1
        WellnessModel.wellness_newVisit_Notes = FeedingType11
        WellnessModel.wellness_newVisit_Date = FeedingType2
            WellnessModel.wellness_newVisit_FollowUpVisitDate = FeedingType4
            WellnessModel.wellness_visitInfo_Age_Months = FeedingType5
            WellnessModel.wellness_visitInfo_Temperature = FeedingType6
           // WellnessModel.wellness_visitInfo_Weight = FeedingType7
        if self.isWeight_kg {
            WellnessModel.wellness_VisitInfo_weight_kg = Float(FeedingType7!)
        }else{
            WellnessModel.wellness_VisitInfo_weight_lbs = Float(FeedingType7!)
        }
        WellnessModel.isWeight_kg = self.isWeight_kg
            WellnessModel.wellness_visitInfo_HR = FeedingType8
            WellnessModel.wellness_visitInfo_RR = FeedingType9
            WellnessModel.wellness_visitInfo_PO = FeedingType10
            WellnessModel.wellness_VisitInfo_BP = FeedingType12
        WellnessModel.wellness_newvisit_time = FeedingType3
        WellnessModel.baby_id = _APP_MANAGER.selectedBabyid
        WellnessModel.wellness_id = Int64(Date().timeIntervalSince1970)
        WellnessModel.CreateVisitData()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            // your code here
            self.createNotification(dateString: FeedingType4!)
        }
        self.showSnackBarAlert(messageStr: "WELLNESS VISIT LOGGED SUCCESSFULLY")
        getWellnessVisitData()
        
        
        backview.isHidden = true
        bottomView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
        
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
    
//    func createNotification(dateString:String) {
//        //let dateString = "Thu, 22 Oct 2015 07:45:17 +0000"
//        let dateFormatter = DateFormatter()
//        dateFormatter.dateFormat = "MMM dd,yyyy"
//
//        dateFormatter.locale = Locale.init(identifier: "en_GB")
//
//        let dateObj = dateFormatter.date(from: dateString)
//
//        dateFormatter.dateFormat = "MM-dd-yyyy"
//       createLocalNotification(notificationTitle: "", date: dateObj!, isrepeat: false)
//    }
    
    func createLocalNotification(notificationTitle:String,date:Date,isrepeat:Bool)  {
//        let center = UNUserNotificationCenter.current()

        let content = UNMutableNotificationContent()
        content.title = "Wellness visit"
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
        
//        let notificationContent = UNMutableNotificationContent()
//
//            // Configure Notification Content
//            notificationContent.title = "Cocoacasts"
//            notificationContent.subtitle = "Local Notifications"
//            notificationContent.body = "In this tutorial, you learn how to schedule local notifications with the User Notifications framework."
//
//            // Add Trigger
//            let notificationTrigger = UNTimeIntervalNotificationTrigger(timeInterval: 5.0, repeats: false)
//
//            // Create Notification Request
//            let notificationRequest = UNNotificationRequest(identifier: "cocoacasts_local_notification", content: notificationContent, trigger: notificationTrigger)
//
//            // Add Request to User Notification Center
//            UNUserNotificationCenter.current().add(notificationRequest) { (error) in
//                if let error = error {
//                    print("Unable to Add Notification Request (\(error), \(error.localizedDescription))")
//                }
//            }
        }
    
    func EditWellnessTable() {
        
        
        let indexPath = NSIndexPath(row: 0, section: 0)

        let visitCell = table1.cellForRow(at: indexPath as IndexPath)! as! VisitCell1

        guard visitCell.uploadImage.image != nil  else{
            self.showSnackBarAlert(messageStr: "Please Take a picture of the baby during the visit")
            return
        }
        guard let FeedingType = visitCell.pediatrician_name.text, FeedingType.trimmingCharacters(in: .whitespaces).count > 0  else {

            self.showSnackBarAlert(messageStr: "Please enter Pediatrician Name")
            return
        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let visit_Cell1 = table1.cellForRow(at: indexPath1 as IndexPath)! as! VisitCell2
        guard let FeedingType1 = visit_Cell1.reasonvisit_fld.text, FeedingType1.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter reason for Visit")
            return
        }

        let colorPath1 = NSIndexPath(row: 2, section: 0)
        let color_Cell2 = table1.cellForRow(at: colorPath1 as IndexPath)! as! VisitCell3
        guard let FeedingType11 = color_Cell2.text_Note.text, FeedingType1.trimmingCharacters(in: .whitespaces).count > 0  else {

            self.showSnackBarAlert(messageStr: "Please select Note")
            return
        }

        let indexPath2 = NSIndexPath(row: 3, section: 0)
        let visit_Cell2 = table1.cellForRow(at: indexPath2 as IndexPath)! as! VisitCell4
        guard let FeedingType2 = visit_Cell2.datetxt_field.text, FeedingType2.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter visit date")
            return
        }
        let indexPath3 = NSIndexPath(row: 4, section: 0)
        let visit_Cell3 = table1.cellForRow(at: indexPath3 as IndexPath)! as! VisitCell5
        guard let FeedingType3 = visit_Cell3.timepick_fld.text, FeedingType3.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter visit time")
            return
        }
            let indexPath4 = NSIndexPath(row: 5, section: 0)
            let visit_Cell4 = table1.cellForRow(at: indexPath4 as IndexPath)! as! DetailVisit1
            let FeedingType4 = visit_Cell4.follow_datefld.text
//            guard let FeedingType4 = visit_Cell4.follow_datefld.text, FeedingType4.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter followDate")
//                return
//            }
            let indexPath5 = NSIndexPath(row: 0, section: 1)
            let visit_Cell5 = table1.cellForRow(at: indexPath5 as IndexPath)! as! DetailVisit2
            let FeedingType5 = visit_Cell5.age_textfield.text
        
//            guard let FeedingType5 = visit_Cell5.age_textfield.text, FeedingType5.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Age")
//                return
//            }
            let indexPath6 = NSIndexPath(row: 1, section: 1)
            let visit_Cell6 = table1.cellForRow(at: indexPath6 as IndexPath)! as! DetailVisit3
            let FeedingType6 = visit_Cell6.temp_fld.text
        
//            guard let FeedingType6 = visit_Cell6.temp_fld.text, FeedingType6.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Temperature")
//                return
//            }
            let indexPath7 = NSIndexPath(row: 2, section: 1)
            let visit_Cell7 = table1.cellForRow(at: indexPath7 as IndexPath)! as! DetailVisit4
            let FeedingType7 = visit_Cell7.weight_fld.text
        
//            guard let FeedingType7 = visit_Cell7.weight_fld.text, FeedingType7.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Weight")
//                return
//            }
            let indexPath8 = NSIndexPath(row: 3, section: 1)
            let visit_Cell8 = table1.cellForRow(at: indexPath8 as IndexPath)! as! DetailVisit5
            let FeedingType8 = visit_Cell8.hr_fld.text
        
//            guard let FeedingType8 = visit_Cell8.hr_fld.text, FeedingType8.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter HR")
//                return
//            }
            let indexPath9 = NSIndexPath(row: 4, section: 1)
            let visit_Cell9 = table1.cellForRow(at: indexPath9 as IndexPath)! as! DetailVisit6
            let FeedingType9 = visit_Cell9.rr_fld.text
        
//            guard let FeedingType9 = visit_Cell9.rr_fld.text, FeedingType9.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter RR")
//                return
//            }
            let indexPath10 = NSIndexPath(row: 5, section: 1)
            let visit_Cell10 = table1.cellForRow(at: indexPath10 as IndexPath)! as! DetailVisit7
            let FeedingType10 = visit_Cell10.po_fld.text
        
//            guard let FeedingType10 = visit_Cell10.po_fld.text, FeedingType10.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter PO")
//                return
//            }
        let indexPath11 = NSIndexPath(row: 6, section: 1)
        let visit_Cell11 = table1.cellForRow(at: indexPath11 as IndexPath)! as! DetailVisit8
        let FeedingType12 = visit_Cell11.bp_fld.text
        
//        guard let FeedingType12 = visit_Cell11.bp_fld.text, FeedingType11.trimmingCharacters(in: .whitespaces).count > 0  else {
//            self.showSnackBarAlert(messageStr: "Please enter BP")
//            return
//        }

        let WellnessModel = Wellness_VisitViewModel()
        WellnessModel.wellness_newVisit_Image = imagePathUrl?.absoluteString
        WellnessModel.wellness_newVisit_PediatricianName = FeedingType
        WellnessModel.wellness_newVisit_ReasonForVisit = FeedingType1
        WellnessModel.wellness_newVisit_Notes = FeedingType11
        WellnessModel.wellness_newVisit_Date = FeedingType2
            WellnessModel.wellness_newVisit_FollowUpVisitDate = FeedingType4
            WellnessModel.wellness_visitInfo_Age_Months = FeedingType5
            WellnessModel.wellness_visitInfo_Temperature = FeedingType6
            //WellnessModel.wellness_visitInfo_Weight = FeedingType7
        if self.isWeight_kg {
            WellnessModel.wellness_VisitInfo_weight_kg = Float(FeedingType7!)
        }else{
            WellnessModel.wellness_VisitInfo_weight_lbs = Float(FeedingType7!)
        }
            WellnessModel.isWeight_kg = self.isWeight_kg
            WellnessModel.wellness_visitInfo_HR = FeedingType8
            WellnessModel.wellness_visitInfo_RR = FeedingType9
            WellnessModel.wellness_visitInfo_PO = FeedingType10
            WellnessModel.wellness_VisitInfo_BP = FeedingType12
        WellnessModel.wellness_newvisit_time = FeedingType3
        
        if isEditFromTimeLine {
            let babyid = EditTimeLineDict["baby_id"] as? Int64
            let wellness_id = EditTimeLineDict["wellness_id"] as? Int64
            WellnessModel.baby_id = babyid
            WellnessModel.wellness_id = wellness_id
        }else{
            WellnessModel.baby_id = editVisitDict.baby_id
            WellnessModel.wellness_id = editVisitDict.wellness_id
        }
        
        WellnessModel.editWellnessInfo()
        
        self.showSnackBarAlert(messageStr: "WELLNESS VISIT UPDATED SUCCESSFULLY")
        isEditWellnessVisit = false
        getWellnessVisitData()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            // your code here
            self.createNotification(dateString: FeedingType4!)
        }
        
        backview.isHidden = true
        bottomView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }

    }

    func numberOfSections(in tableView: UITableView) -> Int {
        
         if tableView == table1 {
            
               return sections.count


        }
        
        return 1
    }
    

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        if tableView == table {
            
            return arrWellnessVisit.count

        }
        else if tableView == table1 {
            
            if section == 0 {
               return 6
            }
            else if section == 1 {
                return 7

            }
        }
        
        return 2
        
    }

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        
         if tableView == table1 {
            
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
        
        
        if tableView == table {
            
            //let cell = tableView.dequeueReusableCell(withIdentifier: "cell1")
            
            let cell3 = tableView.dequeueReusableCell(withIdentifier: "cell1", for: indexPath) as! cell1
            
            let wellnessVisitDict = arrWellnessVisit[indexPath.row]
            
            if wellnessVisitDict.wellness_newVisit_FollowUpVisitDate != ""  {
                cell3.follow_datefld.isHidden = false
                let followupDate = "Follow-up Visit: \(String(describing: wellnessVisitDict.wellness_newVisit_FollowUpVisitDate!))"
                cell3.follow_datefld.setTitle(followupDate, for: .normal)
            }else{
                cell3.follow_datefld.isHidden = true
            }
            
            cell3.pediatrician_name.text = wellnessVisitDict.wellness_newVisit_PediatricianName
            let visitDate = "Visited on: \(String(describing: wellnessVisitDict.wellness_newVisit_Date!)) \(String(describing: wellnessVisitDict.wellness_visitInfo_time!))"
            cell3.datetxt_field.text = visitDate
                
            return cell3
                
            
//            if indexPath.row == 0 {
//                let cell3 = tableView.dequeueReusableCell(withIdentifier: "cell1", for: indexPath) as! cell1
//
//                return cell3
//
//            }
//            else if indexPath.row == 1 {
//                let cell4 = tableView.dequeueReusableCell(withIdentifier: "cell2", for: indexPath) as! cell2
//
//                return cell4
//
//            }
            


        }
        
        else if tableView == table1 {
            
            
            if indexPath.section == 0 {
                
                if indexPath.row == 0 {
                    let cell1 = tableView.dequeueReusableCell(withIdentifier: "VisitCell1", for: indexPath) as! VisitCell1
                    cell1.uploadBtn.addTarget(self, action: #selector(OpenGallery), for: .touchUpInside)
                    cell1.pediatrician_name.text = ""
                    cell1.uploadImage.image = nil
                    cell1.uploadBtn.backgroundColor = UIColor.lightGray
                    cell1.uploadBtn.setImage(UIImage(named: "camera-1"), for: .normal)
                    cell1.uploadBtn.isHidden = false
                    return cell1

                }
                else if indexPath.row == 1 {
                    let cell2 = tableView.dequeueReusableCell(withIdentifier: "VisitCell2", for: indexPath) as! VisitCell2
                    cell2.reasonvisit_fld.text = ""
                    return cell2

                }
                else if indexPath.row == 2 {
                    let cell5 = tableView.dequeueReusableCell(withIdentifier: "VisitCell3", for: indexPath) as! VisitCell3
                    cell5.text_Note.text = ""
                    return cell5

                }
                else if indexPath.row == 3 {
                    let cell6 = tableView.dequeueReusableCell(withIdentifier: "VisitCell4", for: indexPath) as! VisitCell4
                    let formatter = DateFormatter()
                    formatter.dateFormat = "MMMM dd, yyyy"
            //        formatter.dateStyle = .medium
            //        formatter.timeStyle = .none
                    cell6.datetxt_field.text = formatter.string(from: NSDate() as Date)
                    //cell6.datetxt_field.text = ""
                    return cell6

                }
                else if indexPath.row == 4 {
                    let cell7 = tableView.dequeueReusableCell(withIdentifier: "VisitCell5", for: indexPath) as! VisitCell5
                    let Timeformatter = DateFormatter()
                    Timeformatter.dateFormat = "hh:mm a"
                    cell7.timepick_fld.text = Timeformatter.string(from: NSDate() as Date)
                    //cell7.timepick_fld.text = ""
                    return cell7

                }
                else if indexPath.row == 5 {
                    let cell8 = tableView.dequeueReusableCell(withIdentifier: "DetailVisit1", for: indexPath) as! DetailVisit1
                    let formatter = DateFormatter()
                    formatter.dateFormat = "MMMM dd, yyyy"
            //        formatter.dateStyle = .medium
            //        formatter.timeStyle = .none
                    cell8.follow_datefld.text = formatter.string(from: NSDate() as Date)
                    //cell8.follow_datefld.text = ""
                    return cell8

                }

                
            }
        
           else if indexPath.section == 1 {
                
                if indexPath.row == 0 {
                   let cell9 = tableView.dequeueReusableCell(withIdentifier: "DetailVisit2", for: indexPath) as! DetailVisit2
                    let babyBirthdate = UserDefaults.standard.value(forKey: _savedbayBirthdate)
                    
                    cell9.age_textfield.text = "\(calcAge(birthday: babyBirthdate as! String).0) Year ,\(calcAge(birthday: babyBirthdate as! String).1) Month, \(calcAge(birthday: babyBirthdate as! String).2) Days "
                    cell9.age_textfield.isUserInteractionEnabled = false
                   return cell9

               }
               else if indexPath.row == 1 {
                   let cell10 = tableView.dequeueReusableCell(withIdentifier: "DetailVisit3", for: indexPath) as! DetailVisit3
                cell10.temp_fld.text = ""
                cell10.tempBtn.addTarget(self, action: #selector(openWeightSheet1), for: .touchUpInside)

                   return cell10

               }
               else if indexPath.row == 2 {
                   let cell11 = tableView.dequeueReusableCell(withIdentifier: "DetailVisit4", for: indexPath) as! DetailVisit4
                cell11.weight_fld.text = ""
                cell11.addWeightBtn.addTarget(self, action: #selector(openWeightSheet), for: .touchUpInside)
                   return cell11

               }
               else if indexPath.row == 3 {
                   let cell12 = tableView.dequeueReusableCell(withIdentifier: "DetailVisit5", for: indexPath) as! DetailVisit5
                cell12.hr_fld.text = ""
                   return cell12

               }
               else if indexPath.row == 4 {
                   let cell13 = tableView.dequeueReusableCell(withIdentifier: "DetailVisit6", for: indexPath) as! DetailVisit6
                cell13.rr_fld.text = ""
                   return cell13

               }
               else if indexPath.row == 5 {
                   let cell14 = tableView.dequeueReusableCell(withIdentifier: "DetailVisit7", for: indexPath) as! DetailVisit7
                cell14.po_fld.text = ""
                   return cell14

               }
               else if indexPath.row == 6 {
                   let cell15 = tableView.dequeueReusableCell(withIdentifier: "DetailVisit8", for: indexPath) as! DetailVisit8
                cell15.bp_fld.text = ""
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
        if tableView == table {
        let VC = storyBoard.instantiateViewController(withIdentifier: "HealthDetailVC") as! HealthDetailVC
            VC.delegate = self
            VC.wellnessDetailDict = arrWellnessVisit[indexPath.row]
        self.navigationController?.pushViewController (VC, animated: true)
        }
        else {
            print("error")
        }

    }
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        if tableView == table1{
            return "Details"

        }
        return "Details"
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        
        if tableView == table {
            
//            if indexPath.row == 0 {
//                return 111
//            }
//            else if indexPath.row == 1 {
//                return 90
//            }
            
            if arrWellnessVisit[indexPath.row].wellness_newVisit_FollowUpVisitDate != "" {
                return 111
            }
            return 90
        }
        else if tableView == table1 {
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
        bottomView.isHidden = true
        backview.isHidden = false
        let popOverVC = UIStoryboard(name: "Health", bundle: nil).instantiateViewController(withIdentifier: "WellnessPickerVC") as! WellnessPickerVC
        self.addChild(popOverVC)
        popOverVC.view.frame = self.view.frame
        self.popupSheet.addSubview(popOverVC.view)
        popOverVC.didMove(toParent: self)
popOverVC.delegate = self


    }
    @objc func openWeightSheet1() {
        
        popupSheet.isHidden = false
        bottomView.isHidden = true
        backview.isHidden = false
        let popOverVC = UIStoryboard(name: "Health", bundle: nil).instantiateViewController(withIdentifier: "temperaturePickerVC") as! temperaturePickerVC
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
            
            let cell = table1.cellForRow(at: NSIndexPath(row: 0, section: 0) as IndexPath) as! VisitCell1
            cell.uploadBtn.backgroundColor = UIColor.clear
            cell.uploadBtn.setImage(nil, for: .normal)

             cell.uploadImage.image = userPickedImage
             cell.uploadBtn.isHidden = false
            
        }
        picker.dismiss(animated: true, completion: nil)

    }
    

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {

        imagePicker.dismiss(animated: true, completion: nil)

    }

    @IBAction func cross_Action(_ sender: Any) {
        if arrWellnessVisit.count == 0 {
        self.scroll.setContentOffset(CGPoint(x: 0, y: 0), animated: true)
        backview.isHidden = true
        bottomView.isHidden =  true
        self.tabBarController?.tabBar.isHidden = false
        table.reloadData()
            self.empty_view.isHidden = false
        if isEditWellnessVisit {
            
            let VC = self.storyboard!.instantiateViewController(withIdentifier: "HealthDetailVC") as! HealthDetailVC
                VC.delegate = self
                VC.wellnessDetailDict = editVisitDict
            self.navigationController?.pushViewController (VC, animated: false)
        }
        }
        else {
            self.scroll.setContentOffset(CGPoint(x: 0, y: 0), animated: true)
            backview.isHidden = true
            bottomView.isHidden =  true
            self.tabBarController?.tabBar.isHidden = false
            table.reloadData()
                self.empty_view.isHidden = true
            if isEditWellnessVisit {
                
                let VC = self.storyboard!.instantiateViewController(withIdentifier: "HealthDetailVC") as! HealthDetailVC
                    VC.delegate = self
                    VC.wellnessDetailDict = editVisitDict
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
    
    @IBAction func add_New(_ sender: Any) {
        isEditWellnessVisit = false
        if isEditWellnessVisit {

            self.editVisitLable.text = "Edit Wellness visit"
                
                let indexpathForInformationCell1 = NSIndexPath(row: 2, section: 1)
                let passInformationCell =  table1.cellForRow(at: indexpathForInformationCell1 as IndexPath)! as! DetailVisit4
                if self.isWeight_kg {
                    passInformationCell.weightunit.text = "kgs"
                }else{
                    passInformationCell.weightunit.text = "lbs"
                }
            let indexpathForInformationCell2 = NSIndexPath(row: 1, section: 1)
            let passInformationCell1 =  table1.cellForRow(at: indexpathForInformationCell2 as IndexPath)! as! DetailVisit3
            
        if self.isTemp_C {
            passInformationCell1.tempunitLabel.text = "°C"
        }
        else{
            passInformationCell1.tempunitLabel.text = "°F"
        }


        }else{
            table1.reloadData()
            self.editVisitLable.text = "Add Wellness visit"
            let indexPath6 = NSIndexPath(row: 1, section: 1)
            let visit_Cell6 = table1.cellForRow(at: indexPath6 as IndexPath)! as! DetailVisit3
            visit_Cell6.tempunitLabel.text = ""
            let indexPath7 = NSIndexPath(row: 2, section: 1)
            let visit_Cell7 = table1.cellForRow(at: indexPath7 as IndexPath)! as! DetailVisit4
            visit_Cell7.weightunit.text = ""

            
        }

        self.empty_view.isHidden = true
        bottomView.isHidden = false

        backview.isHidden = false
        self.tabBarController?.tabBar.isHidden = true

    }

    func forpopupEditLayout()  {
        
        if isEditWellnessVisit {
//            isEditWellnessVisit = false
            self.editVisitLable.text = "Edit Wellness visit"
                
                let indexpathForInformationCell1 = NSIndexPath(row: 2, section: 1)
                let passInformationCell =  table1.cellForRow(at: indexpathForInformationCell1 as IndexPath)! as! DetailVisit4
                if self.isWeight_kg {
                    passInformationCell.weightunit.text = "kgs"
                }else{
                    passInformationCell.weightunit.text = "lbs"
                }
            let indexpathForInformationCell2 = NSIndexPath(row: 1, section: 1)
            let passInformationCell1 =  table1.cellForRow(at: indexpathForInformationCell2 as IndexPath)! as! DetailVisit3
            
        if self.isTemp_C {
            passInformationCell1.tempunitLabel.text = "°C"
        }
        else{
            passInformationCell1.tempunitLabel.text = "°F"
        }


        }else{
            table1.reloadData()
            self.editVisitLable.text = "Add Wellness visit"
            let indexPath6 = NSIndexPath(row: 1, section: 1)
            let visit_Cell6 = table1.cellForRow(at: indexPath6 as IndexPath)! as! DetailVisit3
            visit_Cell6.tempunitLabel.text = ""
            let indexPath7 = NSIndexPath(row: 2, section: 1)
            let visit_Cell7 = table1.cellForRow(at: indexPath7 as IndexPath)! as! DetailVisit4
            visit_Cell7.weightunit.text = ""

            
        }

        self.empty_view.isHidden = true
        bottomView.isHidden = false

        backview.isHidden = false
        self.tabBarController?.tabBar.isHidden = true

    }
    
    func sendVisitDataToFirstVC(detailVisitDict: WellnessVisit) {
        isEditWellnessVisit = true
        editVisitDict = detailVisitDict
        //add_New(self)
        forpopupEditLayout()
        setEditVisitLayout()
    }

    func setEditVisitLayout()  {
        
        print("editVisitDict-",editVisitDict)
        
        let indexPath = NSIndexPath(row: 0, section: 0)

        let visitCell = table1.cellForRow(at: indexPath as IndexPath) as! VisitCell1
        imagePathUrl = URL(string: editVisitDict.wellness_newVisit_Image!)
        visitCell.uploadImage.kf.setImage(with: imagePathUrl!)
        
        visitCell.uploadBtn.backgroundColor = UIColor.clear
        visitCell.uploadBtn.setImage(nil, for: .normal)
        visitCell.uploadBtn.isHidden = false
        
        
//        guard visitCell.uploadImage.image != nil  else{
//            self.showSnackBarAlert(messageStr: "Please Take a picture of the baby during the visit")
//            return
//        }
        
        visitCell.pediatrician_name.text = editVisitDict.wellness_newVisit_PediatricianName
//        guard let FeedingType = visitCell.pediatrician_name.text, FeedingType.trimmingCharacters(in: .whitespaces).count > 0  else {
//
//            self.showSnackBarAlert(messageStr: "Please enter Pediatrician Name")
//            return
//        }
        
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let visit_Cell1 = table1.cellForRow(at: indexPath1 as IndexPath)! as! VisitCell2
        visit_Cell1.reasonvisit_fld.text = editVisitDict.wellness_newVisit_ReasonForVisit
        
//        guard let FeedingType1 = visit_Cell1.reasonvisit_fld.text, FeedingType1.trimmingCharacters(in: .whitespaces).count > 0  else {
//            self.showSnackBarAlert(messageStr: "Please enter reason Visit")
//            return
//        }

        let colorPath1 = NSIndexPath(row: 2, section: 0)
        let color_Cell2 = table1.cellForRow(at: colorPath1 as IndexPath)! as! VisitCell3
        color_Cell2.text_Note.text = editVisitDict.wellness_newVisit_Notes
        
//        guard let FeedingType11 = color_Cell2.text_Note.text, FeedingType1.trimmingCharacters(in: .whitespaces).count > 0  else {
//
//            self.showSnackBarAlert(messageStr: "Please select Note")
//            return
//        }

        let indexPath2 = NSIndexPath(row: 3, section: 0)
        let visit_Cell2 = table1.cellForRow(at: indexPath2 as IndexPath)! as! VisitCell4
        visit_Cell2.datetxt_field.text = editVisitDict.wellness_newVisit_Date
        
//        guard let FeedingType2 = visit_Cell2.datetxt_field.text, FeedingType2.trimmingCharacters(in: .whitespaces).count > 0  else {
//            self.showSnackBarAlert(messageStr: "Please enter visit date")
//            return
//        }
        
        let indexPath3 = NSIndexPath(row: 4, section: 0)
        let visit_Cell3 = table1.cellForRow(at: indexPath3 as IndexPath)! as! VisitCell5
        visit_Cell3.timepick_fld.text = editVisitDict.wellness_visitInfo_time
        
//        guard let FeedingType3 = visit_Cell3.timepick_fld.text, FeedingType3.trimmingCharacters(in: .whitespaces).count > 0  else {
//            self.showSnackBarAlert(messageStr: "Please enter visit time")
//            return
//        }
            let indexPath4 = NSIndexPath(row: 5, section: 0)
            let visit_Cell4 = table1.cellForRow(at: indexPath4 as IndexPath)! as! DetailVisit1
        visit_Cell4.follow_datefld.text = editVisitDict.wellness_newVisit_FollowUpVisitDate
        
//            guard let FeedingType4 = visit_Cell4.follow_datefld.text, FeedingType4.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter followDate")
//                return
//            }
            let indexPath5 = NSIndexPath(row: 0, section: 1)
            let visit_Cell5 = table1.cellForRow(at: indexPath5 as IndexPath)! as! DetailVisit2
            visit_Cell5.age_textfield.text = editVisitDict.wellness_visitInfo_Age_Months
        
//            guard let FeedingType5 = visit_Cell5.age_textfield.text, FeedingType5.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Age")
//                return
//            }
            let indexPath6 = NSIndexPath(row: 1, section: 1)
            let visit_Cell6 = table1.cellForRow(at: indexPath6 as IndexPath)! as! DetailVisit3
            visit_Cell6.temp_fld.text = editVisitDict.wellness_visitInfo_Temperature
        
//            guard let FeedingType6 = visit_Cell6.temp_fld.text, FeedingType6.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Temperature")
//                return
//            }
            let indexPath7 = NSIndexPath(row: 2, section: 1)
            let visit_Cell7 = table1.cellForRow(at: indexPath7 as IndexPath)! as! DetailVisit4
            //visit_Cell7.weight_fld.text = editVisitDict.wellness_visitInfo_Weight
        if editVisitDict.isWeight_kg {
            //OtherVisitModel.visitInfo_weight_kg = Float(FeedingType7!)
            visit_Cell7.weight_fld.text = "\(editVisitDict.wellness_VisitInfo_weight_kg)"
            visit_Cell7.weightunit.text = "kgs"
        }else{
            //OtherVisitModel.visitInfo_weight_lbs = Float(FeedingType7!)
            visit_Cell7.weight_fld.text = "\(editVisitDict.wellness_VisitInfo_weight_lbs)"
            visit_Cell7.weightunit.text = "lbs"
        }
        
//            guard let FeedingType7 = visit_Cell7.weight_fld.text, FeedingType7.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter Weight")
//                return
//            }
            let indexPath8 = NSIndexPath(row: 3, section: 1)
            let visit_Cell8 = table1.cellForRow(at: indexPath8 as IndexPath)! as! DetailVisit5
        visit_Cell8.hr_fld.text = editVisitDict.wellness_visitInfo_HR
        
//            guard let FeedingType8 = visit_Cell8.hr_fld.text, FeedingType8.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter HR")
//                return
//            }
            let indexPath9 = NSIndexPath(row: 4, section: 1)
            let visit_Cell9 = table1.cellForRow(at: indexPath9 as IndexPath)! as! DetailVisit6
           visit_Cell9.rr_fld.text = editVisitDict.wellness_visitInfo_RR
        
//            guard let FeedingType9 = visit_Cell9.rr_fld.text, FeedingType9.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter RR")
//                return
//            }
            let indexPath10 = NSIndexPath(row: 5, section: 1)
            let visit_Cell10 = table1.cellForRow(at: indexPath10 as IndexPath)! as! DetailVisit7
           visit_Cell10.po_fld.text = editVisitDict.wellness_visitInfo_PO
        
//            guard let FeedingType10 = visit_Cell10.po_fld.text, FeedingType10.trimmingCharacters(in: .whitespaces).count > 0  else {
//                self.showSnackBarAlert(messageStr: "Please enter PO")
//                return
//            }
        let indexPath11 = NSIndexPath(row: 6, section: 1)
        let visit_Cell11 = table1.cellForRow(at: indexPath11 as IndexPath)! as! DetailVisit8
        visit_Cell11.bp_fld.text = editVisitDict.wellness_VisitInfo_BP


    }
    func healthWeightData(health_weight: String, isWeight_kg: Bool) {
        
        if health_weight != "" {
            
            self.isWeight_kg = isWeight_kg
            let indexpathForInformationCell1 = NSIndexPath(row: 2, section: 1)
            let passInformationCell =  table1.cellForRow(at: indexpathForInformationCell1 as IndexPath)! as! DetailVisit4
            if self.isWeight_kg {
                passInformationCell.weightunit.text = "kgs"
            }else{
                passInformationCell.weightunit.text = "lbs"
            }

            passInformationCell.weight_fld.text = health_weight

            print(passInformationCell.weight_fld.text ?? "health_weight")
        }
        
        backview.isHidden = false
        popupSheet.isHidden = true
        bottomView.isHidden = false
    }
    func tempDelegate(temperature: String, isTemp_C: Bool) {
        
        if temperature != "" {
            self.isTemp_C = isTemp_C

            let indexpathForInformationCell1 = NSIndexPath(row: 1, section: 1)
            let passInformationCell =  table1.cellForRow(at: indexpathForInformationCell1 as IndexPath)! as! DetailVisit3
            
        if self.isTemp_C {
            //passInformationCell.tempunitLabel.text = "°C"
            passInformationCell.temp_fld.text = temperature + " °C"
        }
        else{
            //passInformationCell.tempunitLabel.text = "°F"
            passInformationCell.temp_fld.text = temperature + " °F"
        }

           // passInformationCell.temp_fld.text = temperature + passInformationCell.tempunitLabel.text!

            print(passInformationCell.temp_fld.text ?? "temperature")
        
        }
        backview.isHidden = false
        popupSheet.isHidden = true
        bottomView.isHidden = false

    }

    }


