//
//  Pumping+CoreDataProperties.swift
//  
//
//  Created by Silstone on 10/05/21.
//
//

import Foundation
import CoreData


extension Pumping {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Pumping> {
        return NSFetchRequest<Pumping>(entityName: "Pumping")
    }

    @NSManaged public var baby_id: Int64
    @NSManaged public var pumping_date: String?
    @NSManaged public var pumping_left: Float
    @NSManaged public var pumping_id: Int64
    @NSManaged public var pumping_note: String?
    @NSManaged public var pumping_right: Float
    @NSManaged public var pumping_time: String?

}
