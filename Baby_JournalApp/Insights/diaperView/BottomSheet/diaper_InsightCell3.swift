//
//  diaper_InsightCell3.swift
//  Baby_JournalApp
//
//  Created by Silstone on 26/02/21.
//

import UIKit

class diaper_InsightCell3: UITableViewCell {
    
    @IBOutlet weak var selected5: RadioButton!
    @IBOutlet weak var selected4: RadioButton!
    @IBOutlet weak var selected3: RadioButton!
    @IBOutlet weak var selectBtn2: RadioButton!
    @IBOutlet weak var selectBtn1: RadioButton!
    @IBOutlet weak var selectBtn: RadioButton!
    
    lazy var radioButtons: [RadioButton] = {
        return [
            self.selected5,
            self.selected4,
            self.selected3,
            self.selectBtn,
            self.selectBtn1,
            self.selectBtn2
        ]
    }()




    override func awakeFromNib() {
        super.awakeFromNib()

        
        // Initialization code
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func updateRadioBtn(_ sender: RadioButton) {
        updateRadioButton(sender)

    }
    
    func updateRadioButton(_ sender: RadioButton){
        radioButtons.forEach { $0.isSelected = false }
        sender.isSelected = !sender.isSelected
        print("button Selected",sender.tag)
    }
    
    func getSelectedRadioButton() -> RadioButton? {
        var radioButton: RadioButton?
         radioButtons.forEach { if($0.isSelected){ radioButton =  $0 } }
        return radioButton
    }

}
