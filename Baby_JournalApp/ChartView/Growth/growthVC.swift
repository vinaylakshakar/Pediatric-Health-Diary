//
//  growthVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 01/03/21.
//

import UIKit

class growthVC: UIViewController {

    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var view3: UIView!
    @IBOutlet weak var view2: UIView!
    @IBOutlet weak var view1: UIView!
    @IBOutlet weak var segment: UISegmentedControl!
    
    var isFromTimeLine = false
    var isEditFromTimeLine = false
    var EditTimeLineDict = [String:Any]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        segment.backgroundColor = .white
        self.segment.layer.backgroundColor = UIColor.white.cgColor
        self.tabBarController?.tabBar.isHidden = false
        scrollView.isScrollEnabled = true
        
        segment.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.white], for: UIControl.State.selected)
        segment.backgroundColor = UIColor(red: 255/255, green: 255/255, blue: 255/255, alpha: 1)

        // Do any additional setup after loading the view.
    }
    
    
    @IBAction func back_Action(_ sender: Any) {
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }else{
            self.navigationController?.popViewController(animated: true)
        }
        self.tabBarController?.tabBar.isHidden = false

    }
    @IBAction func cross_View(_ sender: Any) {
        self.tabBarController?.tabBar.isHidden = false

    }
    @IBAction func flipBtnAction(_ sender: UIButton) {
        
        if segment.selectedSegmentIndex == 0 {
            var myDict = [String:Any]()
            if !sender.isSelected {
                sender.isSelected = true
                myDict["type"] = "List"
            }else{
                sender.isSelected = false
                myDict["type"] = "Graph"
            }
            
            NotificationCenter.default.post(name: NSNotification.Name(rawValue: "updateHeightLayout"), object:myDict);
        }
        
        if segment.selectedSegmentIndex == 1 {
            var myDict = [String:Any]()
            if !sender.isSelected {
                sender.isSelected = true
                myDict["type"] = "List"
            }else{
                sender.isSelected = false
                myDict["type"] = "Graph"
            }
            
            NotificationCenter.default.post(name: NSNotification.Name(rawValue: "updateWeightLayout"), object:myDict);
        }
        
        if segment.selectedSegmentIndex == 2 {
            var myDict = [String:Any]()
            if !sender.isSelected {
                sender.isSelected = true
                myDict["type"] = "List"
            }else{
                sender.isSelected = false
                myDict["type"] = "Graph"
            }
            
            NotificationCenter.default.post(name: NSNotification.Name(rawValue: "updateHeadLayout"), object:myDict);
        }
        
    }
    

    @IBAction func action_Segment(_ sender: Any) {

        if segment.selectedSegmentIndex == 0 {
//            scrollView.scrollEnabled = false

            segment.tintColor = .white
            segment.layer.cornerRadius = 20.0
            view1.isHidden = false
            view2.isHidden = true
            view3.isHidden = true
            
        }
    else if segment.selectedSegmentIndex == 1 {


        segment.tintColor = .white
        segment.backgroundColor = .white
        segment.layer.cornerRadius = 20.0

                view2.isHidden = false
                view1.isHidden = true
                 view3.isHidden = true

            }
    else if segment.selectedSegmentIndex == 2 {
        segment.tintColor = .white
        segment.layer.cornerRadius = 20.0

        segment.backgroundColor = .white
                view2.isHidden = true
                view1.isHidden = true
                view3.isHidden = false
            }

    else {
        print("error")
         }

    }

}



@IBDesignable
    class DesignableSegmentControl: UISegmentedControl{
    }
    extension UISegmentedControl{
        @IBInspectable
        var textColor: UIColor{
            get {
                return self.textColor
            }
            set {
                let unselectedAttributes = [NSAttributedString.Key.foregroundColor: newValue,
                                            NSAttributedString.Key.font:  UIFont.systemFont(ofSize: 13, weight: UIFont.Weight.regular)]
                self.setTitleTextAttributes(unselectedAttributes, for: .normal)
                self.setTitleTextAttributes(unselectedAttributes, for: .selected)
            }
        }
    }
