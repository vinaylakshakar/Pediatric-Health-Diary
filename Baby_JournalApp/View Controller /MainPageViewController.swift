//
//  MainPageViewController.swift
//  Baby_JournalApp
//
//  Created by Silstone on 01/02/21.
//

import UIKit

class MainPageViewController: UIPageViewController, UIPageViewControllerDataSource, UIPageViewControllerDelegate {
    
    var pageControl = UIPageControl()
    var currentIndex: Int!

    func newVc(viewController: String) -> UIViewController {
        return UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: viewController)
    }
    
    lazy  var viewControllerList:[UIViewController] = {
         let sb = UIStoryboard(name: "Main", bundle: nil)
         let vc4 = self.storyboard?.instantiateViewController(withIdentifier: "Onboarding_firstVC") as! Onboarding_firstVC
         let vc3 = self.storyboard?.instantiateViewController(withIdentifier: "Onboarding_SecondVC") as! Onboarding_SecondVC
        let vc2 = self.storyboard?.instantiateViewController(withIdentifier: "Onboarding_ThirdVC") as! Onboarding_ThirdVC
        
         return[vc4,vc3,vc2]
        }()


    override func viewDidLoad() {
        super.viewDidLoad()
        self.dataSource = self

        // This sets up the first view that will show up on our page control
        if let firstViewController = viewControllerList.first {
            setViewControllers([firstViewController],
                               direction: .forward,
                               animated: true,
                               completion: nil)
        }
        self.delegate = self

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

    
    
    func pageViewController(_ pageViewController: UIPageViewController, didFinishAnimating finished: Bool, previousViewControllers: [UIViewController], transitionCompleted completed: Bool) {
        let pageContentViewController = pageViewController.viewControllers![0]
        self.pageControl.currentPage = viewControllerList.index(of: pageContentViewController)!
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

    
  
    
