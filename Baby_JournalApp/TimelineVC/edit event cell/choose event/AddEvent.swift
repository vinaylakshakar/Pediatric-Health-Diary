//
//  AddEvent.swift
//  Baby_JournalApp
//
//  Created by Silstone on 08/02/21.
//

import UIKit

class AddEvent: UIViewController, UITextFieldDelegate {
    
    var isScroll = false
    
    override var preferredStatusBarStyle: UIStatusBarStyle {
       return .lightContent
     }

    @IBOutlet weak var txtfld: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()
        txtfld.becomeFirstResponder()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func action_save(_ sender: Any) {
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
