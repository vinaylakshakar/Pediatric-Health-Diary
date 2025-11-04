//
//  InfoVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 03/02/21.
//

import UIKit
import AssetsLibrary
import AVKit
import AVFoundation
import Kingfisher

class InfoVC: UIViewController, UITableViewDelegate, UITableViewDataSource, UIImagePickerControllerDelegate & UINavigationControllerDelegate,UIPickerViewDelegate {
    
    let viewcontroller1 = ProfileVC()
    @IBOutlet weak var droptable: UITableView!
    @IBOutlet weak var dropView: UIView!
    @IBOutlet weak var back_Dropdown: UIButton!
//    @IBOutlet weak var datePickerBtn: UIDatePicker!
//    @IBOutlet weak var EventView: UIView!
//    @IBOutlet weak var sleep_View: UIView!
//    @IBOutlet weak var breastTableView: UITableView!
//    @IBOutlet weak var breastFeedView: UIView!
    let datePicker = UIDatePicker()
//    var arrayofAllActivities = [NSArray]()
    var viewcontroller = BottomNavVC()
    @IBOutlet weak var completeProfileConstraints: NSLayoutConstraint!
    @IBOutlet weak var completeProfileTopConstraints: NSLayoutConstraint!
    
    //@IBOutlet weak var newEvent: UIView!
    var ConsistancyArray = ["Type","Loose", "Firm", "Option 3"]
    var Typearray = ["Type","Source","Date","Time"]
    var Solidarray = ["Solid","Fruit","December 15 2020","6:15 PM"]
    let sections : [String: [String]] = [
      "Today": ["list1", "list2", "list3","list4", "list5", "list6"],
      "Yesterday": ["list1", "list2", "list3", "list4", "list5", "list6"]
    ]
    var ArrayEvent = ["Prenatal Photos!","Gender Reveal Celebration!", "Baby Shower!!", "Sip and See Party"]
    
    var tag = 0
    
    @IBOutlet weak var babyImageView: UIImageView!
    @IBOutlet weak var birthInfolbl: UILabel!
    @IBOutlet weak var babyNamelbl: UILabel!
    @IBOutlet weak var completeProfileBtnlbl: UILabel!
    
    @IBOutlet weak var drop: UIButton!
//    @IBOutlet weak var consistency_View: UIView!
//    @IBOutlet weak var diaperChageTable: UITableView!
//    @IBOutlet weak var diaperChange_View: UIView!
//    @IBOutlet weak var selectEventTable: UITableView!
//    @IBOutlet weak var selectEventView: UIView!
//    @IBOutlet weak var medicineTable: UITableView!
//    @IBOutlet weak var medicine_View: UIView!
//    @IBOutlet weak var vaccineTable: UITableView!
//    @IBOutlet weak var vaccineView: UIView!
//    @IBOutlet weak var WellnessTable: UITableView!
//    @IBOutlet weak var WellnessView: UIView!
//    @IBOutlet weak var sleepTable: UITableView!
//    @IBOutlet weak var pumpTable: UITableView!
//    @IBOutlet weak var pumpingView: UIView!
//    @IBOutlet weak var datePickerView: UIView!
//    @IBOutlet weak var feedingTable: UITableView!
//    @IBOutlet weak var feedingView: UIView!
//    @IBOutlet weak var backSheet: UIButton!
    @IBOutlet weak var vaccineBtn: UIButton!
    @IBOutlet weak var medicine: UIButton!
    @IBOutlet weak var birthBth: UIButton!
    @IBOutlet weak var Cross: UIButton!
    @IBOutlet weak var feverBtn: UIButton!
    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var backBtn: UIButton!
    @IBOutlet weak var table: UITableView!
//    @IBOutlet weak var DiaperTable: UITableView!
//    @IBOutlet weak var neweventTable: UITableView!
//    @IBOutlet weak var eventTable: UITableView!
//    @IBOutlet weak var diaper_View: UIView!
//    @IBOutlet weak var injury_visitView: UIView!
//    @IBOutlet weak var feverTable: UITableView!
//    var imagePicker = UIImagePickerController()
//    let datePicker1 = UIDatePicker()
//    @IBOutlet weak var Consistency_table: UITableView!
    @IBOutlet weak var addBtn: UIButton!
    
    var arrOnboarding = [Onboarding]()
    var arrayFeed = [Feeding]()
    var arrbreastFeed = [BreastFeeding]()
    var arrayPumping = [Pumping]()
    var arrayDiaper = [Diaper]()
    var arrSleep = [Sleep_Session]()
    var arrWellnessVisit = [WellnessVisit]()
    var arrOtherVisit = [OtherVisit]()
    var arrVaccination = [Vaccination]()
    var arrMedication = [Medication]()
    var arrEvent = [Event]()
    var arrHeight = [Growth_height]()
    var arrWeight = [Growth_weight]()
    var arrHead = [Growth_head]()
    
    var TimeLineArray = [NSDictionary]()
    var babyProfileDict = Onboarding()
//    var arrTimeLineSectionArray = [String]()
//    var arrayofArrayTimeLine = [NSArray]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        table.separatorColor = UIColor.clear
        //Consistency_table.separatorColor = UIColor.clear
//        consistency_View.isHidden = true
//        diaperChange_View.isHidden = true
//        injury_visitView.isHidden = true
//        WellnessView.isHidden = true
//        selectEventView.isHidden = true
//        newEvent.isHidden = true
//        EventView.isHidden = true
//        vaccineView.isHidden = true
//        medicine_View.isHidden = true
//        sleep_View.isHidden = true
//        diaper_View.isHidden = true
//        pumpingView.isHidden = true
//        datePickerView.isHidden = true
//        breastFeedView.isHidden = true
//        //feedingTable.isHidden = true
//        feedingView.isHidden = true
//        backSheet.isHidden = true
        backView.isHidden = true
        backBtn.isHidden = true
        droptable.isHidden = true
        back_Dropdown.isHidden = true
        dropView.isHidden = true
//        datePickerView.isHidden = true
        
