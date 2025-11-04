//
//  note_InsightCell.swift
//  Baby_JournalApp
//
//  Created by Silstone on 28/06/21.
//

import UIKit

class note_InsightCell: UITableViewCell, UITextViewDelegate {

    @IBOutlet weak var notefld: UITextView!
    override func awakeFromNib() {
        super.awakeFromNib()
        notefld.delegate = self
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
