//
//  diaper_InsightCell1.swift
//  Baby_JournalApp
//
//  Created by Silstone on 26/02/21.
//

import UIKit
import iOSDropDown

class diaper_InsightCell1: UITableViewCell,UIPickerViewDelegate,UIActionSheetDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate {

    @IBOutlet weak var drop_Btn: UIButton!
    @IBOutlet weak var select_type: UITextField!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }

}
