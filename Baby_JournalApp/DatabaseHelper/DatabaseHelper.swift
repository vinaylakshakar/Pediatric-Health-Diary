//
//  DatabaseHelper.swift
//  CoreDataPart1
//
//  Created by Yogesh Patel on 07/04/19.
//  Copyright © 2019 Yogesh Patel. All rights reserved.
//

import UIKit
import CoreData

class DatabaseHelper: NSObject {
    static let shareInstance = DatabaseHelper()
    let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext

    //MARK:For Login
    func saveLoginData(LoginModelDict: [String:String]){
        let SignIn = NSEntityDescription.insertNewObject(forEntityName: "SignIn", into: context) as! SignIn
        SignIn.email = LoginModelDict["email"]
        SignIn.user_image = LoginModelDict["user_image"]
        
        do{
            try context.save()
        }catch let err{
            print("Onboarding save error :- \(err.localizedDescription)")
        }
    }
    
    func getLoginData() -> [SignIn]{
        var LoginData = [SignIn]()
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "SignIn")
        fetchRequest.returnsObjectsAsFaults = false
        do{
            LoginData = try context.fetch(fetchRequest) as! [SignIn]
        }catch let err{
            print("Error in SignIn fetch :- \(err.localizedDescription)")
        }
        return LoginData
    }
    
    
    //MARK:For Onboarding
    func saveOnboardingData(OnboardingDict: [String:Any]){
        
        print("OnboardingDict-",OnboardingDict)
        
        let Onboarding = NSEntityDescription.insertNewObject(forEntityName: "Onboarding", into: context) as! Onboarding
        
        Onboarding.sex = OnboardingDict["sex"] as? String
        Onboarding.birth_date = OnboardingDict["birth_date"] as? String
        Onboarding.birth_time = OnboardingDict["birth_time"] as? String
        Onboarding.birth_mode = OnboardingDict["birth_mode"] as? String
        Onboarding.born_hospital = OnboardingDict["born_hospital"] as? String
        Onboarding.baby_name = OnboardingDict["baby_name"] as? String
        Onboarding.baby_id = OnboardingDict["baby_id"] as? Int64 ?? 0
        Onboarding.baby_profileImage = OnboardingDict["baby_profileImage"] as? String
        Onboarding.birth_weight_kg = OnboardingDict["birth_weight_kg"] as? Float ?? 0.00
        Onboarding.birth_weight_lbs = OnboardingDict["birth_weight_lbs"] as? Float ?? 0.00
        Onboarding.isWeight_kg = OnboardingDict["isWeight_kg"] as? Bool ?? false
        Onboarding.baby_length_cm = OnboardingDict["baby_length_cm"] as? Float ?? 0.00
        Onboarding.baby_length_inch = OnboardingDict["baby_length_inch"] as? Float ?? 0.00
        Onboarding.isLength_cm = OnboardingDict["isLength_cm"] as? Bool ?? false
        //Onboarding.baby_headCircumference = OnboardingDict["baby_headCircumference"] as? Float ?? 0
        Onboarding.isCircumference_cm = OnboardingDict["isCircumference_cm"] as? Bool ?? false
        Onboarding.baby_Circumference_cm = OnboardingDict["baby_Circumference_cm"] as? Float ?? 0.00
        Onboarding.baby_Circumference_inc = OnboardingDict["baby_Circumference_inc"] as? Float ?? 0.00
        Onboarding.baby_footPrintImage = OnboardingDict["baby_footPrintImage"] as? String
        Onboarding.baby_birthCertificateImage = OnboardingDict["baby_birthCertificateImage"] as? String
        
        Onboarding.blood_type = OnboardingDict["blood_type"] as? String
        Onboarding.is_opt_for_card_bloodBanking = OnboardingDict["is_opt_for_card_bloodBanking"] as? Bool ?? false
        Onboarding.blood_bank_location = OnboardingDict["blood_bank_location"] as? String
        Onboarding.is_passed_for_HearingScreening = OnboardingDict["is_passed_for_HearingScreening"] as? Bool ?? false
        Onboarding.is_normal_for_NewBornScreen = OnboardingDict["is_normal_for_NewBornScreen"] as? Bool ?? false
        
        
        do{
            try context.save()
        }catch let err{
            print("Onboarding save error :- \(err.localizedDescription)")
        }
    }
    
    func getOnboardingData() -> [Onboarding]{
        var arrOnboarding = [Onboarding]()
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Onboarding")
        fetchRequest.returnsObjectsAsFaults = false
        do{
            arrOnboarding = try context.fetch(fetchRequest) as! [Onboarding]
        }catch let err{
            print("Error in college fetch :- \(err.localizedDescription)")
        }
        return arrOnboarding
    }

    
    func editOnboardingData(OnboardingDict: [String:Any],baby_id: Int64){

        let Onboarding = self.getOnboardingData()
        let index = Onboarding.firstIndex(where: { $0.baby_id == baby_id })
        
        Onboarding[index!].sex = OnboardingDict["sex"] as? String
        Onboarding[index!].birth_date = OnboardingDict["birth_date"] as? String
        Onboarding[index!].birth_time = OnboardingDict["birth_time"] as? String
        Onboarding[index!].birth_mode = OnboardingDict["birth_mode"] as? String
        Onboarding[index!].born_hospital = OnboardingDict["born_hospital"] as? String
        Onboarding[index!].baby_name = OnboardingDict["baby_name"] as? String
        Onboarding[index!].baby_profileImage = OnboardingDict["baby_profileImage"] as? String
        Onboarding[index!].birth_weight_kg = OnboardingDict["birth_weight_kg"] as? Float ?? 0
        Onboarding[index!].birth_weight_lbs = OnboardingDict["birth_weight_lbs"] as? Float ?? 0
        Onboarding[index!].isWeight_kg = OnboardingDict["isWeight_kg"] as? Bool ?? false
        Onboarding[index!].baby_length_cm = OnboardingDict["baby_length_cm"] as? Float ?? 0
        Onboarding[index!].baby_length_inch = OnboardingDict["baby_length_inch"] as? Float ?? 0
        Onboarding[index!].isLength_cm = OnboardingDict["isLength_cm"] as? Bool ?? false
        //Onboarding[index!].baby_headCircumference = OnboardingDict["baby_headCircumference"] as? Float ?? 0
        Onboarding[index!].isCircumference_cm = OnboardingDict["isCircumference_cm"] as? Bool ?? false
        Onboarding[index!].baby_Circumference_cm = OnboardingDict["baby_Circumference_cm"] as? Float ?? 0
        Onboarding[index!].baby_Circumference_inc = OnboardingDict["baby_Circumference_inc"] as? Float ?? 0
        Onboarding[index!].baby_footPrintImage = OnboardingDict["baby_footPrintImage"] as? String
        Onboarding[index!].baby_birthCertificateImage = OnboardingDict["baby_birthCertificateImage"] as? String
        
        Onboarding[index!].blood_type = OnboardingDict["blood_type"] as? String
        Onboarding[index!].is_opt_for_card_bloodBanking = OnboardingDict["is_opt_for_card_bloodBanking"] as? Bool ?? false
        Onboarding[index!].blood_bank_location = OnboardingDict["blood_bank_location"] as? String
        Onboarding[index!].is_passed_for_HearingScreening = OnboardingDict["is_passed_for_HearingScreening"] as? Bool ?? false
        Onboarding[index!].is_normal_for_NewBornScreen = OnboardingDict["is_normal_for_NewBornScreen"] as? Bool ?? false

        do{
            try context.save()
        }catch{
            print("error in edit data")
        }
    }
    
    func deleteOnboardingData(baby_id: Int64){
        var Onboarding = self.getOnboardingData() // GetData
        let index = Onboarding.firstIndex(where: { $0.baby_id == baby_id })// Remove From Coredata
        context.delete(Onboarding[index!]) // Remove From Coredata
        Onboarding.remove(at: index!) // Remove in array college
        
        do{
            try context.save()
        }catch let err{
            print("delete deleteOnboardingData data :- \(err.localizedDescription)")
        }
    }
    
    func getAllOnboardingData() -> [OnboardingViewModel]{
        var OnboardingData = [OnboardingViewModel]()
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Onboarding")
        do{
            OnboardingData = try context.fetch(fetchRequest) as! [OnboardingViewModel]
        }catch let err{
            print("Error in college fetch :- \(err.localizedDescription)")
        }
        return OnboardingData
    }
    
    //MARK:For Event
    
    func saveEventData(EventModelDict: [String:Any]){

        let Event = NSEntityDescription.insertNewObject(forEntityName: "Event", into: context) as! Event
        Event.event_Image = EventModelDict["event_Image"] as? String
        Event.event_Date = EventModelDict["event_Date"] as? String
        Event.event_Time = EventModelDict["event_Time"] as? String
        Event.event_Video = EventModelDict["event_Video"] as? String
        Event.event_Title = EventModelDict["event_Title"] as? String
        Event.isVideoEvent = EventModelDict["isVideoEvent"] as! Bool
        Event.baby_id = EventModelDict["baby_id"] as! Int64
        Event.event_id = EventModelDict["event_id"] as! Int64

        do{
            try context.save()
        }catch let err{
            print(" save error :- \(err.localizedDescription)")
        }

    }
    
    func getEventData() -> [Event]{
        var EventData = [Event]()
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Event")
        print("selectedBabyid-",_APP_MANAGER.selectedBabyid)
        let predicate = NSPredicate(format: "baby_id == \(_APP_MANAGER.selectedBabyid)")
        fetchRequest.predicate = predicate
        fetchRequest.returnsObjectsAsFaults = false
        do{
            EventData = try context.fetch(fetchRequest) as! [Event]
        }catch let err{
            print("Error in EventData fetch :- \(err.localizedDescription)")
        }
        print("EventData-",EventData)
        return EventData
    }
    
    
    func deleteEventData(event_id: Int64){
        var EventData = self.getEventData() // GetData
        let index = EventData.firstIndex(where: { $0.event_id == event_id })
        context.delete(EventData[index!]) // Remove From Coredata
        EventData.remove(at: index!) // Remove in array college
        do{
            try context.save()
        }catch let err{
            print("delete EventData data :- \(err.localizedDescription)")
        }
        //return EventData
    }
    
    func editEventData(EventModelDict: [String:Any],event_id: Int64){
        let EventData = self.getEventData() // GetData
        let index = EventData.firstIndex(where: { $0.event_id == event_id })
        
        EventData[index!].event_Image = EventModelDict["event_Image"] as? String
        EventData[index!].event_Date = EventModelDict["event_Date"] as? String
        EventData[index!].event_Time = EventModelDict["event_Time"] as? String
        EventData[index!].event_Video = EventModelDict["event_Video"] as? String
        EventData[index!].event_Title = EventModelDict["event_Title"] as? String
        EventData[index!].isVideoEvent = EventModelDict["isVideoEvent"] as! Bool
        
        do{
            try context.save()
        }catch{
            print("error in edit data")
        }
        //return EventData
    }
    
    //MARK:For Event Gallery
    
    func saveEventGallery(EventGalleryModelDict: [String:Any]){

        let Event_Gallery = NSEntityDescription.insertNewObject(forEntityName: "Event_Gallery", into: context) as! Event_Gallery
        Event_Gallery.gallery_Image = EventGalleryModelDict["gallery_Image"] as? String
        Event_Gallery.gallery_Video = EventGalleryModelDict["gallery_Video"] as? String
        Event_Gallery.isVideoSelected = EventGalleryModelDict["isVideoSelected"] as! Bool
        Event_Gallery.baby_id = EventGalleryModelDict["baby_id"] as! Int64
        Event_Gallery.event_id = EventGalleryModelDict["event_id"] as! Int64
        Event_Gallery.gallery_id = EventGalleryModelDict["gallery_id"] as! Int64

        do{
            try context.save()
        }catch let err{
            print(" save error :- \(err.localizedDescription)")
        }

    }
    
    func getEventGallery(event_id: Int64) -> [Event_Gallery]{
        var EventGallery = [Event_Gallery]()
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Event_Gallery")
        //print("selectedBabyid-",_APP_MANAGER.selectedBabyid)
        let predicate = NSPredicate(format: "event_id == \(event_id)")
        fetchRequest.predicate = predicate
        fetchRequest.returnsObjectsAsFaults = false
        do{
            EventGallery = try context.fetch(fetchRequest) as! [Event_Gallery]
        }catch let err{
            print("Error in EventData fetch :- \(err.localizedDescription)")
        }

        return EventGallery
    }
    
    
    func deleteEventGallery(gallery_id: Int64,event_id: Int64){
        var EventGallery = self.getEventGallery(event_id: event_id) // GetData
        let index = EventGallery.firstIndex(where: { $0.gallery_id == gallery_id })
        context.delete(EventGallery[index!]) // Remove From Coredata
        EventGallery.remove(at: index!) // Remove in array college
        do{
            try context.save()
        }catch let err{
            print("delete EventData data :- \(err.localizedDescription)")
        }
       // return EventGallery
    }
