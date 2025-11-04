//
//  Feeding+CoreDataProperties.swift
//  Baby_JournalApp
//
//  Created by Silstone on 29/06/21.
//
//

import Foundation
import CoreData


extension Feeding {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Feeding> {
        return NSFetchRequest<Feeding>(entityName: "Feeding")
    }

    @NSManaged public var baby_id: Int64
    @NSManaged public var feeding_date: String?
    @NSManaged public var feeding_id: Int64
    @NSManaged public var feeding_source: String?
    @NSManaged public var feeding_time: String?
    @NSManaged public var feeding_type: String?
    @NSManaged public var feeding_note: String?

}

extension Feeding : Identifiable {

}
