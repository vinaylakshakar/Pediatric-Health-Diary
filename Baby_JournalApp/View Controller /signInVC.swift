//
//  signInVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 01/02/21.
//

import UIKit
import CoreData

class signInVC: UIViewController {

    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var txtPassword: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }

    @IBAction func register_Action(_ sender: Any) {
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

        let VC = storyBoard.instantiateViewController(withIdentifier: "RegisterVC") as! RegisterVC
//        self.navigationController?.pushViewController(VC, animated: true)
        transitionVc2(vc: VC, duration: 0.3, type: .fromRight)

    }
    
    @IBAction func Continue(_ sender: Any) {
        
//        var dict = ["emailfld":txtEmail.text,"passwordfld":txtPassword.text]
//
//        DataBaseHelper.shareInstance.save(object: dict as! [String: String])
        
    }
    @IBAction func forgot_password(_ sender: Any) {
        
    }
}




