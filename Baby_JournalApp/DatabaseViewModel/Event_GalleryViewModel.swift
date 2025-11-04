//
//  Event_GalleryViewModel.swift
//  Baby_JournalApp
//
//  Created by Silstone on 03/08/21.
//

import Foundation
import CoreData

public class Event_GalleryViewModel: Codable {
    
    var gallery_Image : String?
    var gallery_Video : String?
    var isVideoSelected : Bool?
    var baby_id: Int64?
    var event_id: Int64?
    var gallery_id: Int64?

}

extension Event_GalleryViewModel {
    
    func CreateEventGallery() {
        DatabaseHelper.shareInstance.saveEventGallery(EventGalleryModelDict: ["gallery_Image":gallery_Image as Any, "gallery_Video":gallery_Video as Any, "isVideoSelected":isVideoSelected as Any, "baby_id": baby_id as Any,"event_id":event_id as Any,"gallery_id":gallery_id as Any])
    }

    func deleteEventGallery(){
        DatabaseHelper.shareInstance.deleteEventGallery(gallery_id: gallery_id!, event_id: event_id!)
    }

//    func editEventGallery() {
//        DatabaseHelper.shareInstance.editEventData(EventModelDict: ["event_Image":event_Image as Any, "event_Video":event_Video as Any, "event_Title":event_Title as Any ,"event_Date":event_Date as Any ,"event_Time":event_Time as Any,"isVideoEvent":isVideoEvent as Any], event_id: event_id!)
//    }


 }
