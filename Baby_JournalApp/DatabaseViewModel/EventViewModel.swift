//
//  EventViewModel.swift
//  Baby_JournalApp
//
//  Created by Silstone on 31/03/21.
//

import Foundation
import CoreData

public class EventViewModel: Codable {
    
    var event_Image : String?
    var event_Video : String?
    var event_Title : String?
    var event_Date : String?
    var event_Time : String?
    var isVideoEvent : Bool?
    var baby_id: Int64?
    var event_id: Int64?

}

extension EventViewModel {
    
    func CreateEvent() {
        DatabaseHelper.shareInstance.saveEventData(EventModelDict: ["event_Image":event_Image as Any, "event_Video":event_Video as Any, "event_Title":event_Title as Any ,"event_Date":event_Date as Any ,"event_Time":event_Time as Any,"isVideoEvent":isVideoEvent as Any,"baby_id":baby_id as Any ,"event_id":event_id as Any ])
    }
    
    func deleteEvent(){
        DatabaseHelper.shareInstance.deleteEventData(event_id: event_id ?? 0)
    }
    
    func editEventInfo() {
        DatabaseHelper.shareInstance.editEventData(EventModelDict: ["event_Image":event_Image as Any, "event_Video":event_Video as Any, "event_Title":event_Title as Any ,"event_Date":event_Date as Any ,"event_Time":event_Time as Any,"isVideoEvent":isVideoEvent as Any], event_id: event_id!)
    }
//
//    func deleteEventInfo(onboarding:EventViewModel) {
//        DatabaseHelper.shareInstance.deleteEventData(index: IndexValue ?? 0)
//    }

 }
