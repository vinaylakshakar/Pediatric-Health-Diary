//
//  BreastFeeding+CoreDataProperties.swift
//  Baby_JournalApp
//
//  Created by Silstone on 19/04/21.
//
//

import Foundation
import CoreData


extension BreastFeeding {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<BreastFeeding> {
        return NSFetchRequest<BreastFeeding>(entityName: "BreastFeeding")
    }

    @NSManaged public var baby_id: Int64
    @NSManaged public var left_breast_time: String?
    @NSManaged public var right_breast_time: String?
    @NSManaged public var breastfeed_date: String?
    @NSManaged public var breastfeed_time: String?
    @NSManaged public var breastfeed_note: String?
    @NSManaged public var breastfeed_id: Int64

}

extension BreastFeeding : Identifiable {

}
