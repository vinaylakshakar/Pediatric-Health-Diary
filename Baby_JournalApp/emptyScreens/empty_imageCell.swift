//
//  empty_imageCell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 31/03/21.
//

import UIKit

class empty_imageCell: UITableViewCell, UITextFieldDelegate {

    @IBOutlet weak var selected_image: UIImageView!
    @IBOutlet weak var choose_Btn: UIButton!
    @IBOutlet weak var imagebtn: UIButton!
    @IBOutlet weak var eventTitleTxt: UITextField!
    @IBOutlet weak var playVideoBtn: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        eventTitleTxt.delegate = self
//        imagebtn.isHidden = false
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        if selected {
            self.contentView.backgroundColor = .white
        } else {
            self.contentView.backgroundColor = .white
        }

        // Configure the view for the selected state
    }
    
}
