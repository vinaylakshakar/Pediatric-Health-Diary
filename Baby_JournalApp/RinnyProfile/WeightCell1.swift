//
//  WeightCell1.swift
//  Baby_JournalApp
//
//  Created by Silstone on 16/03/21.
//

import UIKit

class WeightCell1: UITableViewCell {

    @IBOutlet weak var circumference_Btn: UIButton!
    @IBOutlet weak var lengthBtn: UIButton!
    @IBOutlet weak var weightBtn: UIButton!
    @IBOutlet weak var head: UITextField!
    @IBOutlet weak var length: UITextField!
    @IBOutlet weak var birthWeight: UITextField!
    @IBOutlet weak var weightUnit: UILabel!
    @IBOutlet weak var lengthUnit: UILabel!
    @IBOutlet weak var headCircumferenceUnit: UILabel!
    
    @IBOutlet weak var birthWeightWidth: NSLayoutConstraint!
    @IBOutlet weak var lengthWidth: NSLayoutConstraint!
    @IBOutlet weak var headWidth: NSLayoutConstraint!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func passdata1(address: String) {
        
    }


}
