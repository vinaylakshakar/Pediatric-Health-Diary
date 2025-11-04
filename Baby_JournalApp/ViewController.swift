//
//  ViewController.swift
//  Baby_JournalApp
//
//  Created by Silstone on 29/01/21.
//

import UIKit

class ViewController: UIPageViewController, UIPageViewControllerDelegate, UIPageViewControllerDataSource {
    
    lazy  var viewControllerList:[UIViewController] = {
         let sb = UIStoryboard(name: "Main", bundle: nil)
         let vc4 = self.storyboard?.instantiateViewController(withIdentifier: "Onboarding_firstVC") as! Onboarding_firstVC
         let vc3 = self.storyboard?.instantiateViewController(withIdentifier: "Onboarding_SecondVC") as! Onboarding_SecondVC
         let vc2 = self.storyboard?.instantiateViewController(withIdentifier: "Onboarding_ThirdVC") as! Onboarding_ThirdVC
         return[vc4,vc3,vc2]
        }()

    @IBOutlet weak var contain: UIView!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.dataSource = self
       
//        self.view.backgroundColor = UIColor(red:0.69, green:0.86, blue:0.75, alpha:1.0)
       if  let firstViewController = viewControllerList.first{
         self.setViewControllers([firstViewController], direction:.forward, animated: true, completion: nil)
        }

        // Do any additional setup after loading the view.
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
          guard let vcIndex = viewControllerList.index(of:viewController) else {return nil}
          let perviousIndex = vcIndex - 1
          guard perviousIndex >= 0 else {return nil}
          guard viewControllerList.count > perviousIndex else {return nil}
          return viewControllerList[perviousIndex]
      }
      
      func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
          
          guard let vcIndex = viewControllerList.index(of: viewController)else {return nil}
          let nextIndex = vcIndex + 1
          guard viewControllerList.count != nextIndex else{return nil}
          guard viewControllerList.count > nextIndex else{return nil}
          return viewControllerList[nextIndex]
          
    
      }
      func presentationCount(for pageViewController: UIPageViewController) -> Int {
          return viewControllerList.count
      }
    
    
      func presentationIndex(for pageViewController: UIPageViewController) -> Int {
          return 0
      }


}

extension UITextField{
        @IBInspectable var placeHolderColor: UIColor? {
            get {
                return self.placeHolderColor
            }
            set {
                self.attributedPlaceholder = NSAttributedString(string:self.placeholder != nil ?
    self.placeholder! : "",
    attributes:[NSAttributedString.Key.foregroundColor : newValue!])
            }
        }
}
