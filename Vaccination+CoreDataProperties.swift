//
//  Vaccination+CoreDataProperties.swift
//  Baby_JournalApp
//
//  Created by Silstone on 29/04/21.
//
//

import Foundation
import CoreData


extension Vaccination {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Vaccination> {
        return NSFetchRequest<Vaccination>(entityName: "Vaccination")
    }

    @NSManaged public var baby_id: Int64
    @NSManaged public var vaccine_Date: String?
    @NSManaged public var vaccine_Title: String?
    @NSManaged public var vaccine_id: Int64
    @NSManaged public var timeStamp: Int64

}

extension Vaccination : Identifiable {

}
