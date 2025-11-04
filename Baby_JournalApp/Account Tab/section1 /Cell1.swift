//
//  Cell1.swift
//  Baby_JournalApp
//
//  Created by Silstone on 11/02/21.
//

import UIKit

class Cell1: UITableViewCell {

    @IBOutlet weak var switchBtn: UISwitch!
    @IBOutlet weak var label: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

    @IBAction func valueChanged(_ sender: UISwitch) {
        
        if sender.isOn {
            _APP_MANAGER.setUserNotofication(state: true)
        }else{
            _APP_MANAGER.setUserNotofication(state: false)
        }
        
    }
}
