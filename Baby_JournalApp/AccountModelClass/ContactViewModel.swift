//
//  ContactViewModel.swift
//  Baby_JournalApp
//
//  Created by Silstone on 16/07/21.
//

import Foundation
import CoreData

public class ContactViewModel: Codable {
    
    var contact_type : String?
    var contact_name : String?
    var contact_address : String?
    var contact_phone : String?
    var contact_id: Int64?
    var baby_id: Int64?

}

extension ContactViewModel {
    
    func CreateContacts() {
        DatabaseHelper.shareInstance.saveContactsData(ContactModelDict: ["contact_type":contact_type as Any,"contact_name":contact_name as Any,"contact_address":contact_address as Any,"contact_phone":contact_phone as Any,"contact_id":contact_id as Any,"baby_id":baby_id as Any])
    }
    
    func deleteContacts(){
        DatabaseHelper.shareInstance.deleteContactsData(contact_id: contact_id ?? 0)
    }
    
    func editContactsInfo() {
        DatabaseHelper.shareInstance.editContactsData(ContactModelDict: ["contact_type":contact_type as Any,"contact_name":contact_name as Any,"contact_address":contact_address as Any,"contact_phone":contact_phone as Any,"baby_id":baby_id as Any], contact_id: contact_id!)
    }
//
//    func deleteEventInfo(onboarding:EventViewModel) {
//        DatabaseHelper.shareInstance.deleteEventData(index: IndexValue ?? 0)
//    }

 }
