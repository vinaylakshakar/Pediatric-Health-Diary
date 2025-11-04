//
//  TermsConditionsVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 29/04/21.
//

import UIKit
import Firebase
import FirebaseDatabase
import iProgressHUD

class TermsConditionsVC: UIViewController {

    @IBOutlet weak var DescritionView: UITextView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupProgressHud(view: view)
        self.DescritionView.text = ""
        getTermsConditions()
        // Do any additional setup after loading the view.
    }
    
    func getTermsConditions() {
        self.view.showProgress()
        let ref = Database.database().reference().child(_Terms_Conditions)

        ref.observeSingleEvent(of: .value, with: { (snapshot) in
             if let dict = snapshot.value as? [String:Any] {
                  //Do not cast print it directly may be score is Int not string
            
                let htmlText = dict["TermsOfService"] as? String
                self.DescritionView.attributedText = htmlText?.htmlToAttributedString
                self.view.dismissProgress()
        }
    }){ error in
            print(error.localizedDescription)
          }
    }

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */
    @IBAction func backAction(_ sender: UIButton) {
        self.dismiss(animated: true, completion: nil)
    }


}

