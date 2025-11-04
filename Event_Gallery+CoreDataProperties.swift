//
//  Event_Gallery+CoreDataProperties.swift
//  Baby_JournalApp
//
//  Created by Silstone on 04/08/21.
//
//

import Foundation
import CoreData


extension Event_Gallery {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Event_Gallery> {
        return NSFetchRequest<Event_Gallery>(entityName: "Event_Gallery")
    }

    @NSManaged public var baby_id: Int64
    @NSManaged public var event_id: Int64
    @NSManaged public var gallery_id: Int64
    @NSManaged public var gallery_Image: String?
    @NSManaged public var gallery_Video: String?
    @NSManaged public var isVideoSelected: Bool

}

extension Event_Gallery : Identifiable {

}
