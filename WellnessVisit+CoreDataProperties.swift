//
//  WellnessVisit+CoreDataProperties.swift
//  Baby_JournalApp
//
//  Created by Silstone on 10/06/21.
//
//

import Foundation
import CoreData


extension WellnessVisit {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<WellnessVisit> {
        return NSFetchRequest<WellnessVisit>(entityName: "WellnessVisit")
    }

    @NSManaged public var baby_id: Int64
    @NSManaged public var isWeight_kg: Bool
    @NSManaged public var wellness_id: Int64
    @NSManaged public var wellness_newVisit_Date: String?
    @NSManaged public var wellness_newVisit_FollowUpVisitDate: String?
    @NSManaged public var wellness_newVisit_Image: String?
    @NSManaged public var wellness_newVisit_Notes: String?
    @NSManaged public var wellness_newVisit_PediatricianName: String?
    @NSManaged public var wellness_newVisit_ReasonForVisit: String?
    @NSManaged public var wellness_visitInfo_Age_Months: String?
    @NSManaged public var wellness_VisitInfo_BP: String?
    @NSManaged public var wellness_visitInfo_HR: String?
    @NSManaged public var wellness_visitInfo_PO: String?
    @NSManaged public var wellness_visitInfo_RR: String?
    @NSManaged public var wellness_visitInfo_Temperature: String?
    @NSManaged public var wellness_visitInfo_time: String?
    @NSManaged public var wellness_VisitInfo_weight_kg: Float
    @NSManaged public var wellness_VisitInfo_weight_lbs: Float

}

extension WellnessVisit : Identifiable {

}
