//
//  Wellness_VisitViewModel.swift
//  Baby_JournalApp
//
//  Created by Silstone on 31/03/21.
//

import Foundation
import CoreData

public class Wellness_VisitViewModel: Codable {
    
    var wellness_id: Int64?
    var wellness_newVisit_Image : String?
    var wellness_newVisit_PediatricianName : String?
    var wellness_newVisit_ReasonForVisit : String?
    var wellness_newVisit_Notes : String?
    var wellness_newVisit_Date : String?
    var wellness_newVisit_FollowUpVisitDate : String?
    var wellness_visitInfo_Age_Months : String?
    var wellness_visitInfo_Temperature : String?
    var wellness_visitInfo_HR : String?
    var wellness_visitInfo_RR : String?
    var wellness_visitInfo_PO : String?
    var wellness_VisitInfo_BP : String?
    var wellness_newvisit_time : String?
    var baby_id : Int64?
    var isWeight_kg: Bool?
    var wellness_VisitInfo_weight_kg: Float?
    var wellness_VisitInfo_weight_lbs: Float?
}

extension Wellness_VisitViewModel {
    
    func CreateVisitData() {
        DatabaseHelper.shareInstance.AddVisitData(WellnessVisitModelDict: ["wellness_newVisit_Image":wellness_newVisit_Image as Any,"wellness_newVisit_PediatricianName":wellness_newVisit_PediatricianName as Any,"wellness_newVisit_ReasonForVisit":wellness_newVisit_ReasonForVisit as Any,"wellness_newVisit_Notes":wellness_newVisit_Notes as Any,"wellness_newVisit_Date":wellness_newVisit_Date as Any,"wellness_newVisit_FollowUpVisitDate":wellness_newVisit_FollowUpVisitDate as Any,"wellness_visitInfo_Age_Months":wellness_visitInfo_Age_Months as Any,"wellness_visitInfo_Temperature":wellness_visitInfo_Temperature as Any,"wellness_visitInfo_HR": wellness_visitInfo_HR as Any,"wellness_visitInfo_RR": wellness_visitInfo_RR as Any,"wellness_visitInfo_PO": wellness_visitInfo_PO as Any,"wellness_VisitInfo_BP": wellness_VisitInfo_BP as Any,"wellness_visitInfo_time": wellness_newvisit_time as Any,"wellness_VisitInfo_weight_kg": wellness_VisitInfo_weight_kg as Any,"isWeight_kg": isWeight_kg as Any,"wellness_VisitInfo_weight_lbs": wellness_VisitInfo_weight_lbs as Any,"baby_id":baby_id as Any,"wellness_id":wellness_id as Any])
    }
    func deleteWellnessInfo(){
        DatabaseHelper.shareInstance.deleteVisitData(visit_id: wellness_id ?? 0)
    }
    
    func editWellnessInfo() {
        DatabaseHelper.shareInstance.editVisitData(WellnessVisitModelDict: ["wellness_newVisit_Image":wellness_newVisit_Image as Any,"wellness_newVisit_PediatricianName":wellness_newVisit_PediatricianName as Any,"wellness_newVisit_ReasonForVisit":wellness_newVisit_ReasonForVisit as Any,"wellness_newVisit_Notes":wellness_newVisit_Notes as Any,"wellness_newVisit_Date":wellness_newVisit_Date as Any,"wellness_newVisit_FollowUpVisitDate":wellness_newVisit_FollowUpVisitDate as Any,"wellness_visitInfo_Age_Months":wellness_visitInfo_Age_Months as Any,"wellness_visitInfo_Temperature":wellness_visitInfo_Temperature as Any,"wellness_visitInfo_HR":wellness_visitInfo_HR as Any,"wellness_visitInfo_RR":wellness_visitInfo_RR as Any,"wellness_visitInfo_PO":wellness_visitInfo_PO as Any,"wellness_VisitInfo_BP":wellness_VisitInfo_BP as Any,"wellness_visitInfo_time":wellness_newvisit_time as Any,"wellness_VisitInfo_weight_kg": wellness_VisitInfo_weight_kg as Any,"isWeight_kg": isWeight_kg as Any,"wellness_VisitInfo_weight_lbs": wellness_VisitInfo_weight_lbs as Any], visit_id: wellness_id!)
    }


    

}
