//
//  Onboarding+CoreDataProperties.swift
//  Baby_JournalApp
//
//  Created by Silstone on 04/08/21.
//
//

import Foundation
import CoreData


extension Onboarding {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Onboarding> {
        return NSFetchRequest<Onboarding>(entityName: "Onboarding")
    }

    @NSManaged public var baby_birthCertificateImage: String?
    @NSManaged public var baby_Circumference_cm: Float
    @NSManaged public var baby_Circumference_inc: Float
    @NSManaged public var baby_footPrintImage: String?
    @NSManaged public var baby_headCircumference: Float
    @NSManaged public var baby_id: Int64
    @NSManaged public var baby_length_cm: Float
    @NSManaged public var baby_length_inch: Float
    @NSManaged public var baby_name: String?
    @NSManaged public var baby_profileImage: String?
    @NSManaged public var birth_date: String?
    @NSManaged public var birth_mode: String?
    @NSManaged public var birth_time: String?
    @NSManaged public var birth_weight_kg: Float
    @NSManaged public var birth_weight_lbs: Float
    @NSManaged public var blood_bank_location: String?
    @NSManaged public var blood_type: String?
    @NSManaged public var born_hospital: String?
    @NSManaged public var is_normal_for_NewBornScreen: Bool
    @NSManaged public var is_opt_for_card_bloodBanking: Bool
    @NSManaged public var is_passed_for_HearingScreening: Bool
    @NSManaged public var isCircumference_cm: Bool
    @NSManaged public var isLength_cm: Bool
    @NSManaged public var isWeight_kg: Bool
    @NSManaged public var sex: String?
    @NSManaged public var event: NSSet?

}

// MARK: Generated accessors for event
extension Onboarding {

    @objc(addEventObject:)
    @NSManaged public func addToEvent(_ value: Event)

    @objc(removeEventObject:)
    @NSManaged public func removeFromEvent(_ value: Event)

    @objc(addEvent:)
    @NSManaged public func addToEvent(_ values: NSSet)

    @objc(removeEvent:)
    @NSManaged public func removeFromEvent(_ values: NSSet)

}

extension Onboarding : Identifiable {

}
