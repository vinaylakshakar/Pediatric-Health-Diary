//
//  MedicationViewModel.swift
//  Baby_JournalApp
//
//  Created by Silstone on 31/03/21.
//

import Foundation
import CoreData
 
public class MedicationViewModel: Codable {
    
    var medication_Name : String?
    var medication_Dosage : String?
    var medication_Date : String?
    var medication_Time : String?
    var medication_Note : String?
    var medication_Id : Int64?
    var baby_id: Int64?
    
}

extension MedicationViewModel {
    
    func CreateMedicine() {
        DatabaseHelper.shareInstance.saveMedicineData(MedicationModelDict: ["medication_Name":medication_Name as Any,"medication_Dosage":medication_Dosage as Any,"medication_Date":medication_Date as Any,"medication_Time":medication_Time as Any,"medication_Note":medication_Note as Any,"medication_Id":medication_Id as Any,"baby_id":baby_id as Any])
    }
    
    func deleteMedicine(){
        DatabaseHelper.shareInstance.deleteMedicineData(medicine_id: medication_Id ?? 0)
    }
    
    func editMedicineInfo() {
        DatabaseHelper.shareInstance.editMedicineData(MedicationModelDict: ["medication_Name":medication_Name as Any, "medication_Dosage":medication_Dosage as Any, "medication_Date":medication_Date as Any ,"medication_Time":medication_Time as Any ,"medication_Note":medication_Note as Any], medicine_id: medication_Id!)
    }

}
