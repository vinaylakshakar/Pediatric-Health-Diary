//
//  Medication+CoreDataProperties.swift
//  Baby_JournalApp
//
//  Created by Silstone on 16/04/21.
//
//

import Foundation
import CoreData


extension Medication {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Medication> {
        return NSFetchRequest<Medication>(entityName: "Medication")
    }

    @NSManaged public var baby_id: Int64
    @NSManaged public var medication_Date: String?
    @NSManaged public var medication_Dosage: String?
    @NSManaged public var medication_Id: Int64
    @NSManaged public var medication_Name: String?
    @NSManaged public var medication_Note: String?
    @NSManaged public var medication_Time: String?

}

extension Medication : Identifiable {

}
