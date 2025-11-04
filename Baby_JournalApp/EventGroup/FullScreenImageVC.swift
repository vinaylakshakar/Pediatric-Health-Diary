//
//  FullScreenImageVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 18/05/21.
//

import UIKit

class FullScreenImageVC: UIViewController {

    @IBOutlet weak var fullImageView: UIImageView!
    var ImagePathUrl: String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        fullImageView.kf.setImage(with: URL(string: ImagePathUrl!))
        // Do any additional setup after loading the view.
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
