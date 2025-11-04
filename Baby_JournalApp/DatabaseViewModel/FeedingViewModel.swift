//
//  FeedingViewModel.swift
//  Baby_JournalApp
//
//  Created by Silstone on 16/04/21.
//

import Foundation
import CoreData

public class FeedingViewModel: Codable {
    var feeding_type : String?
    var feeding_date : String?
    var baby_id : Int64?
    var feeding_time : String?
    var feeding_source: String?
    var feeding_id: Int64?
    var feeding_note: String?
}

extension FeedingViewModel {
    
    func SaveFeedingTable() {
        DatabaseHelper.shareInstance.saveFeedingData(FeedModelDict:  ["feeding_time": feeding_time as Any, "feeding_date": feeding_date as Any,"baby_id":baby_id as Any, "feeding_type" :feeding_type as Any,"feeding_source": feeding_source as Any,"feeding_note": feeding_note as Any , "feeding_id": feeding_id as Any])

    }
    func deleteFeedInfo(){
        DatabaseHelper.shareInstance.deleteFeedData(feed_id: feeding_id ?? 0)

    }

    func editFeedInfo() {
        DatabaseHelper.shareInstance.editFeedData(FeedModelDict: ["feeding_time": feeding_time as Any, "feeding_date": feeding_date as Any,"baby_id":baby_id as Any, "feeding_type" :feeding_type as Any,"feeding_source": feeding_source as Any,"feeding_note": feeding_note as Any], feed_id: feeding_id!)

    }
}
