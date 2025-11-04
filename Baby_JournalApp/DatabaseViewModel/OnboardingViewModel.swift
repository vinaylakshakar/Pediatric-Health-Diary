//
//  OnboardingViewModel.swift
//  Baby_JournalApp
//
//  Created by Silstone on 17/03/21.
//

import Foundation
import CoreData

public class OnboardingViewModel:Codable {
    
    var baby_id: Int64?
    var sex: String?
    var birth_date: String??
    var birth_time: String??
    var birth_mode: String?
    var born_hospital: String?
    var baby_name: String?
    var baby_profileImage: String?
    var birth_weight_kg: Float?
    var birth_weight_lbs: Float?
    var baby_length_cm: Float?
    var baby_length_inch: Float?
    var baby_Circumference_cm: Float?
    var baby_Circumference_inc: Float?
   // var baby_headCircumference: Float?
    var baby_footPrintImage: String?
    var baby_birthCertificateImage: String?
    var blood_type: String?
    var is_opt_for_card_bloodBanking: Bool?
    var blood_bank_location: String?
    var is_passed_for_HearingScreening: Bool?
    var is_normal_for_NewBornScreen: Bool?
    var isWeight_kg: Bool?
    var isLength_cm: Bool?
    var isCircumference_cm: Bool?

    var IndexValue: Int?
    //------------------
}

extension OnboardingViewModel {
    func saveOnboardingInfo() {
        DatabaseHelper.shareInstance.saveOnboardingData(OnboardingDict: ["baby_id":baby_id as Any,"sex":sex as Any,"birth_date":birth_date as Any,"birth_time":birth_time as Any,"birth_mode":birth_mode as Any,"born_hospital":born_hospital as Any,"baby_name":baby_name as Any,"baby_profileImage":baby_profileImage as Any,"birth_weight_kg":birth_weight_kg as Any,"baby_length_cm":baby_length_cm as Any,"birth_weight_lbs":birth_weight_lbs as Any,"baby_length_inch":baby_length_inch as Any,"baby_footPrintImage":baby_footPrintImage as Any,"baby_birthCertificateImage":baby_birthCertificateImage as Any,"blood_type":blood_type as Any,"is_opt_for_card_bloodBanking":is_opt_for_card_bloodBanking as Any,"blood_bank_location":blood_bank_location as Any,"is_passed_for_HearingScreening":is_passed_for_HearingScreening as Any,"is_normal_for_NewBornScreen":is_normal_for_NewBornScreen as Any,"isLength_cm":isLength_cm as Any,"isWeight_kg":isWeight_kg as Any,"isCircumference_cm": isCircumference_cm as Any, "baby_Circumference_cm": baby_Circumference_cm as Any, "baby_Circumference_inc": baby_Circumference_inc as Any ])
    }
    
    func editOnboardingInfo() {
        DatabaseHelper.shareInstance.editOnboardingData(OnboardingDict: ["sex":sex as Any,"birth_date":birth_date as Any,"birth_time":birth_time as Any,"birth_mode":birth_mode as Any,"born_hospital":born_hospital as Any,"baby_name":baby_name as Any,"baby_profileImage":baby_profileImage as Any,"birth_weight_kg":birth_weight_kg as Any,"baby_length_cm":baby_length_cm as Any,"birth_weight_lbs":birth_weight_lbs as Any,"baby_length_inch":baby_length_inch as Any,"baby_footPrintImage":baby_footPrintImage as Any,"baby_birthCertificateImage":baby_birthCertificateImage as Any,"blood_type":blood_type as Any,"is_opt_for_card_bloodBanking":is_opt_for_card_bloodBanking as Any,"blood_bank_location":blood_bank_location as Any,"is_passed_for_HearingScreening":is_passed_for_HearingScreening as Any,"is_normal_for_NewBornScreen":is_normal_for_NewBornScreen as Any,"isLength_cm":isLength_cm as Any,"isWeight_kg":isWeight_kg as Any,"isCircumference_cm": isCircumference_cm as Any, "baby_Circumference_cm": baby_Circumference_cm as Any, "baby_Circumference_inc": baby_Circumference_inc as Any ], baby_id: baby_id!)
    }
    
    func deleteOnboardingInfo() {
        DatabaseHelper.shareInstance.deleteOnboardingData(baby_id: baby_id!)
    }
    
//
//    func updateUserPost(blockCompletedWithStatus: @escaping blockCompletedWithStatus) {
//        _firebase.updateUserLikedPost(likedPost: likedPost) { (isSuccess) in
//            blockCompletedWithStatus(isSuccess)
//        }
//    }
    
    
}
