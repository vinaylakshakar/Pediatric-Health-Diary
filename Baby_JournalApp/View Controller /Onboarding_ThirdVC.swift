//
//  Onboarding_ThirdVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 05/02/21.
//

import UIKit

class Onboarding_ThirdVC: UIViewController {

    @IBOutlet weak var label2: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        label2.text = "It 's the intelligent way\nof Keeping up with\nYour Baby's most\nMemorable Milestone!"

        // Do any additional setup after loading the view.
    }
    

    @IBAction func next(_ sender: Any) {
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

        let VC = storyBoard.instantiateViewController(withIdentifier: "RegisterVC") as! RegisterVC
//        self.navigationController?.pushViewController(VC, animated: true)
        
        transitionVc2(vc: VC, duration: 0.3, type: .fromRight)
        //AppLaunch.presentLogin(vc: self)
        _APP_MANAGER.setTutorialViewed(state: true)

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

extension UIViewController {
func transitionVc2(vc: UIViewController, duration: CFTimeInterval, type: CATransitionSubtype) {
    let customVcTransition = vc
    let transition = CATransition()
    transition.duration = duration
    transition.type = CATransitionType.push
    transition.subtype = type
    transition.timingFunction = CAMediaTimingFunction(name: CAMediaTimingFunctionName.easeInEaseOut)
    view.window!.layer.add(transition, forKey: kCATransition)
    self.navigationController?.pushViewController(customVcTransition, animated: false)

}}
