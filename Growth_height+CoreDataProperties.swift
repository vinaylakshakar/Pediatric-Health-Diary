//
//  Growth_height+CoreDataProperties.swift
//  Baby_JournalApp
//
//  Created by Silstone on 10/06/21.
//
//

import Foundation
import CoreData


extension Growth_height {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Growth_height> {
        return NSFetchRequest<Growth_height>(entityName: "Growth_height")
    }

    @NSManaged public var baby_id: Int64
    @NSManaged public var growth_date_height: String?
    @NSManaged public var growth_length_cm: Float
    @NSManaged public var growth_length_inc: Float
    @NSManaged public var height_id: Int64
    @NSManaged public var isLength_cm: Bool

}

extension Growth_height : Identifiable {
    

}
