//
//  PumpingViewModel.swift
//  Baby_JournalApp
//
//  Created by Silstone on 20/04/21.
//

import Foundation
import CoreData

public class PumpingViewModel: Codable {
    var pumping_date : String?
    var baby_id : Int64?
    var pumping_time : String?
    var pumping_id: Int64?
    var pumping_note: String?
    var pumping_left: Float?
    var pumping_right: Float?
}

extension PumpingViewModel {
    
    func SavePumpingTable() {
        DatabaseHelper.shareInstance.savePumpingData(PumpingModelDict: ["pumping_date": pumping_date as Any,"pumping_left":pumping_left as Any,"baby_id": baby_id as Any, "pumping_time": pumping_time as Any, "pumping_right": pumping_right as Any, "pumping_id": pumping_id as Any, "pumping_note": pumping_note as Any])

    }
    func deletePumping(){
        DatabaseHelper.shareInstance.deletePumpingData(pumping_id: pumping_id ?? 0)
    }

    func EditPumpingTable() {
        DatabaseHelper.shareInstance.editPumingData(PumpingModelDict: ["pumping_date":pumping_date as Any, "pumping_note":pumping_note as Any,"pumping_time":pumping_time as Any,"pumping_left":pumping_left as Any,"pumping_right": pumping_right as Any], pumping_id: pumping_id!)
    }


}
