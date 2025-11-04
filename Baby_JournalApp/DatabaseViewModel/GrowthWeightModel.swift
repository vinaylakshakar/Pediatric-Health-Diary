//
//  GrowthWeightModel.swift
//  Baby_JournalApp
//
//  Created by Silstone on 20/04/21.
//

import Foundation
import CoreData

public class GrowthWeightModel: Codable {
    var baby_id : Int64?
    var growth_date_weight: String?
    var weight_id : Int64?
    var growth_weight_kg: Float?
    var isWeight_kg: Bool?
    var growth_weight_lbs: Float?

}

extension GrowthWeightModel {
    
    func SaveWeightTable() {
        DatabaseHelper.shareInstance.saveGrowth_weightData(WeightModelDict: ["baby_id":baby_id as Any, "growth_date_weight":growth_date_weight as Any, "weight_id":weight_id as Any, "isWeight_kg":isWeight_kg as Any,"growth_weight_lbs":growth_weight_lbs as Any,"growth_weight_kg":growth_weight_kg as Any  ])
    }
    
    func deleteWeightInfo(){
        DatabaseHelper.shareInstance.deleteWeightData(weight_id: weight_id ?? 0)
        
    }
    
    func editWeightInfo() {
        
        DatabaseHelper.shareInstance.editWeightData(WeightModelDict: ["growth_date_weight":growth_date_weight as Any, "isWeight_kg":isWeight_kg as Any,"growth_weight_lbs":growth_weight_lbs as Any,"growth_weight_kg":growth_weight_kg as Any ], weight_id: weight_id!)


    }

}
