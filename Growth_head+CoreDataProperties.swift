//
//  Growth_head+CoreDataProperties.swift
//  Baby_JournalApp
//
//  Created by Silstone on 10/06/21.
//
//

import Foundation
import CoreData


extension Growth_head {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Growth_head> {
        return NSFetchRequest<Growth_head>(entityName: "Growth_head")
    }

    @NSManaged public var baby_id: Int64
    @NSManaged public var growth_head_date: String?
    @NSManaged public var growth_head_height_cm: Float
    @NSManaged public var growth_head_height_inc: Float
    @NSManaged public var head_id: Int64
    @NSManaged public var isLength_cm: Bool

}

extension Growth_head : Identifiable {

}
