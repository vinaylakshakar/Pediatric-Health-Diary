//
//  Diaper+CoreDataProperties.swift
//  Baby_JournalApp
//
//  Created by Silstone on 20/04/21.
//
//

import Foundation
import CoreData


extension Diaper {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Diaper> {
        return NSFetchRequest<Diaper>(entityName: "Diaper")
    }

    @NSManaged public var baby_id: Int64
    @NSManaged public var diaper_type: String?
    @NSManaged public var diaper_consistency: String?
    @NSManaged public var diaper_color: String?
    @NSManaged public var diaper_date: String?
    @NSManaged public var diaper_time: String?
    @NSManaged public var diaper_id: Int64

}

extension Diaper : Identifiable {

}
