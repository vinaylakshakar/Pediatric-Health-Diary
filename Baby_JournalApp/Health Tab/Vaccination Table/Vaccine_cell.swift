//
//  Vaccine_cell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 31/08/21.
//

import UIKit

class Vaccine_cell: UITableViewCell {

    @IBOutlet weak var label_text: UILabel!
    
    @IBOutlet weak var babyname: UILabel!
    @IBOutlet weak var babyImage1: UIImageView!
    @IBOutlet weak var babyImage2: UIImageView!
    @IBOutlet weak var labelImage: UILabel!
    @IBOutlet weak var image_View1: UIView!
    @IBOutlet weak var betweenLine: UIImageView!
    @IBOutlet weak var image_View: UIView!
    @IBOutlet weak var add1: UIButton!
    @IBOutlet weak var edit: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
