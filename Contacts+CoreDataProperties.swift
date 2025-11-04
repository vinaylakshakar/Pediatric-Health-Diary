//
//  Contacts+CoreDataProperties.swift
//  Baby_JournalApp
//
//  Created by Silstone on 16/07/21.
//
//

import Foundation
import CoreData


extension Contacts {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Contacts> {
        return NSFetchRequest<Contacts>(entityName: "Contacts")
    }

    @NSManaged public var contact_type: String?
    @NSManaged public var contact_name: String?
    @NSManaged public var contact_address: String?
    @NSManaged public var contact_phone: String?
    @NSManaged public var contact_id: Int64
    @NSManaged public var baby_id: Int64

}

extension Contacts : Identifiable {

}
