//
//  Growth_weight+CoreDataProperties.swift
//  Baby_JournalApp
//
//  Created by Silstone on 10/06/21.
//
//

import Foundation
import CoreData


extension Growth_weight {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Growth_weight> {
        return NSFetchRequest<Growth_weight>(entityName: "Growth_weight")
    }

    @NSManaged public var baby_id: Int64
    @NSManaged public var growth_date_weight: String?
    @NSManaged public var growth_weight_kg: Float
    @NSManaged public var growth_weight_lbs: Float
    @NSManaged public var isWeight_kg: Bool
    @NSManaged public var weight_id: Int64

}

extension Growth_weight : Identifiable {

}
