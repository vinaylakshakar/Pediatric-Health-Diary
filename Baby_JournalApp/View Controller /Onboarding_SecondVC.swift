//
//  Onboarding_SecondVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 05/02/21.
//

import UIKit

class Onboarding_SecondVC: UIViewController {
    
    @IBOutlet weak var label1: UILabel!


    override func viewDidLoad() {
        super.viewDidLoad()
        
        label1.text = "We at PHD are please\nto provide you this\nGrowth and\nDevelopment Diary\nfrom Newborn to\nAdolescent!"

        // Do any additional setup after loading the view.
    }
    
    @IBAction func next_view(_ sender: Any) {
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

        let VC = storyBoard.instantiateViewController(withIdentifier: "Onboarding_ThirdVC") as! Onboarding_ThirdVC
//        self.navigationController?.pushViewController(VC, animated: true)
        transitionVc1(vc: VC, duration: 0.3, type: .fromRight)


    }



}

extension UIViewController {
func transitionVc1(vc: UIViewController, duration: CFTimeInterval, type: CATransitionSubtype) {
    let customVcTransition = vc
    let transition = CATransition()
    transition.duration = duration
    transition.type = CATransitionType.push
    transition.subtype = type
    transition.timingFunction = CAMediaTimingFunction(name: CAMediaTimingFunctionName.easeInEaseOut)
    view.window!.layer.add(transition, forKey: kCATransition)
    self.navigationController?.pushViewController(customVcTransition, animated: false)

}}
