//
//  Other_Visit_infoViewModel.swift
//  Baby_JournalApp
//
//  Created by Silstone on 31/03/21.
//

import Foundation
import CoreData

public class Other_Visit_infoViewModel: Codable {
    
    var visitInfo_id: Int64?
    var baby_id : Int64?
    var newVisit_Image : String?
    var visitInfo_PediatricianName : String?
    var visitInfo_visit_Date : String?
    var visitInfo_visit_Time : String?
    var visitInfo_reason_for_Visit : String?
    var visitInfo_age_Months : String?
    var visitInfo_Temperature : String?
    var visitInfo_HR : String?
    var visitInfo_RR : String?
    var visitInfo_PO : String?
    var visitInfo_BP : String?
    var visitInfo_Notes : String?
    var visitInfo_followup_Date : String?
    var visitInfo_weight_kg: Float?
    var visitInfo_weight_lbs: Float?
    var isWeight_kg : Bool?
}

extension Other_Visit_infoViewModel {
    
func CreateOtherVisitData() {
    DatabaseHelper.shareInstance.AddOtherVisitData(OtherVisitDict: ["visitInfo_PediatricianName":visitInfo_PediatricianName as Any,"newVisit_Image":newVisit_Image as Any,"visitInfo_age_Months":visitInfo_age_Months as Any,"visitInfo_reason_for_Visit":visitInfo_reason_for_Visit as Any,"visitInfo_Notes":visitInfo_Notes as Any,"visitInfo_visit_Date":visitInfo_visit_Date as Any,"visitInfo_visit_Time":visitInfo_visit_Time as Any,"visitInfo_Temperature":visitInfo_Temperature as Any,"visitInfo_followup_Date":visitInfo_followup_Date as Any ,"visitInfo_HR":visitInfo_HR as Any,"visitInfo_RR":visitInfo_RR as Any,"visitInfo_PO":visitInfo_PO as Any,"visitInfo_weight_kg": visitInfo_weight_kg as Any,"isWeight_kg": isWeight_kg as Any,"visitInfo_weight_lbs": visitInfo_weight_lbs as Any,"visitInfo_BP":visitInfo_BP as Any,"baby_id": baby_id as Any, "visitInfo_id":visitInfo_id as Any])
}
    func deleteOtherVisitInfo(){
        DatabaseHelper.shareInstance.deleteOtherVisitData(Othervisit_id: visitInfo_id ?? 0)
    }
    
    func editOtherVisitInfo() {
        DatabaseHelper.shareInstance.editOtherVisitData(OtherVisitDict: ["visitInfo_PediatricianName":visitInfo_PediatricianName as Any,"newVisit_Image":newVisit_Image as Any,"visitInfo_age_Months":visitInfo_age_Months as Any,"visitInfo_reason_for_Visit":visitInfo_reason_for_Visit as Any,"visitInfo_Notes":visitInfo_Notes as Any,"visitInfo_visit_Date":visitInfo_visit_Date as Any,"visitInfo_visit_Time":visitInfo_visit_Time as Any,"visitInfo_Temperature":visitInfo_Temperature as Any, "visitInfo_HR":visitInfo_HR as Any,"visitInfo_RR":visitInfo_RR as Any,"visitInfo_BP":visitInfo_BP as Any,"visitInfo_followup_Date":visitInfo_followup_Date as Any,"visitInfo_PO":visitInfo_PO as Any,"visitInfo_weight_kg": visitInfo_weight_kg as Any,"isWeight_kg": isWeight_kg as Any,"visitInfo_weight_lbs": visitInfo_weight_lbs as Any], Othervisit_id: visitInfo_id!)
    }


}
