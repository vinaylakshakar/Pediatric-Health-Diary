//
//  Sleep_Session+CoreDataProperties.swift
//  Baby_JournalApp
//
//  Created by Silstone on 20/04/21.
//
//

import Foundation
import CoreData


extension Sleep_Session {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Sleep_Session> {
        return NSFetchRequest<Sleep_Session>(entityName: "Sleep_Session")
    }

    @NSManaged public var baby_id: Int64
    @NSManaged public var sleep_id: Int64
    @NSManaged public var sleep_end_time: String?
    @NSManaged public var sleep_start_time: String?
    @NSManaged public var sleep_date: String?
    @NSManaged public var sleep_position: String?

}

extension Sleep_Session : Identifiable {

}
