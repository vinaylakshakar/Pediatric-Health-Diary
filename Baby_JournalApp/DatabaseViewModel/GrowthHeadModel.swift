//
//  GrowthHeadModel.swift
//  Baby_JournalApp
//
//  Created by Silstone on 20/04/21.
//

import Foundation
import CoreData

public class GrowthHeadModel: Codable {
    
    var baby_id : Int64?
    var growth_head_date: String?
    var head_id : Int64?
    var isLength_cm: Bool?
    var growth_head_height_inc : Float?
    var growth_head_height_cm : Float?
}

extension GrowthHeadModel {
    
    func SaveHeadTable() {
        DatabaseHelper.shareInstance.saveGrowth_headData(HeadModelDict: ["baby_id":baby_id as Any, "growth_head_date":growth_head_date as Any, "head_id":head_id as Any,"growth_head_height_inc": growth_head_height_inc as Any,"growth_head_height_cm": growth_head_height_cm as Any,"isLength_cm": isLength_cm as Any ] )
        
    }
    
    func deleteHeadInfo(){
        DatabaseHelper.shareInstance.deleteHeadData(head_id: head_id ?? 0)
        
    }
    
    func editHeadInfo() {
        DatabaseHelper.shareInstance.editHeadData(HeadModelDict: [ "growth_head_date":growth_head_date as Any,"growth_head_height_inc": growth_head_height_inc as Any,"growth_head_height_cm": growth_head_height_cm as Any,"isLength_cm": isLength_cm as Any ], head_id: head_id!)
    }

}
