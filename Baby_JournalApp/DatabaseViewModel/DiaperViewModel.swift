//
//  DiaperViewModel.swift
//  Baby_JournalApp
//
//  Created by Silstone on 29/04/21.
//

import Foundation
import CoreData

public class DiaperViewModel: Codable {
    var diaper_color : String?
    var diaper_consistency : String?
    var baby_id : Int64?
    var diaper_time : String?
    var diaper_date : String?
    var diaper_id: Int64?
    var diaper_type: String?
}

extension DiaperViewModel {
    
    func saveDiaperData() {
        DatabaseHelper.shareInstance.saveDiaperData(DiaperModelDict: ["diaper_color": diaper_color as Any,"diaper_consistency": diaper_consistency as Any,"baby_id": baby_id as Any, "diaper_time":diaper_time as Any, "diaper_date":diaper_date as Any,"diaper_id":diaper_id as Any, "diaper_type":diaper_type as Any])
    }
    
    func deleteDiaperInfo(){
        DatabaseHelper.shareInstance.deleteDiaperData(diaper_id: diaper_id ?? 0)
    }
    
    func editDiaperInfo() {
        DatabaseHelper.shareInstance.editDiaperData(DiaperModelDict: ["diaper_color": diaper_color as Any,"diaper_consistency": diaper_consistency as Any,"diaper_time":diaper_time as Any, "diaper_date":diaper_date as Any, "diaper_type":diaper_type as Any], Diaper_id: diaper_id!)
    }



}
