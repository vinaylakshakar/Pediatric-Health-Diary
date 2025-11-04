//
//  OtherVisit+CoreDataProperties.swift
//  Baby_JournalApp
//
//  Created by Silstone on 10/06/21.
//
//

import Foundation
import CoreData


extension OtherVisit {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<OtherVisit> {
        return NSFetchRequest<OtherVisit>(entityName: "OtherVisit")
    }

    @NSManaged public var baby_id: Int64
    @NSManaged public var isWeight_kg: Bool
    @NSManaged public var newVisit_Image: String?
    @NSManaged public var visitInfo_age_Months: String?
    @NSManaged public var visitInfo_BP: String?
    @NSManaged public var visitInfo_followup_Date: String?
    @NSManaged public var visitInfo_HR: String?
    @NSManaged public var visitInfo_id: Int64
    @NSManaged public var visitInfo_Notes: String?
    @NSManaged public var visitInfo_PediatricianName: String?
    @NSManaged public var visitInfo_PO: String?
    @NSManaged public var visitInfo_reason_for_Visit: String?
    @NSManaged public var visitInfo_RR: String?
    @NSManaged public var visitInfo_Temperature: String?
    @NSManaged public var visitInfo_visit_Date: String?
    @NSManaged public var visitInfo_visit_Time: String?
    @NSManaged public var visitInfo_weight_kg: Float
    @NSManaged public var visitInfo_weight_lbs: Float

}

extension OtherVisit : Identifiable {

}