        let nib = UINib(nibName: "TimeLineHeader", bundle: nil)
        table.register(nib, forHeaderFooterViewReuseIdentifier: "TimeLineHeader")
        //tableTopConstraints.constant = 70
        getOnboardingData(isReloadTable: true)
        self.babyAgeNotification()

    }
    
    override func viewWillAppear(_ animated: Bool) {
        getOnboardingData(isReloadTable: true)
        DispatchQueue.main.async {
            self.updateLayout()
            
        }
    }
    override func viewDidAppear(_ animated: Bool) {
        self.getAllActivities()
    }
    
    func updateLayout() {
        back_Dropdown.isHidden = true
        dropView.isHidden = true
        droptable.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
    }
    
    func getOnboardingData(isReloadTable:Bool) {
        
        let selectedBabyid = UserDefaults.standard.integer(forKey: _selectedBabyid)
        self.arrOnboarding = DatabaseHelper.shareInstance.getOnboardingData()
        if let indexValue = self.arrOnboarding.firstIndex(where: { $0.baby_id == selectedBabyid }){
            print("indexValue-",indexValue)
            babyProfileDict = arrOnboarding[indexValue]
            self.babyNamelbl.text = babyProfileDict.baby_name
            self.completeProfileBtnlbl.text = "Complete \(String(describing: babyProfileDict.baby_name!))'s profile"
            
            let babyBirthdate = babyProfileDict.birth_date
            _APP_MANAGER.saveBabyBirthDate(babyBirthdate ?? "-")
            self.birthInfolbl.text = "\(calcAge(birthday: babyBirthdate!).0) Year ,\(calcAge(birthday: babyBirthdate!).1) Month, \(calcAge(birthday: babyBirthdate!).2) Days old"
            //cell1.imageview_Event.image = getImageFromDir(imagePath!)
            if let imagePath = babyProfileDict.baby_profileImage{
                self.babyImageView.kf.setImage(with: URL(string: imagePath))
               
            }else{
                self.babyImageView.image = UIImage(named: "baby")!
            }
            
            if (babyProfileDict.baby_birthCertificateImage == nil) || (babyProfileDict.born_hospital == "") || (babyProfileDict.birth_mode == "") || (babyProfileDict.blood_type == "") || (babyProfileDict.baby_profileImage == nil) || (babyProfileDict.baby_footPrintImage == nil) || (babyProfileDict.baby_birthCertificateImage == nil){
                completeProfileConstraints.constant = 48
                completeProfileTopConstraints.constant = 20
            }else{
                completeProfileConstraints.constant = 0
                completeProfileTopConstraints.constant = 0
            }
            
            NotificationCenter.default.post(name: NSNotification.Name(rawValue: "updateGrowAndLearnVCData"), object:nil);
            let baby_id = babyProfileDict.baby_id
            _APP_MANAGER.setSelectedBabyid(babyid: baby_id)
            _APP_MANAGER.SaveBabyProfileForApp()
        }
        
        if isReloadTable {
            print("isReloadTable-",isReloadTable)
            droptable.reloadData()
        }
        
    }
    
    
    func babyAgeNotification(){
        let babyBirthdate = _APP_MANAGER.savedbayBirthdate
        
        let yearCount = calcAge(birthday: babyBirthdate ).0
        let monthCount = calcAge(birthday: babyBirthdate ).1
        var countValue:Int?
        countValue = 0
        var babyNotificationStr = ""
        
        if yearCount>=4 {
            countValue = 9
            babyNotificationStr = "baby is older than 4 year"
        }else if yearCount>=3{
            countValue = 8
            babyNotificationStr = "baby is older than 3 year"
        }else if yearCount>=2{
            countValue = 7
            babyNotificationStr = "baby is older than 2 year"
        }else if monthCount>=18{
            countValue = 6
            babyNotificationStr = "baby is older than 18 month"
        }else if monthCount>=12{
            countValue = 5
            babyNotificationStr = "baby is older than 12 month"
        }else if monthCount>=9{
            countValue = 4
            babyNotificationStr = "baby is older than 9 month"
        }else if monthCount>=6{
            countValue = 3
            babyNotificationStr = "baby is older than 6 month"
        }else if monthCount>=4{
            countValue = 2
            babyNotificationStr = "baby is older than 4 month"
        }else if monthCount>=2{
            countValue = 1
            babyNotificationStr = "baby is older than 2 month"
        }
            
        //singhlton class:
        if countValue! > 0 && _APP_MANAGER.isUserEnableNotification {
            NotificationControl.shared.scheduleNotification(notificationType: babyNotificationStr)
        }
       
    }

    
    
    func getAllActivities() {
        
        if TimeLineArray.count>0 {
            TimeLineArray.removeAll()
//            arrayofArrayTimeLine.removeAll()
//            arrTimeLineSectionArray.removeAll()
        }
        
        
        //1-For Feed-
        self.arrayFeed = DatabaseHelper.shareInstance.getFeedData()
        
        for Dict in self.arrayFeed {
            var feedDict = [String:Any]()
            feedDict["baby_id"] = Dict.baby_id
            feedDict["feeding_date"] = Dict.feeding_date
            feedDict["feeding_id"] = Dict.feeding_id
            feedDict["feeding_note"] = Dict.feeding_note
            feedDict["feeding_source"] = Dict.feeding_source
            feedDict["feeding_time"] = Dict.feeding_time
            feedDict["feeding_type"] = Dict.feeding_type
            feedDict["ActivityType"] = "Feed"
            feedDict["TimeStamp"] = Dict.feeding_id
            feedDict["ActivityDate"] = Dict.feeding_date
            TimeLineArray.append(feedDict as NSDictionary)
        }
        
        //2-For Breast Feed-
        self.arrbreastFeed = DatabaseHelper.shareInstance.getBreastFeedData()
        
        for Dict in self.arrbreastFeed {
            var BreastfeedDict = [String:Any]()
            BreastfeedDict["baby_id"] = Dict.baby_id
            BreastfeedDict["breastfeed_date"] = Dict.breastfeed_date
            BreastfeedDict["breastfeed_id"] = Dict.breastfeed_id
            BreastfeedDict["breastfeed_note"] = Dict.breastfeed_note
            BreastfeedDict["breastfeed_time"] = Dict.breastfeed_time
            BreastfeedDict["left_breast_time"] = Dict.left_breast_time
            BreastfeedDict["right_breast_time"] = Dict.right_breast_time
            BreastfeedDict["ActivityType"] = "Breast Feed"
            BreastfeedDict["TimeStamp"] = Dict.breastfeed_id
            BreastfeedDict["ActivityDate"] = Dict.breastfeed_date
            TimeLineArray.append(BreastfeedDict as NSDictionary)

        }
        
        //3-For Diaper Change-
        self.arrayDiaper = DatabaseHelper.shareInstance.getDiaperData()
        for Dict in self.arrayDiaper {
            var DiaperChangeDict = [String:Any]()
            DiaperChangeDict["baby_id"] = Dict.baby_id
            DiaperChangeDict["diaper_color"] = Dict.diaper_color
            DiaperChangeDict["diaper_consistency"] = Dict.diaper_consistency
            DiaperChangeDict["diaper_date"] = Dict.diaper_date
            DiaperChangeDict["diaper_id"] = Dict.diaper_id
            DiaperChangeDict["diaper_time"] = Dict.diaper_time
            DiaperChangeDict["diaper_type"] = Dict.diaper_type
            DiaperChangeDict["ActivityType"] = "Diaper Change"
            DiaperChangeDict["TimeStamp"] = Dict.diaper_id
            DiaperChangeDict["ActivityDate"] = Dict.diaper_date
            TimeLineArray.append(DiaperChangeDict as NSDictionary)
          
        }
        
        //4-For Sleep-
        self.arrSleep = DatabaseHelper.shareInstance.getSleepData()
        for Dict in self.arrSleep {
            var SleepDict = [String:Any]()
            SleepDict["baby_id"] = Dict.baby_id
            SleepDict["sleep_date"] = Dict.sleep_date
            SleepDict["sleep_end_time"] = Dict.sleep_end_time
            SleepDict["sleep_id"] = Dict.sleep_id
            SleepDict["sleep_position"] = Dict.sleep_position
            SleepDict["sleep_start_time"] = Dict.sleep_start_time
            SleepDict["ActivityType"] = "Sleep"
            SleepDict["TimeStamp"] = Dict.sleep_id
            SleepDict["ActivityDate"] = Dict.sleep_date
            TimeLineArray.append(SleepDict as NSDictionary)
            
        }
        
        //5-For Pumping-
        self.arrayPumping = DatabaseHelper.shareInstance.getPumpingData()
        for Dict in self.arrayPumping {
            var PumpingDict = [String:Any]()
            PumpingDict["baby_id"] = Dict.baby_id
            PumpingDict["pumping_date"] = Dict.pumping_date
            PumpingDict["pumping_id"] = Dict.pumping_id
            PumpingDict["pumping_left"] = Dict.pumping_left
            PumpingDict["pumping_note"] = Dict.pumping_note
            PumpingDict["pumping_right"] = Dict.pumping_right
            PumpingDict["pumping_time"] = Dict.pumping_time
            PumpingDict["ActivityType"] = "Pumping"
            PumpingDict["TimeStamp"] = Dict.pumping_id
            PumpingDict["ActivityDate"] = Dict.pumping_date
            TimeLineArray.append(PumpingDict as NSDictionary)
        }
        
        //7-For Illness/Injury Visit-
        self.arrOtherVisit = DatabaseHelper.shareInstance.getOtherVisitData()
        for Dict in self.arrOtherVisit {
            var OtherVisitDict = [String:Any]()
            OtherVisitDict["baby_id"] = Dict.baby_id
            OtherVisitDict["visitInfo_id"] = Dict.visitInfo_id
            OtherVisitDict["isWeight_kg"] = Dict.isWeight_kg
            //OtherVisitDict["newVisit_Image"] = ""
            OtherVisitDict["visitInfo_BP"] = Dict.visitInfo_BP
            OtherVisitDict["visitInfo_HR"] = Dict.visitInfo_HR
            OtherVisitDict["visitInfo_Notes"] = Dict.visitInfo_Notes
            OtherVisitDict["visitInfo_PO"] = Dict.visitInfo_PO

            OtherVisitDict["visitInfo_PediatricianName"] = Dict.visitInfo_PediatricianName
            OtherVisitDict["visitInfo_RR"] = Dict.visitInfo_RR
            OtherVisitDict["visitInfo_Temperature"] = Dict.visitInfo_Temperature
            OtherVisitDict["visitInfo_age_Months"] = Dict.visitInfo_age_Months
            OtherVisitDict["visitInfo_followup_Date"] = Dict.visitInfo_followup_Date
            
            OtherVisitDict["visitInfo_reason_for_Visit"] = Dict.visitInfo_reason_for_Visit

            OtherVisitDict["visitInfo_visit_Date"] = Dict.visitInfo_visit_Date
            OtherVisitDict["visitInfo_visit_Time"] = Dict.visitInfo_visit_Time
            OtherVisitDict["visitInfo_weight_kg"] = Dict.visitInfo_weight_kg
            OtherVisitDict["visitInfo_weight_lbs"] = Dict.visitInfo_weight_lbs

            OtherVisitDict["ActivityType"] = "Illness/Injury Visit"
            OtherVisitDict["TimeStamp"] = Dict.visitInfo_id
            OtherVisitDict["ActivityDate"] = Dict.visitInfo_visit_Date

            OtherVisitDict["newVisit_Image"] = ""
//            if let visitImage = Dict.newVisit_Image{
//                OtherVisitDict["newVisit_Image"] = "\(visitImage)"
//            }
            TimeLineArray.append(OtherVisitDict as NSDictionary)
        }
        
        //6-For Wellness Visit-
        self.arrWellnessVisit = DatabaseHelper.shareInstance.getVisitData()
        for Dict in self.arrWellnessVisit {
            var wellness_VisitDict = [String:Any]()
            wellness_VisitDict["baby_id"] = Dict.baby_id
            wellness_VisitDict["wellness_id"] = Dict.wellness_id
            wellness_VisitDict["isWeight_kg"] = Dict.isWeight_kg
            wellness_VisitDict["wellness_VisitInfo_BP"] = Dict.wellness_VisitInfo_BP
            wellness_VisitDict["wellness_VisitInfo_weight_kg"] = Dict.wellness_VisitInfo_weight_kg
            wellness_VisitDict["wellness_VisitInfo_weight_lbs"] = Dict.wellness_VisitInfo_weight_lbs
            wellness_VisitDict["wellness_newVisit_Date"] = Dict.wellness_newVisit_Date
            wellness_VisitDict["wellness_newVisit_FollowUpVisitDate"] = Dict.wellness_newVisit_FollowUpVisitDate
            
            wellness_VisitDict["wellness_newVisit_Image"] = Dict.wellness_newVisit_Image
            wellness_VisitDict["wellness_newVisit_Notes"] = Dict.wellness_newVisit_Notes
            wellness_VisitDict["wellness_newVisit_PediatricianName"] = Dict.wellness_newVisit_PediatricianName
            wellness_VisitDict["wellness_newVisit_ReasonForVisit"] = Dict.wellness_newVisit_ReasonForVisit
            wellness_VisitDict["wellness_visitInfo_Age_Months"] = Dict.wellness_visitInfo_Age_Months
            wellness_VisitDict["wellness_visitInfo_HR"] = Dict.wellness_visitInfo_HR
            wellness_VisitDict["wellness_visitInfo_PO"] = Dict.wellness_visitInfo_PO
            
            wellness_VisitDict["wellness_visitInfo_RR"] = Dict.wellness_visitInfo_RR
            wellness_VisitDict["wellness_visitInfo_Temperature"] = Dict.wellness_visitInfo_Temperature
            wellness_VisitDict["wellness_visitInfo_time"] = Dict.wellness_visitInfo_time
            
            wellness_VisitDict["ActivityType"] = "Wellness Visit"
            wellness_VisitDict["TimeStamp"] = Dict.wellness_id
            wellness_VisitDict["ActivityDate"] = Dict.wellness_newVisit_Date
            TimeLineArray.append(wellness_VisitDict as NSDictionary)
        }
        
        
        
        //8-For Vaccine-
        self.arrVaccination = DatabaseHelper.shareInstance.getVaccinationData()
        for Dict in self.arrVaccination {
            var VaccineDict = [String:Any]()
            VaccineDict["baby_id"] = Dict.baby_id
            VaccineDict["vaccine_Date"] = Dict.vaccine_Date
            VaccineDict["vaccine_Title"] = Dict.vaccine_Title
            VaccineDict["vaccine_id"] = Dict.vaccine_id
            VaccineDict["TimeStamp"] = Dict.timeStamp
            VaccineDict["ActivityType"] = "Vaccine"
            VaccineDict["ActivityDate"] = Dict.vaccine_Date
            TimeLineArray.append(VaccineDict as NSDictionary)
        }
        
        //9-For Medicine-
        self.arrMedication = DatabaseHelper.shareInstance.getMedicineData()
        for Dict in self.arrMedication {
            var MedicationDict = [String:Any]()
            MedicationDict["baby_id"] = Dict.baby_id
            MedicationDict["medication_Date"] = Dict.medication_Date
            MedicationDict["medication_Dosage"] = Dict.medication_Dosage
            MedicationDict["medication_Id"] = Dict.medication_Id
            
            MedicationDict["medication_Name"] = Dict.medication_Name
            MedicationDict["medication_Note"] = Dict.medication_Note
            MedicationDict["medication_Time"] = Dict.medication_Time
            
            MedicationDict["TimeStamp"] = Dict.medication_Id
            MedicationDict["ActivityType"] = "Medicine"
            MedicationDict["ActivityDate"] = Dict.medication_Date
            TimeLineArray.append(MedicationDict as NSDictionary)
            //print("Medicine--",MedicationDict)
        }
        
        //10-For Event-
        self.arrEvent = DatabaseHelper.shareInstance.getEventData()
        for Dict in self.arrEvent {
            var EventDict = [String:Any]()
            EventDict["baby_id"] = Dict.baby_id
            EventDict["event_Date"] = Dict.event_Date
            EventDict["event_Image"] = Dict.event_Image
            EventDict["event_Time"] = Dict.event_Time

            EventDict["event_Title"] = Dict.event_Title
            EventDict["event_Video"] = Dict.event_Video
            EventDict["event_id"] = Dict.event_id
            EventDict["isVideoEvent"] = Dict.isVideoEvent

            EventDict["TimeStamp"] = Dict.event_id
            EventDict["ActivityType"] = "Event"
            EventDict["ActivityDate"] = Dict.event_Date
            TimeLineArray.append(EventDict as NSDictionary)
        }
        
        //10-Growth Height
        self.arrHeight = DatabaseHelper.shareInstance.getHeightData()
        for Dict in self.arrHeight {
            var HeightDict = [String:Any]()
            HeightDict["baby_id"] = Dict.baby_id
            HeightDict["growth_date_height"] = Dict.growth_date_height
            HeightDict["growth_length_cm"] = Dict.growth_length_cm
            HeightDict["growth_length_inc"] = Dict.growth_length_inc

            HeightDict["height_id"] = Dict.height_id
            HeightDict["isLength_cm"] = Dict.isLength_cm

            HeightDict["TimeStamp"] = Dict.height_id
            HeightDict["ActivityType"] = "Growth Height"
            HeightDict["ActivityDate"] = convertDateFormater(Dict.growth_date_height!)
            TimeLineArray.append(HeightDict as NSDictionary)
        }
        
        //11-Growth Weight
        self.arrWeight = DatabaseHelper.shareInstance.getWeightData()
        for Dict in self.arrWeight {
            var WeightDict = [String:Any]()
            WeightDict["baby_id"] = Dict.baby_id
            WeightDict["growth_date_weight"] = Dict.growth_date_weight
            WeightDict["growth_weight_kg"] = Dict.growth_weight_kg
            WeightDict["growth_weight_lbs"] = Dict.growth_weight_lbs

            WeightDict["isWeight_kg"] = Dict.isWeight_kg
            WeightDict["weight_id"] = Dict.weight_id

            WeightDict["TimeStamp"] = Dict.weight_id
            WeightDict["ActivityType"] = "Growth Weight"
            WeightDict["ActivityDate"] = convertDateFormater(Dict.growth_date_weight!)
            TimeLineArray.append(WeightDict as NSDictionary)
        }
        
        //11-Growth Head
        self.arrHead = DatabaseHelper.shareInstance.getHeadData()
        for Dict in self.arrHead {
            var HeadDict = [String:Any]()
            HeadDict["baby_id"] = Dict.baby_id
            HeadDict["growth_head_date"] = Dict.growth_head_date
            HeadDict["growth_head_height_cm"] = Dict.growth_head_height_cm
            HeadDict["growth_head_height_inc"] = Dict.growth_head_height_inc

            HeadDict["head_id"] = Dict.head_id
            HeadDict["isLength_cm"] = Dict.isLength_cm

            HeadDict["TimeStamp"] = Dict.head_id
            HeadDict["ActivityType"] = "Growth Head"
            HeadDict["ActivityDate"] = convertDateFormater(Dict.growth_head_date!)
            TimeLineArray.append(HeadDict as NSDictionary)
        }
        
        

        self.TimeLineArray = TimeLineArray.sorted(by: { $0["TimeStamp"] as! Int64 > ($1["TimeStamp"] as! Int64)})
        if self.TimeLineArray.count == 0 {
            table.isHidden = true
        }else{
            table.isHidden = false
            table.reloadData()
        }
        
//        let FeedDataDictionary = Dictionary(grouping: self.TimeLineArray, by: { $0["ActivityDate"] as! String })
//
//        for (key, value) in FeedDataDictionary {
//            print("\(key) -> \(value)")
//            arrTimeLineSectionArray.append(key)
//            arrayofArrayTimeLine.append(value as NSArray)
//        }
//        
//                if self.arrTimeLineSectionArray.count == 0 {
//                    table.isHidden = true
//                }else{
//                    table.isHidden = false
//                    table.reloadData()
//                }
    }
    
    func convertDateFormater(_ date: String) -> String
        {
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "MMMM dd, yyyy hh:mm a"
            let date = dateFormatter.date(from: date)
            dateFormatter.dateFormat = "MMMM dd, yyyy"
            return  dateFormatter.string(from: date!)

        }
    
    
    @IBAction func save_breastfeedView(_ sender: Any) {
        backBtn.isHidden = true
        backView.isHidden = true
//        breastFeedView.isHidden = true
//        backSheet.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

        
    }
    
    @IBAction func save_pumpingView(_ sender: Any) {
        backBtn.isHidden = true
        backView.isHidden = true
//        pumpingView.isHidden = true
//        backSheet.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    
    @IBAction func save_medicineView(_ sender: Any) {
        //medicine_View.isHidden = true
        backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

        
    }
    
    @IBAction func save_feedView(_ sender: Any) {
       // feedingTable.isHidden = true
//        feedingView.isHidden = true
//
//        backSheet.isHidden = true
       backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    
    @IBAction func save_SleepView(_ sender: Any) {
        //sleep_View.isHidden = true
        backView.isHidden = true
        backBtn.isHidden = true
        //backSheet.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    @IBAction func save_wellnessView(_ sender: Any) {
        //WellnessView.isHidden = true
        backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

        
    }
    
    @IBAction func save_feverView(_ sender: Any) {
        //injury_visitView.isHidden = true
        backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    
    @IBAction func save_DiaperView(_ sender: Any) {
        //consistency_View.isHidden = true
        backBtn.isHidden = true
//        diaper_View.isHidden = true
//        diaperChange_View.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    
    @IBAction func save_consistency(_ sender: Any) {
        //consistency_View.isHidden = true
        backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

        
    }
    
    @IBAction func save_Event(_ sender: Any) {
       // EventView.isHidden = true
        backBtn.isHidden = true
       // newEvent.isHidden = true
        backView.isHidden = true
       // selectEventView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    @IBAction func save_diaperChnage(_ sender: Any) {
        //consistency_View.isHidden = true
        backBtn.isHidden = true
//        diaper_View.isHidden = true
//        diaperChange_View.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    @IBAction func save_Vaccine(_ sender: Any) {
        //vaccineView.isHidden = true
        backBtn.isHidden = true
      //  backSheet.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    @IBAction func save_NewEvent(_ sender: Any) {
        //EventView.isHidden = true
        backBtn.isHidden = true
        //newEvent.isHidden = true
        backView.isHidden = true
        //selectEventView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

        
    }
//    @IBAction func datepickerAction(_ sender: Any) {
//        datePicker1.datePickerMode = .date
//        datePicker1.locale = .current
//        if #available(iOS 14, *) {
//            datePicker1.preferredDatePickerStyle = .wheels
//            datePicker1.sizeToFit()
//        }
//
//        if #available(iOS 13.4, *) {
//
//        let dateFormatt = DateFormatter()
//        dateFormatt.dateFormat = "MMM dd YYYY"
//            datePicker1.preferredDatePickerStyle = .wheels
//        let pick = dateFormatt.string(from: datePickerBtn.date)
//        }
//        else {
//
//        }
//    }
    @IBAction func drop_Action(_ sender: Any) {
        
        if (dropView.isHidden == true || back_Dropdown.isHidden == true)
        {
            back_Dropdown.isHidden = false
            dropView.isHidden = false
            droptable.isHidden = false
            self.tabBarController?.tabBar.isHidden = true
            
        }
        else {
            back_Dropdown.isHidden = true
            dropView.isHidden = true
            droptable.isHidden = true
            self.tabBarController?.tabBar.isHidden = false

        }
        self.getAllActivities()
        
        
    }
    
    
    @IBAction func crossNewEvent(_ sender: Any) {
        //EventView.isHidden = true
        backBtn.isHidden = true
        //newEvent.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    
    @IBAction func cross_injuryVisit(_ sender: Any) {
        //injury_visitView.isHidden = true
        backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    
    @IBAction func cross_VaccineView(_ sender: Any) {
        //vaccineView.isHidden = true
        backBtn.isHidden = true
        //backSheet.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    @IBAction func add_Action(_ sender: Any) {
        
        self.tabBarController?.tabBar.isHidden = true
        
        backBtn.isHidden = false
        backView.isHidden = false
        //vinay here-
        addBtn.isHidden = true

        
    }
    
    @IBAction func cross_diaperChangeView(_ sender: Any) {
        //diaperChange_View.isHidden = true
        backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    
    @IBAction func cross_ChooseEvent(_ sender: Any) {
        //selectEventView.isHidden = true
        backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    
    func numberOfSections(in tableView: UITableView) -> Int {

        if tableView == table{
            if TimeLineArray.count>50 {
                return 50
            }
            return TimeLineArray.count
        }

        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == table {
//            if TimeLineArray.count>50 {
//                return 50
//            }
//            return TimeLineArray.count
//            let array = arrayofArrayTimeLine[section]
//            return array.count
            return 1

        }
//        else if tableView == feedingTable {
//
//            return 5
//
//        }
//        else if tableView == breastTableView {
//
//            return 5
//        }
//        else if tableView == pumpTable {
//
//            return 5
//        }
//        else if tableView == DiaperTable {
//
//            return 6
//        }
//        else if tableView == sleepTable {
//
//            return 5
//
//        }
//        else if tableView == vaccineTable {
//            return 3
//        }
//        else if tableView == medicineTable {
//
//            return 4
//        }
//        else if tableView == neweventTable {
//
//            return 3
//        }
//        else if tableView == selectEventTable {
//
//            return 4
//        }
//        else if tableView == eventTable {
//
//            return 3
//        }
//        else if tableView == WellnessTable {
//
//            return 13
//        }
//        else if tableView == feverTable {
//
//            return 13
//        }
//        else if tableView == diaperChageTable {
//
//            return 5
//        }
//        else if tableView == Consistency_table {
//
//            return ConsistancyArray.count
//        }
//
        else if tableView == droptable {
            
            return arrOnboarding.count + 1
        }



       return Int(CGFloat())
        
    }
    
    @IBAction func BirthView(_ sender: Any) {
//        newEvent.isHidden = false
//        backBtn.isHidden = false
        //vinay here-
        backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
        self.presentEventVC(isEdit: false, editDict: nil)
        
        
    }
    @IBAction func cross_DiaperView(_ sender: Any) {
        //diaper_View.isHidden = true
        backView.isHidden = true
        backBtn.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    
    @IBAction func breastFeed_View(_ sender: Any) {
        
//        backBtn.isHidden = false
//        breastFeedView.isHidden = false
        //vinay here-
        backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
        self.presentBreastFeeding(isEdit: false, editDict: nil)
        
    }
    
    @IBAction func pumping_View(_ sender: Any) {
//        pumpingView.isHidden = false
//        backBtn.isHidden = false
        //vinay here-
        backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
        self.presentPumping(isEdit: false, editDict: nil)
    }
    @IBAction func Growth_View(_ sender: UIButton) {
        
        //vinay here-
        backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
        self.presentGrowth(isEdit: false, editDict: nil)
    }
    
    @IBAction func cross_PumpView(_ sender: Any) {
        backBtn.isHidden = true
        backView.isHidden = true
//        pumpingView.isHidden = true
//        backSheet.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
     
    }
    
    
    @IBAction func diaper_Action(_ sender: Any) {
        
//        diaper_View.isHidden = false
//        backBtn.isHidden = false
        //vinay here-
        backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
        self.presentDiaper(isEdit: false, editDict: nil)
        
    }
    @IBAction func fever_Action(_ sender: Any) {
//        injury_visitView.isHidden = false
//        backBtn.isHidden = false
//        backView.isHidden = true
//        self.tabBarController?.tabBar.isHidden = true
        //vinay here-
        backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
        self.presentIllnessVisit(isEdit: false, editDict: nil)
        

        
    }
    @IBAction func vaccine_View(_ sender: Any) {
//        backBtn.isHidden = false
//        vaccineView.isHidden = false
        //vinay here-
        backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
        self.presentVaccine(isEdit: false, editDict: nil)
        
    }
    @IBAction func medicine_Action(_ sender: Any) {
//        medicine_View.isHidden = false
//        backBtn.isHidden = false
        //vinay here-
        backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
        self.presentMedicine(isEdit: false, editDict: nil)
        
    }
    @IBAction func sleep_View(_ sender: Any) {
//        sleep_View.isHidden = false
//        backBtn.isHidden = false
        //vinay here-
        backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
        self.presentSleeping(isEdit: false, editDict: nil)

    }
    
    @IBAction func cross_wellness(_ sender: Any) {
        //WellnessView.isHidden = true
        backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    
    @IBAction func wellness_Visit(_ sender: Any) {
//        WellnessView.isHidden = false
//        backBtn.isHidden = false
        //vinay here-
        backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
        self.presentWellnessVisit(isEdit: false, editDict: nil)
        
    }
    
    @IBAction func cross_View(_ sender: Any) {
        backBtn.isHidden = true
        backView.isHidden = true
//        breastFeedView.isHidden = true
//        backSheet.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    
    @IBAction func cross_SleepView(_ sender: Any) {
        //sleep_View.isHidden = true
        backView.isHidden = true
        backBtn.isHidden = true
        //backSheet.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    @IBAction func done(_ sender: Any) {
//        backSheet.isHidden = true
//        datePickerView.isHidden = true
//        breastFeedView.isHidden = false
        backBtn.isHidden = false
        back_Dropdown.isHidden = true
    }
    
    func findDateDiff(time1Str: String, time2Str: String) -> String {
        let timeformatter = DateFormatter()
        timeformatter.dateFormat = "MMMM dd, yyyy hh:mm a"
        

        guard let time1 = timeformatter.date(from: (time1Str)),
              let time2 = timeformatter.date(from: (time2Str))
        else { return "" }

        //You can directly use from here if you have two dates

        let interval = time2.timeIntervalSince(time1)
        let hour = interval / 3600;
        let minute = interval.truncatingRemainder(dividingBy: 3600) / 60
        let intervalInt = Int(interval)
        print("", intervalInt)
        return "\(intervalInt < 0 ? "-" : "")\(Int(hour))hour \(Int(minute))mins"
    }
    
    func previewImageFromVideo(url:NSURL) -> UIImage? {
        
        let asset = AVAsset(url:url as URL)
        let imageGenerator = AVAssetImageGenerator(asset:asset)
        imageGenerator.appliesPreferredTrackTransform = true
        
        let timestamp = CMTime(seconds: 2, preferredTimescale: 60)

        do {
            let imageRef = try imageGenerator.copyCGImage(at: timestamp, actualTime: nil)
            return UIImage(cgImage: imageRef)
        } catch {
            return nil
        }
    }
    
    func convertDateTimeFormater(_ date: Date) -> String
        {
        let formatter = DateFormatter()
        // initially set the format based on your datepicker date / server String
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"

        let myString = formatter.string(from: date) // string purpose I add here
        // convert your string to date
        let yourDate = formatter.date(from: myString)
        //then again set the date format whhich type of output you need
        formatter.dateFormat = "dd-MMM-yyyy"
        // again convert your date to string
        let myStringafd = formatter.string(from: yourDate!)

        return myStringafd

        }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        
        if tableView == droptable {
            return nil
        }
        let headerCell1 = Bundle.main.loadNibNamed("TimeLineHeader", owner: self, options: nil)?.first as? TimeLineHeader
        headerCell1?.dateLable.text = TimeLineArray[section]["ActivityDate"] as? String
//        let myTimeInterval = TimeInterval(TimeLineArray[section]["TimeStamp"] as! Int64)
//        let time = NSDate(timeIntervalSince1970: TimeInterval(myTimeInterval))
//        headerCell1?.dateLable.text = convertDateTimeFormater(time as Date)
         return headerCell1

     }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        
        if tableView == droptable {
            return 0
        }
        return 40
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if tableView == table {
            
            //let Array = arrayofArrayTimeLine[indexPath.section]
            let Dict = TimeLineArray[indexPath.section]
            let ActivityType = Dict["ActivityType"] as? String
            
            if ActivityType == "Feed" {
                let cell1 = tableView.dequeueReusableCell(withIdentifier: "TimelineCell1", for: indexPath) as! TimelineCell1
                
                cell1.feedTimelbl.text = Dict["feeding_time"] as? String
                let feedInfo = "Feed- \(Dict["feeding_type"]!)" + " (\(Dict["feeding_source"]!))"
                cell1.feedInfolbl.text = feedInfo
                
                switch indexPath.row {
//                case 0:
//                    cell1.topLineImageView.isHidden = true
//                    cell1.bottumLineImageView.isHidden = false
//                case Array.count-1:
//                    cell1.bottumLineImageView.isHidden = true
//                    cell1.topLineImageView.isHidden = false
                    
                default:
//                    cell1.bottumLineImageView.isHidden = false
//                    cell1.topLineImageView.isHidden = false
                    cell1.bottumLineImageView.isHidden = true
                    cell1.topLineImageView.isHidden = false
                    return cell1
                }
                
               return cell1

            }
            if ActivityType == "Breast Feed" {
                let cell2 = tableView.dequeueReusableCell(withIdentifier: "TimelineCell2", for: indexPath) as! TimelineCell2
                
                cell2.feedTimelbl.text = Dict["breastfeed_time"] as? String
                var total: Int = Int()
                total += Int(Dict["right_breast_time"]! as! Substring)!
                total += Int(Dict["left_breast_time"]! as! Substring)!
                let feedInfo = "Breast Feed- " + "\(total)" + " mins"
                cell2.feedInfolbl.text = feedInfo
                
                switch indexPath.row {
//                case 0:
//                    cell2.topLineImageView.isHidden = true
//                    cell2.bottumLineImageView.isHidden = false
//                case Array.count-1:
//                    cell2.bottumLineImageView.isHidden = true
//                    cell2.topLineImageView.isHidden = false
                    
                default:
//                    cell2.bottumLineImageView.isHidden = false
//                    cell2.topLineImageView.isHidden = false
                    cell2.bottumLineImageView.isHidden = true
                    cell2.topLineImageView.isHidden = false
                    return cell2
                }
                
               return cell2

            }
            if ActivityType == "Diaper Change" {
                let cell2 = tableView.dequeueReusableCell(withIdentifier: "TimelineCell3", for: indexPath) as! TimelineCell3
                
                cell2.diaperTimelbl.text = Dict["diaper_time"] as? String
                let diaperInfo = "Diaper Change- \(Dict["diaper_type"]!)" + " (\(Dict["diaper_consistency"]!))"
                cell2.diaperInfolbl.text = diaperInfo
                
                switch indexPath.row {
//                case 0:
//                    cell2.topLineImageView.isHidden = true
//                    cell2.bottumLineImageView.isHidden = false
//                case Array.count-1:
//                    cell2.bottumLineImageView.isHidden = true
//                    cell2.topLineImageView.isHidden = false
                    
                default:
//                    cell2.bottumLineImageView.isHidden = false
//                    cell2.topLineImageView.isHidden = false
                    cell2.bottumLineImageView.isHidden = true
                    cell2.topLineImageView.isHidden = false
                    return cell2
                }
               return cell2

            }
            if ActivityType == "Sleep" {
                let cell2 = tableView.dequeueReusableCell(withIdentifier: "TimelineCell4", for: indexPath) as! TimelineCell4
                
                let dateDiff = findDateDiff(time1Str: Dict["sleep_start_time"] as! String, time2Str: Dict["sleep_end_time"] as! String)
                cell2.sleepInfolbl.text = "Sleep- " + dateDiff
                cell2.sleepTimelbl.text = _APP_MANAGER.convertDatetotimeFormater(Dict["sleep_start_time"] as! String)
                
                switch indexPath.row {
//                case 0:
//                    cell2.topLineImageView.isHidden = true
//                    cell2.bottumLineImageView.isHidden = false
//                case Array.count-1:
//                    cell2.bottumLineImageView.isHidden = true
//                    cell2.topLineImageView.isHidden = false
                    
                default:
//                    cell2.bottumLineImageView.isHidden = false
//                    cell2.topLineImageView.isHidden = false
                    cell2.bottumLineImageView.isHidden = true
                    cell2.topLineImageView.isHidden = false
                    return cell2
                }
               return cell2

            }
            if ActivityType == "Pumping" {
                let cell2 = tableView.dequeueReusableCell(withIdentifier: "TimelineCell5", for: indexPath) as! TimelineCell5
                
                cell2.pumpingTimelbl.text = Dict["pumping_time"] as? String
                var total: Float = Float()
                total += Dict["pumping_right"] as! Float
                total += Dict["pumping_left"] as! Float
                let feedInfo = "Pumping- " + "\(total)" + " fl oz"
                cell2.pumpingInfolbl.text = feedInfo
                
                switch indexPath.row {
//                case 0:
//                    cell2.topLineImageView.isHidden = true
//                    cell2.bottumLineImageView.isHidden = false
//                case Array.count-1:
//                    cell2.bottumLineImageView.isHidden = true
//                    cell2.topLineImageView.isHidden = false
                    
                default:
//                    cell2.bottumLineImageView.isHidden = false
//                    cell2.topLineImageView.isHidden = false
                    cell2.bottumLineImageView.isHidden = true
                    cell2.topLineImageView.isHidden = false
                    return cell2
                }
                return cell2

            }
            
            if ActivityType == "Growth Weight" {
                let cell2 = tableView.dequeueReusableCell(withIdentifier: "TimelineCell6", for: indexPath) as! TimelineCell6
                //Weight:
                cell2.GrowthTimelbl.text = _APP_MANAGER.convertDatetotimeFormater(Dict["growth_date_weight"] as! String)
                cell2.ActivityTyplelbl.text = "Growth"
                cell2.GrowthType2lbl.isHidden = true
                cell2.GrowthInfo2lbl.isHidden = true
                cell2.GrowthTypelbl.text = "Weight: "
                cell2.GrowthInfolbl.text = "\(Dict["growth_weight_lbs"]!) lbs"
                cell2.ActivityImageView.image = UIImage(named: "Group 4360")
                
                switch indexPath.row {
//                case 0:
//                    cell2.topLineImageView.isHidden = true
//                    cell2.bottumLineImageView.isHidden = false
//                case Array.count-1:
//                    cell2.bottumLineImageView.isHidden = true
//                    cell2.topLineImageView.isHidden = false
                    
                default:
//                    cell2.bottumLineImageView.isHidden = false
//                    cell2.topLineImageView.isHidden = false
                    cell2.bottumLineImageView.isHidden = true
                    cell2.topLineImageView.isHidden = false
                    return cell2
                }
               return cell2

            }
            
            if ActivityType == "Growth Height" {
                let cell2 = tableView.dequeueReusableCell(withIdentifier: "TimelineCell6", for: indexPath) as! TimelineCell6
                //Length:
                print("Growth Height-",Dict)
                cell2.GrowthTimelbl.text = _APP_MANAGER.convertDatetotimeFormater(Dict["growth_date_height"] as! String)
                cell2.ActivityTyplelbl.text = "Growth"
                cell2.GrowthType2lbl.isHidden = true
                cell2.GrowthInfo2lbl.isHidden = true
                cell2.GrowthTypelbl.text = "Length: "
                cell2.GrowthInfolbl.text = "\(Dict["growth_length_cm"]!) cms"
                cell2.ActivityImageView.image = UIImage(named: "Group 4360")
                
                switch indexPath.row {
//                case 0:
//                    cell2.topLineImageView.isHidden = true
//                    cell2.bottumLineImageView.isHidden = false
//                case Array.count-1:
//                    cell2.bottumLineImageView.isHidden = true
//                    cell2.topLineImageView.isHidden = false
                    
                default:
//                    cell2.bottumLineImageView.isHidden = false
//                    cell2.topLineImageView.isHidden = false
                    cell2.bottumLineImageView.isHidden = true
                    cell2.topLineImageView.isHidden = false
                    return cell2
                }
               return cell2

            }
            
            if ActivityType == "Growth Head" {
                let cell2 = tableView.dequeueReusableCell(withIdentifier: "TimelineCell6", for: indexPath) as! TimelineCell6
                //Head Circumference:
                cell2.GrowthTimelbl.text = _APP_MANAGER.convertDatetotimeFormater(Dict["growth_head_date"] as! String)
                cell2.ActivityTyplelbl.text = "Growth"
                cell2.GrowthType2lbl.isHidden = true
                cell2.GrowthInfo2lbl.isHidden = true
                cell2.GrowthTypelbl.text = "Head Circumference: "
                cell2.GrowthInfolbl.text = "\(Dict["growth_head_height_cm"]!) cms"
                cell2.ActivityImageView.image = UIImage(named: "Group 4360")
                
                switch indexPath.row {
//                case 0:
//                    cell2.topLineImageView.isHidden = true
//                    cell2.bottumLineImageView.isHidden = false
//                case Array.count-1:
//                    cell2.bottumLineImageView.isHidden = true
//                    cell2.topLineImageView.isHidden = false
                    
                default:
//                    cell2.bottumLineImageView.isHidden = false
//                    cell2.topLineImageView.isHidden = false
                    cell2.bottumLineImageView.isHidden = true
                    cell2.topLineImageView.isHidden = false
                    return cell2
                }
               return cell2

            }
//            else if indexPath.row == 5 {
//                let cell2 = tableView.dequeueReusableCell(withIdentifier: "TimelineCell6", for: indexPath) as! TimelineCell6
//
//               return cell2
//
//            }
             if ActivityType == "Wellness Visit"  {
                let cell2 = tableView.dequeueReusableCell(withIdentifier: "TimelineCell6", for: indexPath) as! TimelineCell6
 
                cell2.GrowthType2lbl.isHidden = false
                cell2.GrowthInfo2lbl.isHidden = false
                cell2.ActivityTyplelbl.text = "Wellness Visit"
                cell2.GrowthTimelbl.text = Dict["wellness_visitInfo_time"] as? String
                cell2.GrowthTypelbl.text = "Doctor: "
                cell2.GrowthInfolbl.text = "\(Dict["wellness_newVisit_PediatricianName"]!)"
                cell2.GrowthType2lbl.text = "Reason: "
                cell2.GrowthInfo2lbl.text = "\(Dict["wellness_newVisit_ReasonForVisit"]!)"
                cell2.ActivityImageView.image = UIImage(named: "Group 4359")
                
                switch indexPath.row {
//                case 0:
//                    cell2.topLineImageView.isHidden = true
//                    cell2.bottumLineImageView.isHidden = false
//                case Array.count-1:
//                    cell2.bottumLineImageView.isHidden = true
//                    cell2.topLineImageView.isHidden = false
                    
                default:
//                    cell2.bottumLineImageView.isHidden = false
//                    cell2.topLineImageView.isHidden = false
                    cell2.bottumLineImageView.isHidden = true
                    cell2.topLineImageView.isHidden = false
                    return cell2
                }
               return cell2

            }
            if ActivityType == "Illness/Injury Visit" {
                let cell2 = tableView.dequeueReusableCell(withIdentifier: "TimelineCell6", for: indexPath) as! TimelineCell6

                cell2.GrowthType2lbl.isHidden = false
                cell2.GrowthInfo2lbl.isHidden = false
                cell2.ActivityTyplelbl.text = "Illness/Injury Visit"
                cell2.GrowthTimelbl.text = Dict["visitInfo_visit_Time"] as? String
                cell2.GrowthTypelbl.text = "Doctor: "
                cell2.GrowthInfolbl.text = "\(Dict["visitInfo_PediatricianName"]!)"
                cell2.GrowthType2lbl.text = "Reason: "
                cell2.GrowthInfo2lbl.text = "\(Dict["visitInfo_reason_for_Visit"]!)"
                cell2.ActivityImageView.image = UIImage(named: "Group 4358")
                
                switch indexPath.row {
//                case 0:
//                    cell2.topLineImageView.isHidden = true
//                    cell2.bottumLineImageView.isHidden = false
//                case Array.count-1:
//                    cell2.bottumLineImageView.isHidden = true
//                    cell2.topLineImageView.isHidden = false
                    
                default:
//                    cell2.bottumLineImageView.isHidden = false
//                    cell2.topLineImageView.isHidden = false
                    cell2.bottumLineImageView.isHidden = true
                    cell2.topLineImageView.isHidden = false
                    return cell2
                }
               return cell2

            }
            if ActivityType == "Vaccine" {
                let cell2 = tableView.dequeueReusableCell(withIdentifier: "TimelineCell9", for: indexPath) as! TimelineCell9
               
                //cell2.vaccineTimelbl.text = Dict["vaccine_Date"] as? String
                cell2.vaccineInfolbl.text = "Vaccine- \(Dict["vaccine_Title"]!)"
                
                switch indexPath.row {
//                case 0:
//                    cell2.topLineImageView.isHidden = true
//                    cell2.bottumLineImageView.isHidden = false
//                case Array.count-1:
//                    cell2.bottumLineImageView.isHidden = true
//                    cell2.topLineImageView.isHidden = false
                    
                default:
//                    cell2.bottumLineImageView.isHidden = false
//                    cell2.topLineImageView.isHidden = false
                    cell2.bottumLineImageView.isHidden = true
                    cell2.topLineImageView.isHidden = false
                    return cell2
                }
               return cell2

            }
            if ActivityType == "Medicine" {
                let cell2 = tableView.dequeueReusableCell(withIdentifier: "TimelineCell10", for: indexPath) as! TimelineCell10
                cell2.medicineTimelbl.text = Dict["medication_Time"] as? String
                cell2.medicineInfolbl.text = "Medicine- \(Dict["medication_Name"]!)"
                
                switch indexPath.row {
//                case 0:
//                    cell2.topLineImageView.isHidden = true
//                    cell2.bottumLineImageView.isHidden = false
//                case Array.count-1:
//                    cell2.bottumLineImageView.isHidden = true
//                    cell2.topLineImageView.isHidden = false
                    
                default:
//                    cell2.bottumLineImageView.isHidden = false
//                    cell2.topLineImageView.isHidden = false
                    cell2.bottumLineImageView.isHidden = true
                    cell2.topLineImageView.isHidden = false
                    return cell2
                }
               return cell2

            }
            if ActivityType  == "Event" {
                let cell2 = tableView.dequeueReusableCell(withIdentifier: "AddSecondCell", for: indexPath) as! AddSecondCell
                print("Event-",Dict)
                
                cell2.event_Title.text = Dict["event_Title"] as? String
                cell2.event_Time.text = Dict["event_Date"] as? String
                
                let isVideoEvent = Dict["isVideoEvent"] as! Bool
                if isVideoEvent {
                    
                    let videoURL = Dict["event_Video"] as? String
                    cell2.imageview_Event.image = self.previewImageFromVideo(url: URL(string: videoURL!)! as NSURL)
                }else{
                    
                    let imagePath = Dict["event_Image"] as? String
                    //cell1.imageview_Event.image = getImageFromDir(imagePath!)
                    cell2.imageview_Event.kf.setImage(with: URL(string: imagePath!))
                    cell2.selectionStyle = .none
                    print("imagePath-",imagePath!)
                }
                
                switch indexPath.row {
//                case 0:
//                    cell2.topLineImageView.isHidden = true
//                    cell2.bottumLineImageView.isHidden = false
//                    cell2.bottumLineImageView1.isHidden = false
//                    cell2.bottumLineImageView2.isHidden = false
//                    cell2.bottumLineImageView3.isHidden = false
//                case Array.count-1:
//                    cell2.bottumLineImageView.isHidden = true
//                    cell2.bottumLineImageView1.isHidden = true
//                    cell2.bottumLineImageView2.isHidden = true
//                    cell2.bottumLineImageView3.isHidden = true
//                    cell2.topLineImageView.isHidden = false
                    
                default:
//                    cell2.topLineImageView.isHidden = false
//                    cell2.bottumLineImageView.isHidden = false
//                    cell2.bottumLineImageView1.isHidden = false
//                    cell2.bottumLineImageView2.isHidden = false
//                    cell2.bottumLineImageView3.isHidden = false
                    cell2.bottumLineImageView.isHidden = true
                    cell2.bottumLineImageView1.isHidden = true
                    cell2.bottumLineImageView2.isHidden = true
                    cell2.bottumLineImageView3.isHidden = true
                    cell2.topLineImageView.isHidden = false
                    return cell2
                }
                
               return cell2

            }
          }
        
//        else if tableView == feedingTable {
//            if indexPath.row == 0 {
//                let cell3 = tableView.dequeueReusableCell(withIdentifier: "feeding_Cell", for: indexPath) as! feeding_Cell
//
//                return cell3
//
//            }
//            else if indexPath.row == 1 {
//                let cell4 = tableView.dequeueReusableCell(withIdentifier: "feedCell1", for: indexPath) as! feedCell1
//
//                return cell4
//
//
//            }
//            else if indexPath.row == 2 {
//                let cell5 = tableView.dequeueReusableCell(withIdentifier: "feedCell2", for: indexPath) as! feedCell2
//
//                return cell5
//
//            }
//            else if indexPath.row == 3 {
//                let cell6 = tableView.dequeueReusableCell(withIdentifier: "feedCell3", for: indexPath) as! feedCell3
//
//                return cell6
//
//            }
//            else if indexPath.row == 4 {
//                let cell4 = tableView.dequeueReusableCell(withIdentifier: "addNote_Cell", for: indexPath) as! addNote_Cell
//
//                return cell4
//
//            }
//
//        }
//        else if tableView == breastTableView {
//            if indexPath.row == 0 {
//                let cell3 = tableView.dequeueReusableCell(withIdentifier: "Breastfeed_Cell1", for: indexPath) as! Breastfeed_Cell1
//
//                return cell3
//
//            }
//            else if indexPath.row == 1 {
//                let cell4 = tableView.dequeueReusableCell(withIdentifier: "Breastfeed_Cell2", for: indexPath) as! Breastfeed_Cell2
//
//                return cell4
//
//            }
//            else if indexPath.row == 2 {
//                let cell5 = tableView.dequeueReusableCell(withIdentifier: "Breastfeed_Cell3", for: indexPath) as! Breastfeed_Cell3
//
//                return cell5
//
//            }
//            else if indexPath.row == 3 {
//                let cell6 = tableView.dequeueReusableCell(withIdentifier: "Breastfeed_Cell4", for: indexPath) as! Breastfeed_Cell4
//
//                return cell6
//
//            }
//            else if indexPath.row == 4 {
//                let cell4 = tableView.dequeueReusableCell(withIdentifier: "Breastfeed_Cell5", for: indexPath) as! Breastfeed_Cell5
//
//                return cell4
//
//            }
//        }
//            else if tableView == pumpTable {
//                if indexPath.row == 0 {
//                    let cell3 = tableView.dequeueReusableCell(withIdentifier: "pumpCell1", for: indexPath) as! pumpCell1
//
//                    return cell3
//
//                }
//                else if indexPath.row == 1 {
//                    let cell4 = tableView.dequeueReusableCell(withIdentifier: "pumpCell2", for: indexPath) as! pumpCell2
//
//                    return cell4
//
//
//                }
//                else if indexPath.row == 2 {
//                    let cell5 = tableView.dequeueReusableCell(withIdentifier: "pumpCell3", for: indexPath) as! pumpCell3
//
//                    return cell5
//
//                }
//                else if indexPath.row == 3 {
//                    let cell6 = tableView.dequeueReusableCell(withIdentifier: "pumpCell4", for: indexPath) as! pumpCell4
//
//                    return cell6
//
//                }
//                else if indexPath.row == 4 {
//                    let cell4 = tableView.dequeueReusableCell(withIdentifier: "pumpCell5", for: indexPath) as! pumpCell5
//
//                    return cell4
//
//                }
//
//
//
//             }
//            else if tableView == DiaperTable {
//                if indexPath.row == 0 {
//                    let cell3 = tableView.dequeueReusableCell(withIdentifier: "DiaperCell1", for: indexPath) as! DiaperCell1
//
//                    return cell3
//
//                }
//                else if indexPath.row == 1 {
//                    let cell4 = tableView.dequeueReusableCell(withIdentifier: "DiaperCell2", for: indexPath) as! DiaperCell2
//
//                    return cell4
//
//
//                }
//                else if indexPath.row == 2 {
//                    let cell5 = tableView.dequeueReusableCell(withIdentifier: "DiaperCell3", for: indexPath) as! DiaperCell3
//
//                    return cell5
//
//                }
//                else if indexPath.row == 3 {
//                    let cell6 = tableView.dequeueReusableCell(withIdentifier: "DiaperCell4", for: indexPath) as! DiaperCell4
//
//                    return cell6
//
//                }
//                else if indexPath.row == 4 {
//                    let cell4 = tableView.dequeueReusableCell(withIdentifier: "DiaperCell5", for: indexPath) as! DiaperCell5
//
//                    return cell4
//
//                }
//                else if indexPath.row == 5 {
//                    let cell4 = tableView.dequeueReusableCell(withIdentifier: "DiaperCell6", for: indexPath) as! DiaperCell6
//
//                    return cell4
//
//                }
//            }
//                else if tableView == sleepTable {
//                    if indexPath.row == 0 {
//                        let cell3 = tableView.dequeueReusableCell(withIdentifier: "SleepCell1", for: indexPath) as! SleepCell1
//
//                        return cell3
//
//                    }
//                    else if indexPath.row == 1 {
//                        let cell4 = tableView.dequeueReusableCell(withIdentifier: "SleepCell2", for: indexPath) as! SleepCell2
//
//                        return cell4
//
//
//                    }
//                    else if indexPath.row == 2 {
//                        let cell5 = tableView.dequeueReusableCell(withIdentifier: "SleepCell3", for: indexPath) as! SleepCell3
//
//                        return cell5
//
//                    }
//                    else if indexPath.row == 3 {
//                        let cell6 = tableView.dequeueReusableCell(withIdentifier: "SleepCell4", for: indexPath) as!  SleepCell4
//
//                        return cell6
//
//                    }
//                    else if indexPath.row == 4 {
//                        let cell4 = tableView.dequeueReusableCell(withIdentifier: "SleepCell5", for: indexPath) as! SleepCell5
//
//                        return cell4
//
//                    }
//
//
//
//            }
//                else if tableView == vaccineTable {
//                    if indexPath.row == 0 {
//                        let cell3 = tableView.dequeueReusableCell(withIdentifier: "VaccineCell1", for: indexPath) as! VaccineCell1
//
//                        return cell3
//
//                    }
//                    else if indexPath.row == 1 {
//                        let cell4 = tableView.dequeueReusableCell(withIdentifier: "VaccineCell2", for: indexPath) as! VaccineCell2
//
//                        return cell4
//
//
//                    }
//                    else if indexPath.row == 2 {
//                        let cell5 = tableView.dequeueReusableCell(withIdentifier: "VaccineCell3", for: indexPath) as! VaccineCell3
//
//                        return cell5
//
//                    }
//
//
//                }
//                else if tableView == medicineTable {
//                    if indexPath.row == 0 {
//                        let cell3 = tableView.dequeueReusableCell(withIdentifier: "medicineCell1", for: indexPath) as! medicineCell1
//
//                        return cell3
//
//                    }
//                    else if indexPath.row == 1 {
//                        let cell4 = tableView.dequeueReusableCell(withIdentifier: "medicineCell2", for: indexPath) as! medicineCell2
//
//                        return cell4
//
//
//                    }
//                    else if indexPath.row == 2 {
//                        let cell5 = tableView.dequeueReusableCell(withIdentifier: "medicineCell3", for: indexPath) as! medicineCell3
//
//                        return cell5
//
//                    }
//                    else if indexPath.row == 3 {
//                        let cell5 = tableView.dequeueReusableCell(withIdentifier: "medicineCell4", for: indexPath) as! medicineCell4
//
//                        return cell5
//
//                    }
//
//
//                }
//                else if tableView == neweventTable {
//                    if indexPath.row == 0 {
//                        let cell3 = tableView.dequeueReusableCell(withIdentifier: "eventCell1", for: indexPath) as! eventCell1
//                        cell3.chooseEvent.addTarget(self, action: #selector(moveView), for: .touchUpInside)
//                        cell3.upload_Image.addTarget(self, action: #selector(OpenGallery), for: .touchUpInside)
//                        return cell3
//
//                    }
//                    else if indexPath.row == 1 {
//                        let cell4 = tableView.dequeueReusableCell(withIdentifier: "eventCell2", for: indexPath) as! eventCell2
//
//                        return cell4
//
//
//                    }
//                    else if indexPath.row == 2 {
//                        let cell5 = tableView.dequeueReusableCell(withIdentifier: "eventCell3", for: indexPath) as! eventCell3
//
//                        return cell5
//
//                    }
//
//
//                }
//                else if tableView == selectEventTable {
//                    let cell6 = tableView.dequeueReusableCell(withIdentifier: "selectEventCell", for: indexPath) as! selectEventCell
//
//                    cell6.event_label.text = ArrayEvent[indexPath.row]
//
//
//                    return cell6
//
//                }
//                else if tableView == eventTable {
//                    if indexPath.row == 0 {
//                        let cell7 = tableView.dequeueReusableCell(withIdentifier: "newEventCell1", for: indexPath) as! newEventCell1
//                        cell7.editimage.addTarget(self, action: #selector(OpenGallery), for: .touchUpInside)
//                        return cell7
//
//                    }
//                    else if indexPath.row == 1 {
//                        let cell8 = tableView.dequeueReusableCell(withIdentifier: "newEventCell2", for: indexPath) as! newEventCell2
//
//                        return cell8
//
//                    }
//                    else if indexPath.row == 2 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "newEventCell3", for: indexPath) as! newEventCell3
//
//                        return cell9
//
//                    }
//                }

//                else if tableView == WellnessTable {
//                    if indexPath.row == 0 {
//                        let cell7 = tableView.dequeueReusableCell(withIdentifier: "WellnessCell1", for: indexPath) as! WellnessCell1
//
//                        return cell7
//
//                    }
//                   else if indexPath.row == 1 {
//                        let cell8 = tableView.dequeueReusableCell(withIdentifier: "WellnessCell2", for: indexPath) as! WellnessCell2
//
//                        return cell8
//
//                    }
//                    else if indexPath.row == 2 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "WellnessCell3", for: indexPath) as! WellnessCell3
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 3 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "WellnessCell4", for: indexPath) as! WellnessCell4
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 4 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "WellnessCell5", for: indexPath) as! WellnessCell5
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 5 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "WellnessCell6", for: indexPath) as! WellnessCell6
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 6 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "WellnessCell7", for: indexPath) as! WellnessCell7
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 7 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "WellnessCell8", for: indexPath) as! WellnessCell8
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 8 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "WellnessCell9", for: indexPath) as! WellnessCell9
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 9 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "WellnessCell10", for: indexPath) as! WellnessCell10
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 10 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "WellnessCell11", for: indexPath) as! WellnessCell11
//
//                        return cell9
//
//                    }
//
//                    else if indexPath.row == 11 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "WellnessCell12", for: indexPath) as! WellnessCell12
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 12 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "WellnessCell13", for: indexPath) as! WellnessCell13
//
//                        return cell9
//
//                     }
//                 }
//                else if tableView == feverTable {
//                    if indexPath.row == 0 {
//                        let cell7 = tableView.dequeueReusableCell(withIdentifier: "visitCell1", for: indexPath) as! visitCell1
//
//                        return cell7
//
//                    }
//                   else if indexPath.row == 1 {
//                        let cell8 = tableView.dequeueReusableCell(withIdentifier: "visitCell2", for: indexPath) as! visitCell2
//
//                        return cell8
//
//                    }
//                    else if indexPath.row == 2 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "visitCell3", for: indexPath) as! visitCell3
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 3 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "visitCell4", for: indexPath) as! visitCell4
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 4 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "visitCell5", for: indexPath) as! visitCell5
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 5 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "visitCell6", for: indexPath) as! visitCell6
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 6 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "visitCell7", for: indexPath) as! visitCell7
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 7 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "visitCell8", for: indexPath) as! visitCell8
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 8 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "visitCell9", for: indexPath) as! visitCell9
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 9 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "visitCell10", for: indexPath) as! visitCell10
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 10 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "visitCell11", for: indexPath) as! visitCell11
//
//                        return cell9
//
//                    }
//
//                    else if indexPath.row == 11 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "visitCell12", for: indexPath) as! visitCell12
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 12 {
//
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "visitCell13", for: indexPath) as! visitCell13
//
//                        return cell9
//
//                     }
//                 }
//                else if tableView == diaperChageTable {
//                    if indexPath.row == 0 {
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "DiaperChangeCell1", for: indexPath) as! DiaperChangeCell1
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 1 {
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "DiaperChangeCell2", for: indexPath) as! DiaperChangeCell2
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 2 {
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "DiaperChangeCell3", for: indexPath) as! DiaperChangeCell3
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 3 {
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "diaperChangeCell4", for: indexPath) as! diaperChangeCell4
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 4 {
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "DiaperChangeCell5", for: indexPath) as! DiaperChangeCell5
//
//                        return cell9
//
//                    }
//
//
//
//                }
//                else if tableView == Consistency_table {
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "consistencyCell1", for: indexPath) as! consistencyCell1
//                    cell9.type_lbl.text = ConsistancyArray[indexPath.row]
//
//                    return cell9
//                  }
                
                else if tableView == droptable {
//                    if indexPath.row == 0 {
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "dropCell1", for: indexPath) as! dropCell1
//
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 1 {
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "dropCell2", for: indexPath) as! dropCell2
//
//                        return cell9
//
//                    }
//                    else if indexPath.row == 2 {
//                        let cell9 = tableView.dequeueReusableCell(withIdentifier: "dropCell3", for: indexPath) as! dropCell3
//
//                        return cell9
//
//                    }
                    
                    if indexPath.row < arrOnboarding.count {
                        
                    let cell9 = tableView.dequeueReusableCell(withIdentifier: "dropCell1", for: indexPath) as! dropCell1
                        let Dict = arrOnboarding[indexPath.row]
                        cell9.lbl1.text = Dict.baby_name
                        
                    return cell9
                    }
                    
                    let cell9 = tableView.dequeueReusableCell(withIdentifier: "dropCell4", for: indexPath) as! dropCell4
                    
                    cell9.addBtn.addTarget(self, action: #selector(openProfileView), for: .touchUpInside)
                    
//                        viewcontroller1.saveview.isHidden = false
//                        viewcontroller1.removeview.isHidden  = true
                    return cell9

                }



        
        return UITableViewCell()
        
    }
    @objc func openProfileView(){
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

//        let VC = storyBoard.instantiateViewController(withIdentifier: "ProfileVC") as! ProfileVC
////        self.navigationController?.pushViewController(VC, animated: true)
//        transitionVc2(vc: VC, duration: 0.3, type: .fromRight)
        
        let VC = storyBoard.instantiateViewController(withIdentifier: "AddRecordVC") as! AddRecordVC
       self.tabBarController?.tabBar.isHidden = true
       VC.isFromSettingVC = true
        self.navigationController?.pushViewController(VC, animated: true)

        
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if tableView == table {
            let Dict = TimeLineArray[indexPath.section]
            //let Array = arrayofArrayTimeLine[indexPath.section]
            //let Dict = Array[indexPath.row] as! NSDictionary
            let ActivityType = Dict["ActivityType"] as? String
            
            if ActivityType == "Feed" {
                return 92

            }
            if ActivityType == "Breast Feed" {
                return 92
            }
            if ActivityType == "Diaper Change" {
                return 92
            }
            if ActivityType == "Sleep" {
                return 92
            }
            if ActivityType == "Pumping" {
                return 92
            }
            if ActivityType == "Growth Weight" {
                return 92
            }
            if ActivityType == "Growth Height" {
                return 92
            }
            if ActivityType == "Growth Head" {
                return 92
            }
            if ActivityType == "Wellness Visit" {
                return 115
            }
            if ActivityType == "Illness/Injury Visit" {
                return 115
            }
            if ActivityType == "Vaccine" {
                return 92
            }
            if ActivityType == "Medicine" {
                return 92
            }
//            else if indexPath.row == 9 {
//                return 272
//            }
            if ActivityType  == "Event" {
                return 272
            }

          }
//        else if tableView == feedingTable {
//            if indexPath.row == 0 {
//                return 70
//            }
//            else if indexPath.row == 1 {
//                return 50
//            }
//            else if indexPath.row == 2 {
//                return 50
//            }
//            else if indexPath.row == 3 {
//                return 50
//            }
//
//            else if indexPath.row == 4 {
//                return 100
//            }
//
//            else {
//                return 50
//            }
//
//        }
//        else if tableView == breastTableView {
//            if indexPath.row == 0 {
//                return 70
//            }
//            else if indexPath.row == 1 {
//                return 50
//            }
//            else if indexPath.row == 2 {
//                return 50
//            }
//            else if indexPath.row == 3 {
//                return 50
//            }
//            else if indexPath.row == 4 {
//                return 100
//            }
//
//            else {
//                return 50
//            }
//
//        }
//        else if tableView == pumpTable {
//            if indexPath.row == 0 {
//                return 70
//            }
//            else if indexPath.row == 1 {
//                return 50
//            }
//            else if indexPath.row == 2 {
//                return 50
//            }
//            else if indexPath.row == 3 {
//                return 50
//            }
//            else if indexPath.row == 4 {
//                return 100
//            }
//
//            else {
//                return 50
//            }
//
//        }
//        else if tableView == DiaperTable {
//            if indexPath.row == 0 {
//                return 70
//            }
//            else if indexPath.row == 1 {
//                return 50
//            }
//            else if indexPath.row == 2 {
//                return 50
//            }
//            else if indexPath.row == 3 {
//                return 50
//            }
//            else if indexPath.row == 4 {
//                return 50
//            }
//            else if indexPath.row == 5 {
//                return 100
//            }
//
//            else {
//                return 50
//            }
//
//        }
//        else if tableView == sleepTable {
//            if indexPath.row == 0 {
//                return 70
//            }
//            else if indexPath.row == 1 {
//                return 50
//            }
//            else if indexPath.row == 2 {
//                return 50
//            }
//            else if indexPath.row == 3 {
//                return 50
//            }
//            else if indexPath.row == 4 {
//                return 100
//            }
//        }
//        else if tableView == vaccineTable {
//            if indexPath.row == 0 {
//                return 70
//            }
//
//            else if indexPath.row == 1 {
//                return 50
//            }
//            else if indexPath.row == 2 {
//                return 100
//            }
//
//        }
//        else if tableView == medicineTable {
//            if indexPath.row == 0 {
//                return 70
//            }
//            else if indexPath.row == 1 {
//                return 50
//            }
//            else if indexPath.row == 2 {
//                return 50
//            }
//            else if indexPath.row == 3 {
//                return 100
//            }
//        else {
//                return 50
//            }
//
//        }
//        else if tableView == neweventTable {
//            if indexPath.row == 0 {
//
//                return 225
//            }
//        else {
//                return 50
//            }
//
//        }
//        else if tableView == selectEventTable {
//
//                return 50
//            }
//        else if tableView == eventTable {
//            if indexPath.row == 0 {
//
//                return 225
//
//            }
//            else if indexPath.row == 1 {
//                return 50
//            }
//
//            else if indexPath.row == 2 {
//                return 50
//            }
//        }
//        else if tableView == WellnessTable {
//            if indexPath.row == 0 {
//
//                return 225
//
//            }
//            else if indexPath.row == 1 {
//                return 75
//            }
//
//            else if indexPath.row == 2 {
//                return 138
//            }
//            else if indexPath.row == 3 {
//                return 58
//            }
//            else {
//                return 58
//            }
//
//
//        }
//        else if tableView == feverTable {
//            if indexPath.row == 0 {
//
//                return 225
//
//            }
//            else if indexPath.row == 1 {
//                return 75
//            }
//
//            else if indexPath.row == 2 {
//                return 138
//            }
//            else if indexPath.row == 3 {
//                return 58
//            }
//            else {
//                return 58
//            }
//
//
//        }
//        else if tableView == diaperChageTable {
//            if indexPath.row == 0 {
//
//                return 70
//
//            }
//            else if indexPath.row == 1 {
//                return 50
//            }
//
//            else if indexPath.row == 2 {
//                return 50
//            }
//            else if indexPath.row == 3 {
//                return 50
//            }
//            else {
//                return 50
//            }
//
//
//        }
//        else if tableView == Consistency_table {
//            if indexPath.row == 0 {
//
//                return 50
//
//            }
//            else if indexPath.row == 1 {
//                return 50
//            }
//
//            else if indexPath.row == 2 {
//                return 50
//            }
//            else if indexPath.row == 3 {
//                return 50
//            }
//            else {
//                return 50
//            }
//
//
//        }
        else if tableView == droptable {
//            if indexPath.row == 0 {
//
//                return 43.5
//
//            }
//            else if indexPath.row == 1 {
//
//                return 43.5
//            }
//
//            else if indexPath.row == 2 {
//
//                return 43.5
//            }
//
//            else if indexPath.row == 3 {
//
//                return 43.5
//            }
            return 43.5
        }


        
        return 250
        
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        if tableView == table {
            
            let Dict = TimeLineArray[indexPath.section]
//            let Array = arrayofArrayTimeLine[indexPath.section]
//            let Dict = Array[indexPath.row] as! NSDictionary
            let ActivityType = Dict["ActivityType"] as? String
           // let timelineID = Dict["TimeStamp"] as? Int64
            
            if ActivityType == "Feed" {
                //FeedTableCell(feed_id: timelineID!)
                self.presentFeeding(isEdit: true, editDict: Dict)
            }
            else if ActivityType == "Breast Feed" {
                //BreastTableCell(breastFeed_id: timelineID!)
                self.presentBreastFeeding(isEdit: true, editDict: Dict)

            }
            else if ActivityType == "Diaper Change" {
                 // DiaperTableCell(diaperid: timelineID!)
                self.presentDiaper(isEdit: true, editDict: Dict)
            }
            else if ActivityType == "Sleep" {
                //SleepTableCell(sleep_id: timelineID!)
                self.presentSleeping(isEdit: true, editDict: Dict)
            }
            else if ActivityType == "Pumping" {
                //PumpingTableCell(pumping_id: timelineID!)
                self.presentPumping(isEdit: true, editDict: Dict)
            }
            else if ActivityType == "Growth Weight" {
                //PumpingTableCell(pumping_id: timelineID!)
                self.presentGrowth_Weight(isEdit: true, editDict: Dict)
            }
            else if ActivityType == "Growth Height" {
                //PumpingTableCell(pumping_id: timelineID!)
                self.presentGrowth_Height(isEdit: true, editDict: Dict)
            }
            else if ActivityType == "Growth Head" {
                //PumpingTableCell(pumping_id: timelineID!)
                self.presentGrowth_Head(isEdit: true, editDict: Dict)
            }
//            else if indexPath.row == 5 {
//                GrowthTableCell()
//            }
            else if ActivityType == "Wellness Visit" {
                //WellnessTableCell(wellness_id: timelineID!)
                self.presentWellnessVisit(isEdit: true, editDict: Dict)
            }
            else if ActivityType == "Illness/Injury Visit" {
                //IllnessTableCell(visitInfo_id: timelineID!)
                self.presentIllnessVisit(isEdit: true, editDict: Dict)
            }
            else if ActivityType == "Vaccine" {
                //VaccineTableCell()
            }
            else if ActivityType == "Medicine" {
                //MedicineTableCell(medication_Id: timelineID!)
                self.presentMedicine(isEdit: true, editDict: Dict)
            }
            else if ActivityType  == "Event" {
               // EventTableCell(event_Dict: Dict)
                self.presentEventVC(isEdit: true, editDict: Dict)
            }
        }


//        else if tableView == feedingTable {
//
//            datePickerView.isHidden = false
//            feedingView.isHidden = true
//
//        }
//
//        else if tableView == selectEventTable {
//
//            backBtn.isHidden = false
//            EventView.isHidden = false
//
//        }
//
//        else if tableView == DiaperTable
//        {
//            if indexPath.row == 1 {
//
//                consistency_View.isHidden = false
//                backBtn.isHidden = false
//                diaper_View.isHidden = true
//                diaperChange_View.isHidden = true
//
//            }
//
//            if indexPath.row == 2 {
//
//                diaperChange_View.isHidden = false
//                backBtn.isHidden = false
//                diaper_View.isHidden = true
//
//            }
//            else {
//               print("error")
//            }
//        }
        else if tableView == droptable {

//            droptable.cellForRow(at: indexPath)?.accessoryType = .checkmark
//            droptable.cellForRow(at: indexPath)?.tintColor = #colorLiteral(red: 0.8431372549, green: 0.2862745098, blue: 0.5764705882, alpha: 1)

            let Dict = arrOnboarding[indexPath.row]
//            self.babyNamelbl.text = Dict.baby_name
//
//            let babyBirthdate = Dict.birth_date
//            self.birthInfolbl.text = "\(calcAge(birthday: babyBirthdate!).0) Year ,\(calcAge(birthday: babyBirthdate!).1) Month, \(calcAge(birthday: babyBirthdate!).2) Days old"
//            //cell1.imageview_Event.image = getImageFromDir(imagePath!)
//            if let imagePath = Dict.baby_profileImage{
//                self.babyImageView.kf.setImage(with: URL(string: imagePath))
//
//            }else{
//                self.babyImageView.image = UIImage(named: "baby")!
//            }

            //babyid
            let baby_id = Dict.baby_id
            _APP_MANAGER.setSelectedBabyid(babyid: baby_id)
            _APP_MANAGER.SaveBabyProfileForApp()
             getOnboardingData(isReloadTable: false)
             self.drop_Action(self)

            }


    }
       func tableView(_ tableView: UITableView, didDeselectRowAt indexPath: IndexPath) {
        
//        if tableView == droptable {
//        droptable.cellForRow(at: indexPath)?.accessoryType = .none
//        droptable.cellForRow(at: indexPath)?.tintColor = #colorLiteral(red: 0.8431372549, green: 0.2862745098, blue: 0.5764705882, alpha: 1)
//        }

    }
       
    func calcAge(birthday: String) -> (Int,Int,Int) {
        let dateFormater = DateFormatter()
        dateFormater.dateFormat = "MMMM dd, yyyy"
        dateFormater.timeZone = TimeZone(abbreviation: "UTC")
        let birthdayDate = dateFormater.date(from: birthday)
        let calendar: NSCalendar! = NSCalendar(calendarIdentifier: .gregorian)
        let now = Date()
        let calcAge = calendar.components([.year,.month,.day], from: birthdayDate!, to: now, options: [])
//        let age = calcAge.year
//        let Month = calcAge.month
//        let Days = calcAge.day

        return (calcAge.year!, calcAge.month!, calcAge.day!)
    }
    
    @IBAction func cancel_Action(_ sender: Any) {
       // consistency_View.isHidden = true
        backBtn.isHidden = true
//        diaper_View.isHidden = true
//        diaperChange_View.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    @IBAction func done_Action(_ sender: Any) {
//        consistency_View.isHidden = true
//        diaper_View.isHidden = false
        backBtn.isHidden = false
    }
    @IBAction func cross_newEvent(_ sender: Any) {
       // EventView.isHidden = true
        backBtn.isHidden = true
        backView.isHidden = true
        //selectEventView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    
       @objc func moveView() {
        
        //selectEventView.isHidden = false
        backBtn.isHidden = false
        //newEvent.isHidden = true
        
       }
    
    @IBAction func close_medicineView(_ sender: Any) {
        
        //medicine_View.isHidden = true
        backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    
    @IBAction func profile_View(_ sender: Any) {
        
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

        let VC = storyBoard.instantiateViewController(withIdentifier: "ProfileVC") as! ProfileVC
        VC.babyProfileDict = babyProfileDict
        VC.babyCount = arrOnboarding.count
        self.navigationController?.pushViewController(VC, animated: true)

        
        
    }
    @IBAction func notofication_Action(_ sender: Any) {
        
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

//        let VC = storyBoard.instantiateViewController(withIdentifier: "NotificationVC") as! NotificationVC
//        self.navigationController?.pushViewController(VC, animated: true)
        //vinay here-
        let VC = storyBoard.instantiateViewController(withIdentifier: "Grow_LearnVC") as! Grow_LearnVC
        self.navigationController?.pushViewController(VC, animated: true)

    }
    @objc func OpenDatePickerSheet() {
        //datePickerView.isHidden = false
        back_Dropdown.isHidden = false
    }
    
        @objc func FeedTableCell(feed_id:Int64){
            let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

            let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                            
            {
                (alert: UIAlertAction!) -> Void in
                let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this event?", preferredStyle: .alert)
                alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
                alertmessage.addAction(UIAlertAction(title: "Delete", style: .default, handler: { (alert: UIAlertAction!) -> Void in
                    print("Delete data")
                    
                    let FeedingModel = FeedingViewModel()
                    FeedingModel.feeding_id = feed_id
                    
                    FeedingModel.deleteFeedInfo()
                    self.showSnackBarAlert(messageStr: "DATA DELETED SUCCESSFULLY")
                    self.getAllActivities()
                }))

                self.present(alertmessage, animated: true, completion: nil)
                print("Delete")
                

            })
            saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")



            let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
            {
                (alert: UIAlertAction!) -> Void in
                print("Edit")
                self.backBtn.isHidden = false
                //self.feedingView.isHidden = false
               // self.feedingTable.isHidden = false
                self.tabBarController?.tabBar.isHidden = true

    //            self.backView.isHidden = false
    //            self.ContainerView.isHidden = false
    //            self.view.addSubview(self.backView)
    //            self.backView.addSubview(self.ContainerView)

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
        @objc func BreastTableCell(breastFeed_id:Int64){
            let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

            let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                            
            {
                (alert: UIAlertAction!) -> Void in
                let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this event?", preferredStyle: .alert)
                alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
                alertmessage.addAction(UIAlertAction(title: "Delete", style: .default, handler: { (alert: UIAlertAction!) -> Void in

                    let BreastFeedModel = BreastFeedViewModel()
                    BreastFeedModel.breastfeed_id = breastFeed_id
                    
                    BreastFeedModel.deleteInfo()
                    self.showSnackBarAlert(messageStr: "DATA DELETED SUCCESSFULLY")
                    self.getAllActivities()
                }))

                self.present(alertmessage, animated: true, completion: nil)
                print("Delete")
                

            })
            saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")



            let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
            {
                (alert: UIAlertAction!) -> Void in
                print("Edit")
                self.backBtn.isHidden = false
                //self.breastFeedView.isHidden = false
                //self.breastTableView.isHidden = false
                self.tabBarController?.tabBar.isHidden = true

    //            self.backView.isHidden = false
    //            self.ContainerView.isHidden = false
    //            self.view.addSubview(self.backView)
    //            self.backView.addSubview(self.ContainerView)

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

        @objc func DiaperTableCell(diaperid:Int64){
            let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

            let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                            
            {
                (alert: UIAlertAction!) -> Void in
                let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this event?", preferredStyle: .alert)
                alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
                alertmessage.addAction(UIAlertAction(title: "Delete", style: .default, handler: { (alert: UIAlertAction!) -> Void in
                    
                    print("Delete data")

                let DiaperModel = DiaperViewModel()
                DiaperModel.diaper_id = diaperid
                
                DiaperModel.deleteDiaperInfo()
                self.showSnackBarAlert(messageStr: "DATA DELETED SUCCESSFULLY")
                self.getAllActivities()
            }))

                self.present(alertmessage, animated: true, completion: nil)
                print("Delete")
                

            })
            saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")



            let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
            {
                (alert: UIAlertAction!) -> Void in
                print("Edit")
                self.backBtn.isHidden = false
                //self.diaper_View.isHidden = false
                self.tabBarController?.tabBar.isHidden = true

    //            self.backView.isHidden = false
    //            self.ContainerView.isHidden = false
    //            self.view.addSubview(self.backView)
    //            self.backView.addSubview(self.ContainerView)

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
    @objc func IllnessTableCell(visitInfo_id:Int64){
            let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

            let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                            
            {
                (alert: UIAlertAction!) -> Void in
                let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this event?", preferredStyle: .alert)
                alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
                alertmessage.addAction(UIAlertAction(title: "Delete", style: .destructive, handler: {
                    
                    (alert: UIAlertAction!) -> Void in
                    print("Delete Event")

                    let Model = Other_Visit_infoViewModel()
                    Model.visitInfo_id = visitInfo_id
                    
                    Model.deleteOtherVisitInfo()
                    self.showSnackBarAlert(messageStr: "DATA DELETED SUCCESSFULLY")
                    self.getAllActivities()
                    
                }))

                self.present(alertmessage, animated: true, completion: nil)
                print("Delete")
                

            })
            saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")



            let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
            {
                (alert: UIAlertAction!) -> Void in
                print("Edit")
                self.backBtn.isHidden = false
                //self.injury_visitView.isHidden = false
                self.tabBarController?.tabBar.isHidden = true

    //            self.backView.isHidden = false
    //            self.ContainerView.isHidden = false
    //            self.view.addSubview(self.backView)
    //            self.backView.addSubview(self.ContainerView)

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
        @objc func TableCell(){
            let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

            let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                            
            {
                (alert: UIAlertAction!) -> Void in
                let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this event?", preferredStyle: .alert)
                alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
                alertmessage.addAction(UIAlertAction(title: "Delete", style: .default, handler: nil))

                self.present(alertmessage, animated: true, completion: nil)
                print("Delete")
                

            })
            saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")



            let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
            {
                (alert: UIAlertAction!) -> Void in
                print("Edit")
                self.backBtn.isHidden = false
                //self.diaper_View.isHidden = false
                self.tabBarController?.tabBar.isHidden = true

    //            self.backView.isHidden = false
    //            self.ContainerView.isHidden = false
    //            self.view.addSubview(self.backView)
    //            self.backView.addSubview(self.ContainerView)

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
        
    @objc func MedicineTableCell(medication_Id:Int64){
            let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

            let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                            
            {
                (alert: UIAlertAction!) -> Void in
                let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this event?", preferredStyle: .alert)
                alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
                alertmessage.addAction(UIAlertAction(title: "Delete", style: .destructive, handler: {
                    
                    (alert: UIAlertAction!) -> Void in
                    print("Delete Event")
                    let model = MedicationViewModel()
                    model.medication_Id =  medication_Id
                    
                    model.deleteMedicine()
                    self.showSnackBarAlert(messageStr: "DATA DELETED SUCCESSFULLY")
                    self.getAllActivities()
                    
                }))

                self.present(alertmessage, animated: true, completion: nil)
                print("Delete")
                

            })
            saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")



            let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
            {
                (alert: UIAlertAction!) -> Void in
                print("Edit")
                self.backBtn.isHidden = false
                //self.vaccineView.isHidden = false
                self.tabBarController?.tabBar.isHidden = true

    //            self.backView.isHidden = false
    //            self.ContainerView.isHidden = false
    //            self.view.addSubview(self.backView)
    //            self.backView.addSubview(self.ContainerView)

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
    
    func deleteItemFromPath(fileUrl:URL) {
        do {
            try FileManager.default.removeItem(at: fileUrl)
            print("deleted file:",fileUrl)
        } catch {
            print("Could not delete file: \(error)")
        }
    }
    @objc func EventTableCell(event_Dict:NSDictionary){
            let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

            let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                            
            {
                (alert: UIAlertAction!) -> Void in
                let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this event?", preferredStyle: .alert)
                alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
                alertmessage.addAction(UIAlertAction(title: "Delete", style: .destructive, handler: {
                    
                    (alert: UIAlertAction!) -> Void in
                    print("Delete Event")
                    let EventModel = EventViewModel()
                    EventModel.event_id =  event_Dict["event_id"] as? Int64
                    
                    let isVideoEvent = event_Dict["isVideoEvent"] as! Bool
                    if isVideoEvent {
                        let Url = URL(string: event_Dict["event_Video"] as! String)
                        self.deleteItemFromPath(fileUrl: Url!)
                    }else{
                        let Url = URL(string: event_Dict["event_Image"] as! String)
                        self.deleteItemFromPath(fileUrl: Url!)
                    }
                    EventModel.deleteEvent()
                    self.showSnackBarAlert(messageStr: "EVENT DELETED SUCCESSFULLY")
                    self.getAllActivities()
                    
                }))

                self.present(alertmessage, animated: true, completion: nil)
                print("Delete")
                

            })
            saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")



            let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
            {
                (alert: UIAlertAction!) -> Void in
                print("Edit")
                self.backBtn.isHidden = false
                //self.EventView.isHidden = false
                self.tabBarController?.tabBar.isHidden = true

    //            self.backView.isHidden = false
    //            self.ContainerView.isHidden = false
    //            self.view.addSubview(self.backView)
    //            self.backView.addSubview(self.ContainerView)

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
        @objc func GrowthTableCell(){
            let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

            let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                            
            {
                (alert: UIAlertAction!) -> Void in
                let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this event?", preferredStyle: .alert)
                alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
                alertmessage.addAction(UIAlertAction(title: "Delete", style: .default, handler: nil))

                self.present(alertmessage, animated: true, completion: nil)
                print("Delete")
                

            })
            saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")



            let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
            {
                (alert: UIAlertAction!) -> Void in
                print("Edit")
                let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

                let VC = storyBoard.instantiateViewController(withIdentifier: "growthVC") as! growthVC
                self.navigationController?.pushViewController(VC, animated: true)
                self.tabBarController?.tabBar.isHidden = true

    //            self.backView.isHidden = false
    //            self.ContainerView.isHidden = false
    //            self.view.addSubview(self.backView)
    //            self.backView.addSubview(self.ContainerView)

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


        @objc func MedicineTableCell(){
            let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

            let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                            
            {
                (alert: UIAlertAction!) -> Void in
                let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this event?", preferredStyle: .alert)
                alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
                alertmessage.addAction(UIAlertAction(title: "Delete", style: .default, handler: nil))

                self.present(alertmessage, animated: true, completion: nil)
                print("Delete")
                

            })
            saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")



            let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
            {
                (alert: UIAlertAction!) -> Void in
                print("Edit")
                self.backBtn.isHidden = false
                //self.diaper_View.isHidden = false
                self.tabBarController?.tabBar.isHidden = true

    //            self.backView.isHidden = false
    //            self.ContainerView.isHidden = false
    //            self.view.addSubview(self.backView)
    //            self.backView.addSubview(self.ContainerView)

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






        @objc func SleepTableCell(sleep_id:Int64){
            let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

            let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                            
            {
                (alert: UIAlertAction!) -> Void in
                let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this event?", preferredStyle: .alert)
                alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
                alertmessage.addAction(UIAlertAction(title: "Delete", style: .default, handler: { (alert: UIAlertAction!) -> Void in
                    print("Delete sleep data")
                    
                    let SleepModel = SleepViewModel()
                    SleepModel.sleep_id = sleep_id
                    
                    SleepModel.deleteSleepInfo()
                    self.showSnackBarAlert(messageStr: "DATA DELETED SUCCESSFULLY")
                    self.getAllActivities()
                    
                }))

                self.present(alertmessage, animated: true, completion: nil)
                print("Delete")
                

            })
            saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")



            let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
            {
                (alert: UIAlertAction!) -> Void in
                print("Edit")
                self.backBtn.isHidden = false
                //self.sleep_View.isHidden = false
                self.tabBarController?.tabBar.isHidden = true

    //            self.backView.isHidden = false
    //            self.ContainerView.isHidden = false
    //            self.view.addSubview(self.backView)
    //            self.backView.addSubview(self.ContainerView)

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

        @objc func PumpingTableCell(pumping_id:Int64){
            let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

            let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                            
            {
                (alert: UIAlertAction!) -> Void in
                let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this event?", preferredStyle: .alert)
                alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
                alertmessage.addAction(UIAlertAction(title: "Delete", style: .default, handler: { (alert: UIAlertAction!) -> Void in

                    let PumpingModel = PumpingViewModel()
                    PumpingModel.pumping_id = pumping_id
                    
                    PumpingModel.deletePumping()
                    self.showSnackBarAlert(messageStr: "DATA DELETED SUCCESSFULLY")
                    self.getAllActivities()
                }))

                self.present(alertmessage, animated: true, completion: nil)
                print("Delete")
                

            })
            saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")



            let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
            {
                (alert: UIAlertAction!) -> Void in
                print("Edit")
                self.backBtn.isHidden = false
                //self.pumpingView.isHidden = false
                self.tabBarController?.tabBar.isHidden = true

    //            self.backView.isHidden = false
    //            self.ContainerView.isHidden = false
    //            self.view.addSubview(self.backView)
    //            self.backView.addSubview(self.ContainerView)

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
    @objc func WellnessTableCell(wellness_id:Int64){
            let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

            let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                            
            {
                (alert: UIAlertAction!) -> Void in
                let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this event?", preferredStyle: .alert)
                alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
                alertmessage.addAction(UIAlertAction(title: "Delete", style: .destructive, handler: {
                    
                    (alert: UIAlertAction!) -> Void in
                    print("Delete Event")

                    let Model = Wellness_VisitViewModel()
                    Model.wellness_id = wellness_id
                    
                    Model.deleteWellnessInfo()
                    self.showSnackBarAlert(messageStr: "DATA DELETED SUCCESSFULLY")
                    self.getAllActivities()
                    
                }))

                self.present(alertmessage, animated: true, completion: nil)
                print("Delete")
                

            })
            saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")



            let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
            {
                (alert: UIAlertAction!) -> Void in
                print("Edit")
                self.backBtn.isHidden = false
                //self.WellnessView.isHidden = false
                self.tabBarController?.tabBar.isHidden = true

    //            self.backView.isHidden = false
    //            self.ContainerView.isHidden = false
    //            self.view.addSubview(self.backView)
    //            self.backView.addSubview(self.ContainerView)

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

    @objc func OpenGallery() {

        //imagePicker.delegate = self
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
//            imagePicker = UIImagePickerController()
//            imagePicker.delegate = self
//            imagePicker.sourceType = UIImagePickerController.SourceType.camera;
//            imagePicker.allowsEditing = true
//            self.present(imagePicker, animated: true, completion: nil)
        }
    }


    func addImageOnTapped(){

        if UIImagePickerController.isSourceTypeAvailable(UIImagePickerController.SourceType.photoLibrary){
//            imagePicker = UIImagePickerController()
//             imagePicker.delegate = self
//            imagePicker.sourceType = UIImagePickerController.SourceType.photoLibrary;
//            imagePicker.allowsEditing = true
//
//            self.present(imagePicker, animated: true, completion: nil)
        }

    }

    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {

        picker.dismiss(animated: true, completion: nil)

        if let image = info[UIImagePickerController.InfoKey.originalImage] as? UIImage {
            
//            if let cell: newEventCell1 = eventTable.cellForRow(at: IndexPath(row: 0, section: 0)) as? newEventCell1 {
//
//            cell.imageupload.image = image
//        }
      }
    }

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {

        //imagePicker.dismiss(animated: true, completion: nil)

    }

    @objc func buttonbtnlikePressed1(){
        let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

        let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                        
        {
            (alert: UIAlertAction!) -> Void in
            print("Delete")

        })
        saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")



        let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
        {
            (alert: UIAlertAction!) -> Void in
            print("Edit")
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


    @IBAction func feeding_action(_ sender: Any) {
        //feedingTable.isHidden = false
        //vinay here-
//        feedingView.isHidden = false
//
//        backSheet.isHidden = false
        backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
        self.presentFeeding(isEdit: false, editDict: nil)


    }
    @IBAction func crossAction(_ sender: Any) {
        backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
        //vinay here-
        addBtn.isHidden = false

    }

    @IBAction func cross_feedingSheet(_ sender: Any) {
        //feedingTable.isHidden = true
//        feedingView.isHidden = true
//
//        backSheet.isHidden = true
       backBtn.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }

}

class SegmentedControl1: UISegmentedControl {
    override func layoutSubviews() {
      super.layoutSubviews()
      layer.cornerRadius = self.bounds.size.height / 2.0
      layer.masksToBounds = true
      clipsToBounds = true

   }
}

extension InfoVC {
    
    //Event:
    func presentEventVC(isEdit:Bool,editDict:NSDictionary?)  {
        
        let storyBoard : UIStoryboard = UIStoryboard(name: "Event", bundle:nil)
        let controller = storyBoard.instantiateViewController(withIdentifier: "EventVC") as! EventVC
        controller.modalPresentationStyle = .fullScreen
        controller.isFromTimeLine = true
        controller.isEditFromTimeLine = isEdit
        if isEdit {
            controller.EditTimeLineDict = editDict as! [String : Any]
        }
        present(controller, animated: true, completion: nil)
        //vinay here-
        addBtn.isHidden = false
    }
    
    //Insights:
    func presentFeeding(isEdit:Bool,editDict:NSDictionary?)  {
        
        let storyBoard : UIStoryboard = UIStoryboard(name: "Insights", bundle:nil)
        let controller = storyBoard.instantiateViewController(withIdentifier: "FeedingChartVC") as! FeedingChartVC
        controller.modalPresentationStyle = .fullScreen
        controller.isFromTimeLine = true
        controller.isEditFromTimeLine = isEdit
        if isEdit {
            controller.EditTimeLineDict = editDict as! [String : Any]
        }
        present(controller, animated: true, completion: nil)
        //vinay here-
        addBtn.isHidden = false
        
    }
    
    func presentBreastFeeding(isEdit:Bool,editDict:NSDictionary?)  {
        
        let storyBoard : UIStoryboard = UIStoryboard(name: "Insights", bundle:nil)
        let controller = storyBoard.instantiateViewController(withIdentifier: "breastFeedVC") as! breastFeedVC
        controller.modalPresentationStyle = .fullScreen
        controller.isFromTimeLine = true
        controller.isEditFromTimeLine = isEdit
        if isEdit {
            controller.EditTimeLineDict = editDict as! [String : Any]
        }
        present(controller, animated: true, completion: nil)
        //vinay here-
        addBtn.isHidden = false
        
    }
    
    func presentPumping(isEdit:Bool,editDict:NSDictionary?)  {
        
        let storyBoard : UIStoryboard = UIStoryboard(name: "Insights", bundle:nil)
        let controller = storyBoard.instantiateViewController(withIdentifier: "pumpingVC") as! pumpingVC
        controller.modalPresentationStyle = .fullScreen
        controller.isFromTimeLine = true
        controller.isEditFromTimeLine = isEdit
        if isEdit {
            controller.EditTimeLineDict = editDict as! [String : Any]
        }
        present(controller, animated: true, completion: nil)
        //vinay here-
        addBtn.isHidden = false
        
    }
    
    func presentDiaper(isEdit:Bool,editDict:NSDictionary?)  {
        
        let storyBoard : UIStoryboard = UIStoryboard(name: "Insights", bundle:nil)
        let controller = storyBoard.instantiateViewController(withIdentifier: "diaperVC") as! diaperVC
        controller.modalPresentationStyle = .fullScreen
        controller.isFromTimeLine = true
        controller.isEditFromTimeLine = isEdit
        if isEdit {
            controller.EditTimeLineDict = editDict as! [String : Any]
        }
        present(controller, animated: true, completion: nil)
        //vinay here-
        addBtn.isHidden = false
        
    }
    
    func presentSleeping(isEdit:Bool,editDict:NSDictionary?)  {
        
        let storyBoard : UIStoryboard = UIStoryboard(name: "Insights", bundle:nil)
        let controller = storyBoard.instantiateViewController(withIdentifier: "SleepVC") as! SleepVC
        controller.modalPresentationStyle = .fullScreen
        controller.isFromTimeLine = true
        controller.isEditFromTimeLine = isEdit
        if isEdit {
            controller.EditTimeLineDict = editDict as! [String : Any]
        }
        present(controller, animated: true, completion: nil)
        //vinay here-
        addBtn.isHidden = false
        
    }
    
    func presentGrowth(isEdit:Bool,editDict:NSDictionary?)  {

        let storyBoard : UIStoryboard = UIStoryboard(name: "Insights", bundle:nil)
        if isEdit {

        }else{
            let controller = storyBoard.instantiateViewController(withIdentifier: "growthVC") as! growthVC
            controller.modalPresentationStyle = .fullScreen
            controller.isFromTimeLine = true
            present(controller, animated: true, completion: nil)
        }
        //vinay here-
        addBtn.isHidden = false
    }
    
    func presentGrowth_Weight(isEdit:Bool,editDict:NSDictionary?)  {
        
        let storyBoard : UIStoryboard = UIStoryboard(name: "Insights", bundle:nil)
            let controller = storyBoard.instantiateViewController(withIdentifier: "weightVC") as! weightVC
            controller.modalPresentationStyle = .fullScreen
            controller.isFromTimeLine = true
            controller.isEditFromTimeLine = isEdit
            if isEdit {
                controller.EditTimeLineDict = editDict as! [String : Any]
            }
            present(controller, animated: true, completion: nil)
        //vinay here-
        addBtn.isHidden = false

    }
    
    func presentGrowth_Height(isEdit:Bool,editDict:NSDictionary?)  {
        
        let storyBoard : UIStoryboard = UIStoryboard(name: "Insights", bundle:nil)
            let controller = storyBoard.instantiateViewController(withIdentifier: "historyVC") as! historyVC
            controller.modalPresentationStyle = .fullScreen
            controller.isFromTimeLine = true
            controller.isEditFromTimeLine = isEdit
            if isEdit {
                controller.EditTimeLineDict = editDict as! [String : Any]
            }
            present(controller, animated: true, completion: nil)
        //vinay here-
        addBtn.isHidden = false

    }
    
    func presentGrowth_Head(isEdit:Bool,editDict:NSDictionary?)  {
        
        let storyBoard : UIStoryboard = UIStoryboard(name: "Insights", bundle:nil)
            let controller = storyBoard.instantiateViewController(withIdentifier: "headVC") as! headVC
            controller.modalPresentationStyle = .fullScreen
            controller.isFromTimeLine = true
            controller.isEditFromTimeLine = isEdit
            if isEdit {
                controller.EditTimeLineDict = editDict as! [String : Any]
            }
            present(controller, animated: true, completion: nil)
        //vinay here-
        addBtn.isHidden = false

    }
    
    //Health:
    func presentWellnessVisit(isEdit:Bool,editDict:NSDictionary?)  {
        
        let storyBoard : UIStoryboard = UIStoryboard(name: "Health", bundle:nil)
        let controller = storyBoard.instantiateViewController(withIdentifier: "HealthCellVC") as! HealthCellVC
        controller.modalPresentationStyle = .fullScreen
        controller.isFromTimeLine = true
        controller.isEditFromTimeLine = isEdit
        if isEdit {
            controller.EditTimeLineDict = editDict as! [String : Any]
        }
        
        present(controller, animated: true, completion: nil)
        //vinay here-
        addBtn.isHidden = false
        
    }
    
    func presentIllnessVisit(isEdit:Bool,editDict:NSDictionary?)  {
        
        let storyBoard : UIStoryboard = UIStoryboard(name: "Health", bundle:nil)
        let controller = storyBoard.instantiateViewController(withIdentifier: "InjuryVisitVC") as! InjuryVisitVC
        controller.modalPresentationStyle = .fullScreen
        controller.isFromTimeLine = true
        controller.isEditFromTimeLine = isEdit
        if isEdit {
                controller.EditTimeLineDict = editDict as! [String : Any]
        }
        present(controller, animated: true, completion: nil)
        //vinay here-
        addBtn.isHidden = false
        
    }
    
    func presentVaccine(isEdit:Bool,editDict:NSDictionary?)  {
        
        let storyBoard : UIStoryboard = UIStoryboard(name: "Health", bundle:nil)
        let controller = storyBoard.instantiateViewController(withIdentifier: "VaccinationVC") as! VaccinationVC
        controller.modalPresentationStyle = .fullScreen
        controller.isFromTimeLine = true
        present(controller, animated: true, completion: nil)
        //vinay here-
        addBtn.isHidden = false
        
    }
    
    
    func presentMedicine(isEdit:Bool,editDict:NSDictionary?)  {
        
        let storyBoard : UIStoryboard = UIStoryboard(name: "Health", bundle:nil)
            let controller = storyBoard.instantiateViewController(withIdentifier: "MedicinesVC") as! MedicinesVC
            controller.modalPresentationStyle = .fullScreen
            controller.isFromTimeLine = true
            controller.isEditFromTimeLine = isEdit
            if isEdit {
                controller.EditTimeLineDict = editDict as! [String : Any]
            }
            present(controller, animated: true, completion: nil)
        //vinay here-
        addBtn.isHidden = false

    }
    
    
    
}
