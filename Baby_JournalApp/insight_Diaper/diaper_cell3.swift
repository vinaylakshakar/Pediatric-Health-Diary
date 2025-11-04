//
//  diaper_cell3.swift
//  Baby_JournalApp
//
//  Created by Silstone on 19/04/21.
//

import UIKit

class diaper_cell3: UITableViewCell {

    @IBOutlet weak var button6: RadioButton!
    @IBOutlet weak var button5: RadioButton!
    @IBOutlet weak var button4: RadioButton!
    @IBOutlet weak var button3: RadioButton!
    @IBOutlet weak var button2: RadioButton!
    @IBOutlet weak var button1: RadioButton!
    
    lazy var radioButtons: [RadioButton] = {
        return [
            self.button1,
            self.button2,
            self.button3,
            self.button4,
            self.button5,
            self.button6
        ]
    }()


    override func awakeFromNib() {
        super.awakeFromNib()

        // Initialization code
    }
    @IBAction func RadioButtonClicked_1(_ sender: RadioButton) {
        updateRadioButton(sender)
    }
    @IBAction func RadioButtonClicked_2(_ sender: RadioButton) {
         updateRadioButton(sender)
    }
    @IBAction func RadioButtonClicked_3(_ sender: RadioButton) {
         updateRadioButton(sender)
    }
    @IBAction func RadioButtonClicked_4(_ sender: RadioButton) {
         updateRadioButton(sender)
    }
    @IBAction func RadioButtonClicked_5(_ sender: RadioButton) {
         updateRadioButton(sender)
    }
    @IBAction func RadioButtonClicked_6(_ sender: RadioButton) {
         updateRadioButton(sender)
    }


    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func updateRadioButton(_ sender: RadioButton){
        radioButtons.forEach { $0.isSelected = false }
        sender.isSelected = !sender.isSelected

    }
    
    func getSelectedRadioButton() -> RadioButton? {
        var radioButton: RadioButton?
         radioButtons.forEach { if($0.isSelected){ radioButton =  $0 } }
        return radioButton
    }
    

}
