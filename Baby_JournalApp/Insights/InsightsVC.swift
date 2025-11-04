//
//  InsightsVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 11/02/21.
//

import UIKit

class InsightsVC: UIViewController,UICollectionViewDelegate , UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    
    let Array_images = [UIImage(named: "feeding-bottle"),UIImage(named: "breastfeeding"), UIImage(named: "diaper"), UIImage(named: "baby (3)"),UIImage(named: "breast-pump"), UIImage(named: "ruler"),UIImage(named: "knowledge") ]
    
    let Array_text = ["Feeding", "Breast feeding", "Diaper", "Sleep","Pumping", "Growth", "Grow and Learn"]


    @IBOutlet weak var collection: UICollectionView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return Array_images.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "InsightCell", for: indexPath) as! InsightCell
        cell.imageview.image = Array_images[indexPath.row]
        cell.label.text = Array_text[indexPath.row]
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if indexPath.row == 0 {
            let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

            let VC = storyBoard.instantiateViewController(withIdentifier: "FeedingChartVC") as! FeedingChartVC
            transitionVc3(vc: VC, duration: 0.3, type: .fromRight)

        }
        else if indexPath.row == 1 {
            let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

            let VC = storyBoard.instantiateViewController(withIdentifier: "breastFeedVC") as! breastFeedVC
            transitionVc3(vc: VC, duration: 0.3, type: .fromRight)

        }
        else if indexPath.row == 2 {
            let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

            let VC = storyBoard.instantiateViewController(withIdentifier: "diaperVC") as! diaperVC
            transitionVc3(vc: VC, duration: 0.3, type: .fromRight)

        }
        else if indexPath.row == 3 {
            let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

            let VC = storyBoard.instantiateViewController(withIdentifier: "SleepVC") as! SleepVC
            transitionVc3(vc: VC, duration: 0.3, type: .fromRight)

        }
        else if indexPath.row == 4 {
            let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

            let VC = storyBoard.instantiateViewController(withIdentifier: "pumpingVC") as! pumpingVC
            transitionVc3(vc: VC, duration: 0.3, type: .fromRight)

        }
        else if indexPath.row == 5 {
            let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

            let VC = storyBoard.instantiateViewController(withIdentifier: "growthVC") as! growthVC
            transitionVc3(vc: VC, duration: 0.3, type: .fromRight)

        }
           else if indexPath.row == 6 {
            let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

            let VC = storyBoard.instantiateViewController(withIdentifier: "Grow_LearnVC") as! Grow_LearnVC
            VC.isFromInsight = true
            transitionVc3(vc: VC, duration: 0.3, type: .fromRight)

        }

        }
        
    

    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let layout = collectionViewLayout as! UICollectionViewFlowLayout
        let numberOfItemsPerRow: CGFloat = 2.0; print("")

        if view.frame.width == 414 && view.frame.height == 896 {

            let itemWidthtop = (collection.bounds.width - layout.minimumLineSpacing) / numberOfItemsPerRow
            let itemWidthdown = (collection.bounds.width - layout.minimumLineSpacing) / numberOfItemsPerRow

            return CGSize(width: 161, height: 161)

        }
        //iphone 8
        else if view.frame.width == 375 && view.frame.height == 667  {

            let itemWidthtop = (collection.bounds.width - layout.minimumLineSpacing) / numberOfItemsPerRow
            let itemWidthdown = (collection.bounds.width - layout.minimumLineSpacing) / numberOfItemsPerRow
            
            return CGSize(width: 150, height: 150)

        }
        else if view.frame.width == 375 && view.frame.height == 812  {

            let itemWidthtop = (collection.bounds.width - layout.minimumLineSpacing) / numberOfItemsPerRow
            let itemWidthdown = (collection.bounds.width - layout.minimumLineSpacing) / numberOfItemsPerRow
            
            return CGSize(width: 150, height: 150)

        }

        //iphone 8 plus
        else if view.frame.width == 414 && view.frame.height == 736  {

            let itemWidthtop = (collection.bounds.width - layout.minimumLineSpacing) / numberOfItemsPerRow
            let itemWidthdown = (collection.bounds.width - layout.minimumLineSpacing) / numberOfItemsPerRow

            return CGSize(width: 161, height: 161)

        }
        
        //Other upper version
        else if view.frame.width > 414 || view.frame.height > 736  {

            let itemWidthtop = (collection.bounds.width - layout.minimumLineSpacing) / numberOfItemsPerRow
            let itemWidthdown = (collection.bounds.width - layout.minimumLineSpacing) / numberOfItemsPerRow

            return CGSize(width: 161, height: 161)

        }

        
        return CGSize(width: collection.bounds.width/2, height: collection.bounds.height/2)
    }


}
