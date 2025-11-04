//
//  InformationCell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 15/02/21.
//

import UIKit

class InformationCell: UITableViewCell {

    @IBOutlet weak var dropdown1: UIButton!
    
    @IBOutlet weak var segment_first: UISegmentedControl!
    @IBOutlet weak var segment_second: UISegmentedControl!
    @IBOutlet weak var segment_third: UISegmentedControl!

    
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        segment_first.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.black], for: UIControl.State.selected)

        segment_first.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        segment_first.layer.cornerRadius = 15.0
        segment_second.layer.cornerRadius = 15.0
        segment_third.layer.cornerRadius = 15.0
        segment_first.layer.borderWidth = 1
        segment_second.layer.borderWidth = 1
        segment_third.layer.borderWidth = 1

         segment_second.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.black], for: UIControl.State.selected)
        segment_second.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1);      segment_third.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.black], for: UIControl.State.selected)
        segment_third.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)

        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    @IBAction func action_segment1(_ sender: Any) {
        segment_first.layer.cornerRadius = 15.0
        segment_first.backgroundColor = #colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 1)

    }

    @IBAction func action_segment2(_ sender: Any) {
        segment_second.layer.cornerRadius = 15.0
        segment_second.backgroundColor = .clear

    }
    
    @IBAction func action_segment3(_ sender: Any) {
        segment_third.layer.cornerRadius = 15.0
        segment_third.backgroundColor = #colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 1)

    }

    
}
