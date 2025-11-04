//
//  Event+CoreDataProperties.swift
//  Baby_JournalApp
//
//  Created by Silstone on 15/04/21.
//
//

import Foundation
import CoreData


extension Event {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Event> {
        return NSFetchRequest<Event>(entityName: "Event")
    }

    @NSManaged public var baby_id: Int64
    @NSManaged public var event_Date: String?
    @NSManaged public var event_id: Int64
    @NSManaged public var event_Image: String?
    @NSManaged public var event_Time: String?
    @NSManaged public var event_Title: String?
    @NSManaged public var event_Video: String?
    @NSManaged public var isVideoEvent: Bool

}

extension Event : Identifiable {

}