//    
//    func editEventData(EventModelDict: [String:Any],event_id: Int64){
//        let EventData = self.getEventData() // GetData
//        let index = EventData.firstIndex(where: { $0.event_id == event_id })
//        
//        EventData[index!].event_Image = EventModelDict["event_Image"] as? String
//        EventData[index!].event_Date = EventModelDict["event_Date"] as? String
//        EventData[index!].event_Time = EventModelDict["event_Time"] as? String
//        EventData[index!].event_Video = EventModelDict["event_Video"] as? String
//        EventData[index!].event_Title = EventModelDict["event_Title"] as? String
//        EventData[index!].isVideoEvent = EventModelDict["isVideoEvent"] as! Bool
//        
//        do{
//            try context.save()
//        }catch{
//            print("error in edit data")
//        }
//        //return EventData
//    }
    
    //MARK:For Medication
    
    func saveMedicineData(MedicationModelDict: [String:Any]){

        let Medicine = NSEntityDescription.insertNewObject(forEntityName: "Medication", into: context) as! Medication
        Medicine.medication_Name = MedicationModelDict["medication_Name"] as? String
        Medicine.medication_Dosage = MedicationModelDict["medication_Dosage"] as? String
        Medicine.medication_Date = MedicationModelDict["medication_Date"] as? String
        Medicine.medication_Time = MedicationModelDict["medication_Time"] as? String
        Medicine.medication_Note = MedicationModelDict["medication_Note"] as? String
        Medicine.medication_Id = (MedicationModelDict["medication_Id"] as! Int64)
        Medicine.baby_id = (MedicationModelDict["baby_id"] as! Int64)

        
        do{
            try context.save()
        }catch let err{
            print(" save error :- \(err.localizedDescription)")
        }

    }
    
    func getMedicineData() -> [Medication]{
        var MedicineData = [Medication]()
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Medication")
        print("selectedBabyid-",_APP_MANAGER.selectedBabyid)
        let predicate = NSPredicate(format: "baby_id == \(_APP_MANAGER.selectedBabyid)")
        fetchRequest.predicate = predicate
        fetchRequest.returnsObjectsAsFaults = false
        do{
            MedicineData = try context.fetch(fetchRequest) as! [Medication]
        }catch let err{
            print("Error in MedicineData fetch :- \(err.localizedDescription)")
        }
        return MedicineData
    }
    
    func deleteMedicineData(medicine_id: Int64){
        var MedicineData = self.getMedicineData() // GetData
        let index = MedicineData.firstIndex(where: { $0.medication_Id == medicine_id })
        context.delete(MedicineData[index!]) // Remove From Coredata
        MedicineData.remove(at: index!) // Remove in array college
        do{
            try context.save()
        }catch let err{
            print("delete Medicine data :- \(err.localizedDescription)")
        }
        //return MedicineData
    }
    
    func editMedicineData(MedicationModelDict: [String:Any],medicine_id: Int64){
        let MedicineData = self.getMedicineData() // GetData
        let index = MedicineData.firstIndex(where: { $0.medication_Id == medicine_id })
        
        MedicineData[index!].medication_Name = MedicationModelDict["medication_Name"] as? String
        MedicineData[index!].medication_Dosage = MedicationModelDict["medication_Dosage"] as? String
        MedicineData[index!].medication_Date = MedicationModelDict["medication_Date"] as? String
        MedicineData[index!].medication_Time = MedicationModelDict["medication_Time"] as? String
        MedicineData[index!].medication_Note = MedicationModelDict["medication_Note"] as? String
        
        do{
            try context.save()
        }catch{
            print("error in medicine data")
        }
        //return MedicineData
    }

    
    //MARK:For WellnessVisit

    
    func AddVisitData(WellnessVisitModelDict: [String:Any]){

        let DoctorVisit = NSEntityDescription.insertNewObject(forEntityName: "WellnessVisit", into: context) as! WellnessVisit
        DoctorVisit.wellness_newVisit_Image = WellnessVisitModelDict["wellness_newVisit_Image"] as? String
        DoctorVisit.wellness_newVisit_PediatricianName = WellnessVisitModelDict["wellness_newVisit_PediatricianName"] as? String
        DoctorVisit.wellness_newVisit_ReasonForVisit = WellnessVisitModelDict["wellness_newVisit_ReasonForVisit"] as? String
        DoctorVisit.wellness_newVisit_Notes = WellnessVisitModelDict["wellness_newVisit_Notes"] as? String
        DoctorVisit.wellness_newVisit_Date = WellnessVisitModelDict["wellness_newVisit_Date"] as? String
        DoctorVisit.wellness_newVisit_FollowUpVisitDate = (WellnessVisitModelDict["wellness_newVisit_FollowUpVisitDate"] as? String)
        DoctorVisit.wellness_visitInfo_Age_Months = (WellnessVisitModelDict["wellness_visitInfo_Age_Months"] as? String)
        DoctorVisit.wellness_visitInfo_Temperature = (WellnessVisitModelDict["wellness_visitInfo_Temperature"] as? String)
        DoctorVisit.wellness_VisitInfo_weight_lbs = (WellnessVisitModelDict["wellness_VisitInfo_weight_lbs"] as? Float ?? 0)
        DoctorVisit.wellness_VisitInfo_weight_kg = (WellnessVisitModelDict["wellness_VisitInfo_weight_kg"] as? Float ?? 0)
        DoctorVisit.isWeight_kg = WellnessVisitModelDict["isWeight_kg"] as? Bool ?? false

        DoctorVisit.wellness_visitInfo_HR = (WellnessVisitModelDict["wellness_visitInfo_HR"] as? String)
        DoctorVisit.wellness_visitInfo_RR = (WellnessVisitModelDict["wellness_visitInfo_RR"] as? String)
        DoctorVisit.wellness_visitInfo_PO = (WellnessVisitModelDict["wellness_visitInfo_PO"] as? String)
        DoctorVisit.wellness_VisitInfo_BP = (WellnessVisitModelDict["wellness_VisitInfo_BP"] as? String)
        DoctorVisit.wellness_visitInfo_time = (WellnessVisitModelDict["wellness_visitInfo_time"] as? String)
        DoctorVisit.baby_id = (WellnessVisitModelDict["baby_id"] as! Int64)
        DoctorVisit.wellness_id = (WellnessVisitModelDict["wellness_id"] as! Int64)

        
        do{
            try context.save()
        }catch let err{
            print(" save error :- \(err.localizedDescription)")
        }

    }
    func getVisitData() -> [WellnessVisit]{
        var DoctorVisitData = [WellnessVisit]()
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "WellnessVisit")
        print("selectedBabyid-",_APP_MANAGER.selectedBabyid)
        let predicate = NSPredicate(format: "baby_id == \(_APP_MANAGER.selectedBabyid)")
        fetchRequest.predicate = predicate
        fetchRequest.returnsObjectsAsFaults = false
        do{
            DoctorVisitData = try context.fetch(fetchRequest) as! [WellnessVisit]
        }catch let err{
            print("Error in VisitData fetch :- \(err.localizedDescription)")
        }
        return DoctorVisitData
    }
    
    func deleteVisitData(visit_id: Int64){
        var DoctorVisitData = self.getVisitData() // GetData
        let index = DoctorVisitData.firstIndex(where: { $0.wellness_id == visit_id })
        context.delete(DoctorVisitData[index!]) // Remove From Coredata
        DoctorVisitData.remove(at: index!) // Remove in array college
        do{
            try context.save()
        }catch let err{
            print("delete Visit data :- \(err.localizedDescription)")
        }
        //return VisitData
    }
    
    func editVisitData(WellnessVisitModelDict: [String:Any],visit_id: Int64){
        let DoctorVisitData = self.getVisitData() // GetData
        let index = DoctorVisitData.firstIndex(where: { $0.wellness_id == visit_id })
        
        DoctorVisitData[index!].wellness_newVisit_Image = WellnessVisitModelDict["wellness_newVisit_Image"] as? String
        DoctorVisitData[index!].wellness_newVisit_PediatricianName = WellnessVisitModelDict["wellness_newVisit_PediatricianName"] as? String
        DoctorVisitData[index!].wellness_newVisit_ReasonForVisit = WellnessVisitModelDict["wellness_newVisit_ReasonForVisit"] as? String
        DoctorVisitData[index!].wellness_newVisit_Notes = WellnessVisitModelDict["wellness_newVisit_Notes"] as? String
        DoctorVisitData[index!].wellness_newVisit_Date = WellnessVisitModelDict["wellness_newVisit_Date"] as? String
        DoctorVisitData[index!].wellness_newVisit_FollowUpVisitDate = WellnessVisitModelDict["wellness_newVisit_FollowUpVisitDate"] as? String
        DoctorVisitData[index!].wellness_visitInfo_Age_Months = WellnessVisitModelDict["wellness_visitInfo_Age_Months"] as? String
        DoctorVisitData[index!].wellness_visitInfo_Temperature = WellnessVisitModelDict["wellness_visitInfo_Temperature"] as? String
        DoctorVisitData[index!].isWeight_kg = WellnessVisitModelDict["isWeight_kg"] as? Bool ?? false
        DoctorVisitData[index!].wellness_VisitInfo_weight_kg = WellnessVisitModelDict["wellness_VisitInfo_weight_kg"] as? Float ?? 0
        DoctorVisitData[index!].wellness_VisitInfo_weight_lbs = WellnessVisitModelDict["wellness_VisitInfo_weight_lbs"] as? Float ?? 0

        DoctorVisitData[index!].wellness_visitInfo_HR = WellnessVisitModelDict["wellness_visitInfo_HR"] as? String
        DoctorVisitData[index!].wellness_visitInfo_RR = WellnessVisitModelDict["wellness_visitInfo_RR"] as? String
        DoctorVisitData[index!].wellness_visitInfo_PO = WellnessVisitModelDict["wellness_visitInfo_PO"] as? String
        DoctorVisitData[index!].wellness_VisitInfo_BP = WellnessVisitModelDict["wellness_VisitInfo_BP"] as? String
        DoctorVisitData[index!].wellness_visitInfo_time = WellnessVisitModelDict["wellness_visitInfo_time"] as? String

        
        do{
            try context.save()
        }catch{
            print("error in medicine data")
        }
        //return VisitData
    }


    
    
    //MARK:For OtherVisit


    func AddOtherVisitData(OtherVisitDict: [String:Any]){
        print("other visit-",OtherVisitDict)

        let DoctorVisit1 = NSEntityDescription.insertNewObject(forEntityName: "OtherVisit", into: context) as! OtherVisit
        DoctorVisit1.newVisit_Image = OtherVisitDict["newVisit_Image"] as? String
        DoctorVisit1.visitInfo_age_Months = (OtherVisitDict["visitInfo_age_Months"] as? String)
        DoctorVisit1.visitInfo_reason_for_Visit = OtherVisitDict["visitInfo_reason_for_Visit"] as? String
        DoctorVisit1.visitInfo_Notes = OtherVisitDict["visitInfo_Notes"] as? String
        DoctorVisit1.visitInfo_visit_Date = OtherVisitDict["visitInfo_visit_Date"] as? String
        DoctorVisit1.visitInfo_Temperature = (OtherVisitDict["visitInfo_Temperature"] as? String)
        DoctorVisit1.visitInfo_weight_kg = (OtherVisitDict["visitInfo_weight_kg"] as? Float ?? 0)
        DoctorVisit1.isWeight_kg = OtherVisitDict["isWeight_kg"] as? Bool ?? false

        DoctorVisit1.visitInfo_weight_lbs = (OtherVisitDict["visitInfo_weight_lbs"] as? Float ?? 0)

        DoctorVisit1.visitInfo_HR = (OtherVisitDict["visitInfo_HR"] as? String)
        DoctorVisit1.visitInfo_RR = (OtherVisitDict["visitInfo_RR"] as? String)
        DoctorVisit1.visitInfo_PO = (OtherVisitDict["visitInfo_PO"] as? String)
        DoctorVisit1.visitInfo_BP = (OtherVisitDict["visitInfo_BP"] as? String)
        DoctorVisit1.visitInfo_visit_Time = (OtherVisitDict["visitInfo_visit_Time"] as? String)
        DoctorVisit1.visitInfo_followup_Date = (OtherVisitDict["visitInfo_followup_Date"] as? String)
        DoctorVisit1.visitInfo_PediatricianName = (OtherVisitDict["visitInfo_PediatricianName"] as? String)

        DoctorVisit1.baby_id = (OtherVisitDict["baby_id"]) as! Int64
        DoctorVisit1.visitInfo_id = (OtherVisitDict["visitInfo_id"]) as! Int64

        
        do{
            try context.save()
        }catch let err{
            print(" save error :- \(err.localizedDescription)")
        }

    }
    func getImageFromInjuryVisit(wellness_id:Int64) -> [OtherVisit]{
        var DoctorOtherVisitData = [OtherVisit]()
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "OtherVisit")
//        print("selectedBabyid-",_APP_MANAGER.selectedBabyid)
        let predicate = NSPredicate(format: "visitInfo_id == \(wellness_id)")
        fetchRequest.predicate = predicate
        fetchRequest.returnsObjectsAsFaults = false
        do{
            DoctorOtherVisitData = try context.fetch(fetchRequest) as! [OtherVisit]
        }catch let err{
            print("Error in otherVisit fetch :- \(err.localizedDescription)")
        }
        return DoctorOtherVisitData
    }
    
    func getOtherVisitData() -> [OtherVisit]{
        var DoctorOtherVisitData = [OtherVisit]()
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "OtherVisit")
        print("selectedBabyid-",_APP_MANAGER.selectedBabyid)
        let predicate = NSPredicate(format: "baby_id == \(_APP_MANAGER.selectedBabyid)")
        fetchRequest.predicate = predicate
        fetchRequest.returnsObjectsAsFaults = false
        do{
            DoctorOtherVisitData = try context.fetch(fetchRequest) as! [OtherVisit]
        }catch let err{
            print("Error in otherVisit fetch :- \(err.localizedDescription)")
        }
        return DoctorOtherVisitData
    }
    
    func deleteOtherVisitData(Othervisit_id: Int64){
        var DoctorOtherVisitData = self.getOtherVisitData() // GetData
        let index = DoctorOtherVisitData.firstIndex(where: { $0.visitInfo_id == Othervisit_id })
        context.delete(DoctorOtherVisitData[index!]) // Remove From Coredata
        DoctorOtherVisitData.remove(at: index!) // Remove in array college
        do{
            try context.save()
        }catch let err{
            print("delete OtherVisit data :- \(err.localizedDescription)")
        }
        //return OtherVisitData
    }
    
    func getSingleVisitData(visitInfo_id: Int64) -> [OtherVisit]{
        var DoctorOtherVisitData = [OtherVisit]()
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "OtherVisit")
        let predicate = NSPredicate(format: "visitInfo_id == \(visitInfo_id)")
        fetchRequest.predicate = predicate
        fetchRequest.returnsObjectsAsFaults = false
        do{
            DoctorOtherVisitData = try context.fetch(fetchRequest) as! [OtherVisit]
        }catch let err{
            print("Error in otherVisit fetch :- \(err.localizedDescription)")
        }
        return DoctorOtherVisitData
    }
    
    func editOtherVisitData(OtherVisitDict: [String:Any],Othervisit_id: Int64){
        
        print("edit OtherVisitDict-",OtherVisitDict)
        let DoctorOtherVisitData = self.getOtherVisitData() // GetData
        let index = DoctorOtherVisitData.firstIndex(where: { $0.visitInfo_id == Othervisit_id })
        DoctorOtherVisitData[index!].visitInfo_PediatricianName = OtherVisitDict["visitInfo_PediatricianName"] as? String
        DoctorOtherVisitData[index!].newVisit_Image = OtherVisitDict["newVisit_Image"] as? String
        DoctorOtherVisitData[index!].visitInfo_age_Months = OtherVisitDict["visitInfo_age_Months"] as? String
        DoctorOtherVisitData[index!].visitInfo_reason_for_Visit = OtherVisitDict["visitInfo_reason_for_Visit"] as? String
        DoctorOtherVisitData[index!].visitInfo_Notes = OtherVisitDict["visitInfo_Notes"] as? String
        DoctorOtherVisitData[index!].visitInfo_visit_Date = OtherVisitDict["visitInfo_visit_Date"] as? String
        DoctorOtherVisitData[index!].visitInfo_age_Months = OtherVisitDict["visitInfo_age_Months"] as? String
        DoctorOtherVisitData[index!].visitInfo_Temperature = OtherVisitDict["visitInfo_Temperature"] as? String
        DoctorOtherVisitData[index!].visitInfo_weight_kg = OtherVisitDict["visitInfo_weight_kg"] as? Float ?? 0
        DoctorOtherVisitData[index!].visitInfo_weight_lbs = OtherVisitDict["visitInfo_weight_lbs"] as? Float ?? 0
        DoctorOtherVisitData[index!].isWeight_kg = OtherVisitDict["isWeight_kg"] as? Bool ?? false
        DoctorOtherVisitData[index!].visitInfo_HR = OtherVisitDict["visitInfo_HR"] as? String
        DoctorOtherVisitData[index!].visitInfo_RR = OtherVisitDict["visitInfo_RR"] as? String
        DoctorOtherVisitData[index!].visitInfo_PO = OtherVisitDict["visitInfo_PO"] as? String
        DoctorOtherVisitData[index!].visitInfo_BP = OtherVisitDict["visitInfo_BP"] as? String

        
        do{
            try context.save()
        }catch{
            print("error in medicine data")
        }
        //return OtherVisitData
    }



    //MARK:For Vaccination


    func AddVaccination(AddVaccineDict: [String:Any]){

        let VaccineData = NSEntityDescription.insertNewObject(forEntityName: "Vaccination", into: context) as! Vaccination
        VaccineData.vaccine_Date = AddVaccineDict["vaccine_Date"] as? String
        VaccineData.vaccine_Title = AddVaccineDict["vaccine_Title"] as? String
        VaccineData.baby_id = AddVaccineDict["baby_id"] as! Int64
        VaccineData.vaccine_id = AddVaccineDict["vaccine_id"] as! Int64
        VaccineData.timeStamp = AddVaccineDict["timeStamp"] as! Int64

        
        do{
            try context.save()
        }catch let err{
            print(" save error :- \(err.localizedDescription)")
        }

    }
    func getVaccinationData() -> [Vaccination]{
        var VaccineData = [Vaccination]()
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Vaccination")
        print("selectedBabyid-",_APP_MANAGER.selectedBabyid)
        let predicate = NSPredicate(format: "baby_id == \(_APP_MANAGER.selectedBabyid)")
        fetchRequest.predicate = predicate
        fetchRequest.returnsObjectsAsFaults = false
        do{
            VaccineData = try context.fetch(fetchRequest) as! [Vaccination]
        }catch let err{
            print("Error in FeedData fetch :- \(err.localizedDescription)")
        }
        return VaccineData
    }
    
    
    func deleteVaccinationData(Vaccine_id: Int64){
        var VaccineData = self.getVaccinationData() // GetData
        let index = VaccineData.firstIndex(where: { $0.vaccine_id == Vaccine_id })
        context.delete(VaccineData[index!]) // Remove From Coredata
        VaccineData.remove(at: index!) // Remove in array college
        do{
            try context.save()
        }catch let err{
            print("delete VaccineData data :- \(err.localizedDescription)")
        }
        //return VaccineData
    }
    
    func editVaccineData(AddVaccineDict: [String:Any],Vaccine_id: Int64){
        
        let VaccineData = self.getVaccinationData() // GetData
        let index = VaccineData.firstIndex(where: { $0.vaccine_id == Vaccine_id })
        
        VaccineData[index!].vaccine_Date = AddVaccineDict["vaccine_Date"] as? String
        VaccineData[index!].vaccine_Title = AddVaccineDict["vaccine_Title"] as? String
        VaccineData[index!].timeStamp = AddVaccineDict["timeStamp"] as! Int64
        do{
            try context.save()
        }catch{
            print("error in Vaccine data")
        }
    }

    
    //MARK:For Feeding

    func saveFeedingData(FeedModelDict: [String:Any]){
      print("feedModel",FeedModelDict)
        let FeedData = NSEntityDescription.insertNewObject(forEntityName: "Feeding", into: context) as! Feeding
        FeedData.baby_id = FeedModelDict["baby_id"] as! Int64
        FeedData.feeding_time = FeedModelDict["feeding_time"] as? String
        FeedData.feeding_date = FeedModelDict["feeding_date"] as? String
        FeedData.feeding_type = FeedModelDict["feeding_type"] as? String
        FeedData.feeding_source = FeedModelDict["feeding_source"] as? String
        FeedData.baby_id = FeedModelDict["baby_id"] as! Int64
        FeedData.feeding_id = FeedModelDict["feeding_id"] as! Int64
        FeedData.feeding_note = FeedModelDict["feeding_note"] as? String

        do{
            try context.save()
        }catch let err{
            print(" save error :- \(err.localizedDescription)")
        }

    }
    
    func getFeedData() -> [Feeding]{
        var Feed_getData = [Feeding]()
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Feeding")
        print("selectedBabyid-",_APP_MANAGER.selectedBabyid)
        let predicate = NSPredicate(format: "baby_id == \(_APP_MANAGER.selectedBabyid)")
        fetchRequest.predicate = predicate
        fetchRequest.returnsObjectsAsFaults = false
        do{
            Feed_getData = try context.fetch(fetchRequest) as! [Feeding]
        }catch let err{
            print("Error in FeedData fetch :- \(err.localizedDescription)")
        }
        return Feed_getData
    }
    
    
    func deleteFeedData(feed_id: Int64){
        var Feed_getData = self.getFeedData() // GetData
        let index = Feed_getData.firstIndex(where: { $0.feeding_id == feed_id })
        context.delete(Feed_getData[index!]) // Remove From Coredata
        Feed_getData.remove(at: index!) // Remove in array college
        do{
            try context.save()
        }catch let err{
            print("delete FeedData data :- \(err.localizedDescription)")
        }
        //return FeedData
    }
    
    func editFeedData(FeedModelDict: [String:Any],feed_id: Int64){
        
        let Feed_getData = self.getFeedData() // GetData
        let index = Feed_getData.firstIndex(where: { $0.feeding_id == feed_id })
        
        Feed_getData[index!].baby_id = FeedModelDict["baby_id"] as! Int64
        Feed_getData[index!].feeding_id = feed_id
        Feed_getData[index!].feeding_source = FeedModelDict["feeding_source"] as? String
        Feed_getData[index!].feeding_type = FeedModelDict["feeding_type"] as? String
        Feed_getData[index!].feeding_date = FeedModelDict["feeding_date"] as? String
        Feed_getData[index!].feeding_time = FeedModelDict["feeding_time"] as? String
        Feed_getData[index!].feeding_note = FeedModelDict["feeding_note"] as? String

        do{
            try context.save()
        }catch{
            print("error in feed data")
        }
    }
    //MARK:For BreastFeed

    func saveBreastFeedingData(BreastFeedModelDict: [String:Any]){
      print("BreastfeedModel",BreastFeedModelDict)
        let BreastFeedData = NSEntityDescription.insertNewObject(forEntityName: "BreastFeeding", into: context) as! BreastFeeding
        BreastFeedData.baby_id = BreastFeedModelDict["baby_id"] as! Int64
        BreastFeedData.breastfeed_date = BreastFeedModelDict["breastfeed_date"] as? String
        BreastFeedData.breastfeed_time = BreastFeedModelDict["breastfeed_time"] as? String
        BreastFeedData.breastfeed_note = BreastFeedModelDict["breastfeed_note"] as? String
        BreastFeedData.left_breast_time = BreastFeedModelDict["left_breast_time"] as? String
        BreastFeedData.right_breast_time = BreastFeedModelDict["right_breast_time"] as? String
        BreastFeedData.breastfeed_id = BreastFeedModelDict["breastfeed_id"] as! Int64
        
        do{
            try context.save()
        }catch let err{
            print(" save error :- \(err.localizedDescription)")
        }

    }

    func getBreastFeedData() -> [BreastFeeding]{
        
        var BreastFeed = [BreastFeeding]()
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "BreastFeeding")
        print("selectedBabyid-",_APP_MANAGER.selectedBabyid)
        let predicate = NSPredicate(format: "baby_id == \(_APP_MANAGER.selectedBabyid)")
        fetchRequest.predicate = predicate
        fetchRequest.returnsObjectsAsFaults = false
        do{
            BreastFeed = try context.fetch(fetchRequest) as! [BreastFeeding]
        }catch let err{
            print("Error in BreastFeedData fetch :- \(err.localizedDescription)")
        }
        return BreastFeed
    }
    
    func deleteBreastData(breastfeed_id: Int64)   {
        
        var BreastFeed = self.getBreastFeedData() // GetData
        let index = BreastFeed.firstIndex(where: { $0.breastfeed_id == breastfeed_id })
        context.delete(BreastFeed[index!]) // Remove From Coredata
        BreastFeed.remove(at: index!) // Remove in array college
        do{
            try context.save()
        }catch let err{
            print("delete breastFeedData  :- \(err.localizedDescription)")
        }
        //return BreastData
    }
    func editBreastFeedData(BreastFeedModelDict: [String:Any],breastfeed_id: Int64){
        
        let EditData = self.getBreastFeedData() // GetData
        let index = EditData.firstIndex(where: { $0.breastfeed_id == breastfeed_id })
        
        EditData[index!].baby_id = BreastFeedModelDict["baby_id"] as! Int64
        EditData[index!].breastfeed_date = BreastFeedModelDict["breastfeed_date"] as? String
        EditData[index!].breastfeed_time = BreastFeedModelDict["breastfeed_time"] as? String
        EditData[index!].breastfeed_note = BreastFeedModelDict["breastfeed_note"] as? String
        EditData[index!].left_breast_time = BreastFeedModelDict["left_breast_time"] as? String
        EditData[index!].right_breast_time = BreastFeedModelDict["right_breast_time"] as? String
        EditData[index!].breastfeed_id = breastfeed_id

        do{
            try context.save()
        }catch{
            print("error in BreastFeeddata")
        }
    }

    //MARK:For Diaper


    func saveDiaperData(DiaperModelDict: [String:Any]){
      print("DiaperModelDict",DiaperModelDict)
        let Diaper_Data = NSEntityDescription.insertNewObject(forEntityName: "Diaper", into: context) as! Diaper
        Diaper_Data.baby_id = DiaperModelDict["baby_id"] as! Int64
        Diaper_Data.diaper_color = DiaperModelDict["diaper_color"] as? String
        Diaper_Data.diaper_consistency = DiaperModelDict["diaper_consistency"] as? String
        Diaper_Data.diaper_date = DiaperModelDict["diaper_date"] as? String
        Diaper_Data.diaper_time = DiaperModelDict["diaper_time"] as? String
        Diaper_Data.diaper_type = DiaperModelDict["diaper_type"] as? String
        Diaper_Data.diaper_id = DiaperModelDict["diaper_id"] as! Int64
        
        do{
            try context.save()
        }catch let err{
            print(" save error :- \(err.localizedDescription)")
        }

      }
        func getDiaperData() -> [Diaper]{
        var DiaperData = [Diaper]()
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Diaper")
        fetchRequest.returnsObjectsAsFaults = false
        do{
            DiaperData = try context.fetch(fetchRequest) as! [Diaper]
        }catch let err{
            print("Error in Diaperdata fetch :- \(err.localizedDescription)")
        }
        return DiaperData
    }

    func deleteDiaperData(diaper_id: Int64){
        var DiaperData = self.getDiaperData() // GetData
        let index = DiaperData.firstIndex(where: { $0.diaper_id == diaper_id })
        context.delete(DiaperData[index!]) // Remove From Coredata
        DiaperData.remove(at: index!) // Remove in array college
        do{
            try context.save()
        }catch let err{
            print("delete DiaperData  :- \(err.localizedDescription)")
        }
        //return EventData
    }

    func editDiaperData(DiaperModelDict: [String:Any],Diaper_id: Int64){
        let DiaperData = self.getDiaperData() // GetData
        let index = DiaperData.firstIndex(where: { $0.diaper_id == Diaper_id })
        
        DiaperData[index!].diaper_color = DiaperModelDict["diaper_color"] as? String
        DiaperData[index!].diaper_type = DiaperModelDict["diaper_type"] as? String
        DiaperData[index!].diaper_date = DiaperModelDict["diaper_date"] as? String
        DiaperData[index!].diaper_time = DiaperModelDict["diaper_time"] as? String
        DiaperData[index!].diaper_consistency = DiaperModelDict["diaper_consistency"] as? String

        do{
            try context.save()
        }catch{
            print("error in edit data")
        }
        //return EventData
    }
    //MARK:For SleepSession


    func saveSleepData(SleepModelDict: [String:Any]){
      print("SleepModelDict",SleepModelDict)
        let Sleep_Data = NSEntityDescription.insertNewObject(forEntityName: "Sleep_Session", into: context) as! Sleep_Session
        Sleep_Data.baby_id = SleepModelDict["baby_id"] as! Int64
        Sleep_Data.sleep_date = SleepModelDict["sleep_date"] as? String
        Sleep_Data.sleep_position = SleepModelDict["sleep_position"] as? String
        Sleep_Data.sleep_end_time = SleepModelDict["sleep_end_time"] as? String
        Sleep_Data.sleep_start_time = SleepModelDict["sleep_start_time"] as? String
        Sleep_Data.sleep_id = SleepModelDict["sleep_id"] as! Int64
        
        do{
            try context.save()
        }catch let err{
            print(" save error :- \(err.localizedDescription)")
        }

    }

    func getSleepData() -> [Sleep_Session]{
        var SleepData = [Sleep_Session]()
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Sleep_Session")
        print("selectedBabyid-",_APP_MANAGER.selectedBabyid)
        let predicate = NSPredicate(format: "baby_id == \(_APP_MANAGER.selectedBabyid)")
        fetchRequest.predicate = predicate
        fetchRequest.returnsObjectsAsFaults = false
        do{
            SleepData = try context.fetch(fetchRequest) as! [Sleep_Session]
        }catch let err{
            print("Error in Sleepdata fetch :- \(err.localizedDescription)")
        }
        return SleepData
    }

    func deleteSleepData(sleep_id: Int64){
        var SleepData = self.getSleepData() // GetData
        let index = SleepData.firstIndex(where: { $0.sleep_id == sleep_id })
        context.delete(SleepData[index!]) // Remove From Coredata
        SleepData.remove(at: index!) // Remove in array college
        do{
            try context.save()
        }catch let err{
            print("delete DiaperData  :- \(err.localizedDescription)")
        }
        //return EventData
    }

    func editSleepData(SleepModelDict: [String:Any],Sleep_id: Int64){
        let SleepData = self.getSleepData() // GetData
        let index = SleepData.firstIndex(where: { $0.sleep_id == Sleep_id })
        
        SleepData[index!].sleep_date = SleepModelDict["sleep_date"] as? String
        SleepData[index!].sleep_position = SleepModelDict["sleep_position"] as? String
        SleepData[index!].sleep_end_time = SleepModelDict["sleep_end_time"] as? String
        SleepData[index!].sleep_start_time = SleepModelDict["sleep_start_time"] as? String

        do{
            try context.save()
        }catch{
            print("error in sleep data")
        }
        //return EventData
    }
    //MARK:For Pumping


    func savePumpingData(PumpingModelDict: [String:Any]){
      print("PumpingModelDict",PumpingModelDict)
        let Pumping_Data = NSEntityDescription.insertNewObject(forEntityName: "Pumping", into: context) as! Pumping
        Pumping_Data.baby_id = PumpingModelDict["baby_id"] as! Int64
        Pumping_Data.pumping_date = PumpingModelDict["pumping_date"] as? String
        Pumping_Data.pumping_time = PumpingModelDict["pumping_time"] as? String
        Pumping_Data.pumping_left = PumpingModelDict["pumping_left"] as? Float ?? 0.0
        Pumping_Data.pumping_note = PumpingModelDict["pumping_note"] as? String
        Pumping_Data.pumping_right = PumpingModelDict["pumping_right"] as? Float ?? 0.0
        Pumping_Data.pumping_id = PumpingModelDict["pumping_id"] as! Int64
        
        do{
            try context.save()
        }catch let err{
            print(" save error :- \(err.localizedDescription)")
        }

    }

    func getPumpingData() -> [Pumping]{
        var PumpData = [Pumping]()
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Pumping")
        print("selectedBabyid-",_APP_MANAGER.selectedBabyid)
        let predicate = NSPredicate(format: "baby_id == \(_APP_MANAGER.selectedBabyid)")
        fetchRequest.predicate = predicate
        fetchRequest.returnsObjectsAsFaults = false
        do{
            PumpData = try context.fetch(fetchRequest) as! [Pumping]
        }catch let err{
            print("Error in Pumpingdata fetch :- \(err.localizedDescription)")
        }
        return PumpData
    }

    func deletePumpingData(pumping_id: Int64){
        var PumpData = self.getPumpingData() // GetData
        let index = PumpData.firstIndex(where: { $0.pumping_id == pumping_id })
        context.delete(PumpData[index!]) // Remove From Coredata
        PumpData.remove(at: index!) // Remove in array college
        do{
            try context.save()
        }catch let err{
            print("delete PumpData  :- \(err.localizedDescription)")
        }
        //return EventData
    }

    func editPumingData(PumpingModelDict: [String:Any],pumping_id: Int64){
        let PumpData = self.getPumpingData() // GetData
        let index = PumpData.firstIndex(where: { $0.pumping_id == pumping_id })
        
        PumpData[index!].pumping_note = PumpingModelDict["pumping_note"] as? String
        PumpData[index!].pumping_time = PumpingModelDict["pumping_time"] as? String
        PumpData[index!].pumping_date = PumpingModelDict["pumping_date"] as? String
        PumpData[index!].pumping_left = PumpingModelDict["pumping_left"] as? Float ?? 0.0
        PumpData[index!].pumping_right = PumpingModelDict["pumping_right"] as? Float ?? 0.0


        do{
            try context.save()
        }catch{
            print("error in Pump data")
        }
        //return EventData
    }

    //MARK:For Growth_head

    func saveGrowth_headData(HeadModelDict: [String:Any]){
      print("HeadModelDict",HeadModelDict)
        let headData = NSEntityDescription.insertNewObject(forEntityName: "Growth_head", into: context) as! Growth_head
        headData.baby_id = HeadModelDict["baby_id"] as! Int64
        headData.isLength_cm = HeadModelDict["isLength_cm"] as? Bool ?? false
        headData.growth_head_height_inc = HeadModelDict["growth_head_height_inc"] as? Float ?? 0
        headData.growth_head_date = HeadModelDict["growth_head_date"] as? String
        headData.growth_head_height_cm = HeadModelDict["growth_head_height_cm"] as? Float ?? 0
        headData.head_id = HeadModelDict["head_id"] as! Int64

        do{
            try context.save()
        }catch let err{
            print(" save error :- \(err.localizedDescription)")
        }

    }

    func getHeadData() -> [Growth_head]{
        var headData = [Growth_head]()
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Growth_head")
        print("selectedBabyid-",_APP_MANAGER.selectedBabyid)
        let predicate = NSPredicate(format: "baby_id == \(_APP_MANAGER.selectedBabyid)")
        fetchRequest.predicate = predicate
        fetchRequest.returnsObjectsAsFaults = false
        do{
            headData = try context.fetch(fetchRequest) as! [Growth_head]
        }catch let err{
            print("Error in headdata fetch :- \(err.localizedDescription)")
        }
        return headData
    }

    func deleteHeadData(head_id: Int64){
        var headData = self.getHeadData() // GetData
        let index = headData.firstIndex(where: { $0.head_id == head_id })
        context.delete(headData[index!]) // Remove From Coredata
        headData.remove(at: index!) // Remove in array college
        do{
            try context.save()
        }catch let err{
            print("delete PumpData  :- \(err.localizedDescription)")
        }
        //return HeadData
    }
    func editHeadData(HeadModelDict: [String:Any],head_id: Int64){
        let headData = self.getHeadData() // GetData
        let index = headData.firstIndex(where: { $0.head_id == head_id })
        
        headData[index!].growth_head_date = HeadModelDict["growth_head_date"] as? String
        headData[index!].growth_head_height_cm = HeadModelDict["growth_head_height_cm"] as? Float ?? 0
        headData[index!].growth_head_height_inc = HeadModelDict["growth_head_height_inc"] as? Float ?? 0
        headData[index!].isLength_cm = HeadModelDict["isLength_cm"]  as? Bool ?? false


        do{
            try context.save()
        }catch{
            print("error in head data")
        }
        //return HeadData
    }


    //MARK:For Growth_height

    func saveGrowth_heightData(HeightModelDict: [String:Any]){
        
      print("HeightModelDict",HeightModelDict)
        let heightData = NSEntityDescription.insertNewObject(forEntityName: "Growth_height", into: context) as! Growth_height
        

        heightData.baby_id = HeightModelDict["baby_id"] as! Int64
        heightData.growth_length_inc = HeightModelDict["growth_length_inc"] as? Float ?? 0
        heightData.isLength_cm = HeightModelDict["isLength_cm"] as? Bool ?? false
        heightData.growth_length_cm = HeightModelDict["growth_length_cm"] as? Float ?? 0
        heightData.growth_date_height = HeightModelDict["growth_date_height"] as? String
        heightData.height_id = HeightModelDict["height_id"] as! Int64

        do{
            try context.save()
        }catch let err{
            print(" save error :- \(err.localizedDescription)")
        }

    }

    func getHeightData() -> [Growth_height]{
        var heightData = [Growth_height]()
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Growth_height")
        print("selectedBabyid-",_APP_MANAGER.selectedBabyid)
        let predicate = NSPredicate(format: "baby_id == \(_APP_MANAGER.selectedBabyid)")
        fetchRequest.predicate = predicate
        fetchRequest.returnsObjectsAsFaults = false
        do{
            heightData = try context.fetch(fetchRequest) as! [Growth_height]
        }catch let err{
            print("Error in heightdata fetch :- \(err.localizedDescription)")
        }
        return heightData
    }

    func deleteHeightData(height_id: Int64){
        var heightData = self.getHeightData() // GetData
        let index = heightData.firstIndex(where: { $0.height_id == height_id })
        context.delete(heightData[index!]) // Remove From Coredata
        heightData.remove(at: index!) // Remove in array college
        do{
            try context.save()
        }catch let err{
            print("delete HeightData  :- \(err.localizedDescription)")
        }
        //return HeightData
    }
    func editHeightData(HeightModelDict: [String:Any],height_id: Int64){
        let heightData = self.getHeightData() // GetData
        let index = heightData.firstIndex(where: { $0.height_id == height_id })
        
        heightData[index!].growth_date_height = HeightModelDict["growth_date_height"] as? String
        heightData[index!].growth_length_cm = HeightModelDict["growth_length_cm"] as? Float ?? 0
        heightData[index!].growth_length_inc = HeightModelDict["growth_length_inc"] as? Float ?? 0
        heightData[index!].isLength_cm = HeightModelDict["isLength_cm"] as? Bool ?? false


        do{
            try context.save()
        }catch{
            print("error in height data")
        }
        //return HeightData
    }

    //MARK:For Growth_weight

    func saveGrowth_weightData(WeightModelDict: [String:Any]){
      print("WeightModelDict",WeightModelDict)
        let weightData = NSEntityDescription.insertNewObject(forEntityName: "Growth_weight", into: context) as! Growth_weight
        weightData.baby_id = WeightModelDict["baby_id"] as! Int64
        weightData.growth_weight_lbs = WeightModelDict["growth_weight_lbs"] as? Float ?? 0
        weightData.growth_weight_kg = WeightModelDict["growth_weight_kg"] as? Float ?? 0
        weightData.isWeight_kg = WeightModelDict["isWeight_kg"] as? Bool ?? false
        weightData.growth_date_weight = WeightModelDict["growth_date_weight"] as? String
        weightData.weight_id = WeightModelDict["weight_id"] as! Int64

        do{
            try context.save()
        }catch let err{
            print(" save error :- \(err.localizedDescription)")
        }

    }

    func getWeightData() -> [Growth_weight]{
        var weightData = [Growth_weight]()
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Growth_weight")
        print("selectedBabyid-",_APP_MANAGER.selectedBabyid)
        let predicate = NSPredicate(format: "baby_id == \(_APP_MANAGER.selectedBabyid)")
        fetchRequest.predicate = predicate
        fetchRequest.returnsObjectsAsFaults = false
        do{
            weightData = try context.fetch(fetchRequest) as! [Growth_weight]
        }catch let err{
            print("Error in heightdata fetch :- \(err.localizedDescription)")
        }
        return weightData
    }

    func deleteWeightData(weight_id: Int64){
        var weightData = self.getWeightData() // GetData
        let index = weightData.firstIndex(where: { $0.weight_id == weight_id })
        context.delete(weightData[index!]) // Remove From Coredata
        weightData.remove(at: index!) // Remove in array college
        do{
            try context.save()
        }catch let err{
            print("delete WeightData  :- \(err.localizedDescription)")
        }
        //return WeightData
    }
    func editWeightData(WeightModelDict: [String:Any],weight_id: Int64){
        let weightData = self.getWeightData() // GetData
        let index = weightData.firstIndex(where: { $0.weight_id == weight_id })
        weightData[index!].growth_weight_lbs = WeightModelDict["growth_weight_lbs"] as? Float ?? 0
        weightData[index!].growth_weight_kg = WeightModelDict["growth_weight_kg"] as? Float ?? 0
        weightData[index!].isWeight_kg = WeightModelDict["isWeight_kg"] as? Bool ?? false
        weightData[index!].growth_date_weight = WeightModelDict["growth_date_weight"] as? String


        do{
            try context.save()
        }catch{
            print("error in weight data")
        }
        //return WeightData
    }


    //MARK:For Contacts

    func saveContactsData(ContactModelDict: [String:Any]){
      print("ContactModelDict",ContactModelDict)
        let ContactstData = NSEntityDescription.insertNewObject(forEntityName: "Contacts", into: context) as! Contacts
        ContactstData.baby_id = ContactModelDict["baby_id"] as! Int64
        ContactstData.contact_id = ContactModelDict["contact_id"] as! Int64
        ContactstData.contact_phone = ContactModelDict["contact_phone"] as? String
        ContactstData.contact_address = ContactModelDict["contact_address"] as? String
        ContactstData.contact_name = ContactModelDict["contact_name"] as? String
        ContactstData.contact_type = ContactModelDict["contact_type"] as? String

        do{
            try context.save()
        }catch let err{
            print(" save error :- \(err.localizedDescription)")
        }

    }

    func getContactsData() -> [Contacts]{
        var weightData = [Contacts]()
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Contacts")
        fetchRequest.returnsObjectsAsFaults = false
        do{
            weightData = try context.fetch(fetchRequest) as! [Contacts]
        }catch let err{
            print("Error in heightdata fetch :- \(err.localizedDescription)")
        }
        return weightData
    }

    func deleteContactsData(contact_id: Int64){
        var ContactsData = self.getContactsData() // GetData
        let index = ContactsData.firstIndex(where: { $0.contact_id == contact_id })
        context.delete(ContactsData[index!]) // Remove From Coredata
        ContactsData.remove(at: index!) // Remove in array college
        do{
            try context.save()
        }catch let err{
            print("delete ContactsData  :- \(err.localizedDescription)")
        }
        //return WeightData
    }
    func editContactsData(ContactModelDict: [String:Any],contact_id: Int64){
        let ContactsData = self.getContactsData() // GetData
        let index = ContactsData.firstIndex(where: { $0.contact_id == contact_id })
        ContactsData[index!].baby_id = ContactModelDict["baby_id"] as! Int64
        ContactsData[index!].contact_phone = ContactModelDict["contact_phone"] as? String
        ContactsData[index!].contact_address = ContactModelDict["contact_address"] as? String
        ContactsData[index!].contact_name = ContactModelDict["contact_name"] as? String

        do{
            try context.save()
        }catch{
            print("error in Contacts data")
        }
        //return WeightData
    }


}




