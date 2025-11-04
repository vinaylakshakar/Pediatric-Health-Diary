//
//  BreastFeedViewModel.swift
//  Baby_JournalApp
//
//  Created by Silstone on 19/04/21.
//

import Foundation
import CoreData

public class BreastFeedViewModel: Codable {
    var breastfeed_date : String?
    var breastfeed_time : String?
    var baby_id : Int64?
    var breastfeed_note : String?
    var left_breast_time : String?
    var right_breast_time: String?
    var breastfeed_id: Int64?
}

extension BreastFeedViewModel {
    
    func SaveBreastFeedingTable() {
        DatabaseHelper.shareInstance.saveBreastFeedingData(BreastFeedModelDict:  ["breastfeed_date": breastfeed_date as Any, "breastfeed_time": breastfeed_time as Any,"baby_id":baby_id as Any, "breastfeed_note" :breastfeed_note as Any,"left_breast_time": left_breast_time as Any , "right_breast_time": right_breast_time as Any, "breastfeed_id":breastfeed_id as Any ])

    }
    func deleteInfo(){
        DatabaseHelper.shareInstance.deleteBreastData(breastfeed_id: breastfeed_id ?? 0)
    }
    
    func editInfo() {
        DatabaseHelper.shareInstance.editBreastFeedData(BreastFeedModelDict: ["breastfeed_date":breastfeed_date as Any,"breastfeed_time":breastfeed_time as Any,"breastfeed_note":breastfeed_note as Any,"right_breast_time":right_breast_time as Any, "left_breast_time":left_breast_time as Any,"baby_id":baby_id as Any], breastfeed_id: breastfeed_id!)
    }



}
