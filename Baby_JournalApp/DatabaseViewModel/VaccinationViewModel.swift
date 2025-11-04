//
//  VaccinationViewModel.swift
//  Baby_JournalApp
//
//  Created by Silstone on 31/03/21.
//

import Foundation
import CoreData

public class VaccinationViewModel: Codable {
    var vaccine_Title : String?
    var vaccine_Date : String?
    var baby_id : Int64?
    var vaccine_id: Int64?
    var timeStamp: Int64?
    
}

extension VaccinationViewModel {
    
    func CreateVaccine() {
        DatabaseHelper.shareInstance.AddVaccination(AddVaccineDict: ["vaccine_Date":vaccine_Date as Any, "vaccine_Title":vaccine_Title as Any,"baby_id":baby_id as Any , "vaccine_id": vaccine_id as Any,"timeStamp": timeStamp as Any])

    }
    func deleteVaccinationInfo(){
        DatabaseHelper.shareInstance.deleteVaccinationData(Vaccine_id: vaccine_id ?? 0 )
    }
    
    func editVaccinationInfo() {
        DatabaseHelper.shareInstance.editVaccineData(AddVaccineDict: ["vaccine_Date":vaccine_Date as Any, "vaccine_Title":vaccine_Title as Any,"timeStamp": timeStamp as Any], Vaccine_id: vaccine_id!)
    }

}
