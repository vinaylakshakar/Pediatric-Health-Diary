//
//  GrowthHeigthModel.swift
//  Baby_JournalApp
//
//  Created by Silstone on 20/04/21.
//

import Foundation
import CoreData

public class GrowthHeigthModel: Codable {
    var baby_id : Int64?
    var growth_date_height: String?
    var height_id : Int64?
    var isLength_cm: Bool?
    var growth_length_cm: Float?
    var growth_length_inc: Float?

}

extension GrowthHeigthModel {
    
    func SaveHeightTable() {
        DatabaseHelper.shareInstance.saveGrowth_heightData(HeightModelDict: ["baby_id": baby_id as Any, "growth_date_height":growth_date_height as Any, "height_id":height_id as Any, "isLength_cm":isLength_cm as Any,"growth_length_inc":growth_length_inc as Any,"growth_length_cm":growth_length_cm as Any ])

    }
    
    func deleteHeightInfo(){
        DatabaseHelper.shareInstance.deleteHeightData(height_id: height_id ?? 0)
    }
    
    func editHeightInfo() {
        
        DatabaseHelper.shareInstance.editHeightData(HeightModelDict: ["growth_date_height":growth_date_height as Any, "isLength_cm":isLength_cm as Any,"growth_length_inc":growth_length_inc as Any,"growth_length_cm":growth_length_cm as Any  ], height_id: height_id!)}



}
