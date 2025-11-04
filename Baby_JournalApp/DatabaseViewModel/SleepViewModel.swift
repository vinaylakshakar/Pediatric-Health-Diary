//
//  SleepViewModel.swift
//  Baby_JournalApp
//
//  Created by Silstone on 20/04/21.
//

import Foundation
import CoreData

public class SleepViewModel: Codable {
    var sleep_date : String?
    var sleep_position : String?
    var baby_id : Int64?
    var sleep_end_time : String?
    var sleep_start_time : String?
    var sleep_id: Int64?
    
}

extension SleepViewModel {
    
    func SaveSleepTable() {
        DatabaseHelper.shareInstance.saveSleepData(SleepModelDict: ["baby_id": baby_id as Any, "sleep_date": sleep_date as Any, "sleep_start_time": sleep_start_time as Any, "sleep_end_time": sleep_end_time as Any, "sleep_id":sleep_id as Any, "sleep_position": sleep_position as Any])

    }
    
    func deleteSleepInfo(){
        DatabaseHelper.shareInstance.deleteSleepData(sleep_id: sleep_id ?? 0)
    }
    
    func editSleepInfo() {
        DatabaseHelper.shareInstance.editSleepData(SleepModelDict: ["sleep_date":sleep_date as Any, "sleep_start_time":sleep_start_time as Any,"sleep_end_time":sleep_end_time as Any,"sleep_position": sleep_position as Any ], Sleep_id: sleep_id!)
    }



}
