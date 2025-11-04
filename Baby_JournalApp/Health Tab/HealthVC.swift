//
//  HealthVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 09/02/21.
//

import UIKit

class HealthVC: UIViewController, UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    

    @IBOutlet weak var collection: UICollectionView!
    
    let Array_images = [UIImage(named: "abc"),UIImage(named: "fever (1)"), UIImage(named: "vaccine"), UIImage(named: "medicine") ]
    
    let Array_text = ["Wellness visit", "Illness/Injury Visit", "Vaccination", "Medication"]
    
    override func viewDidLoad() {
        super.viewDidLoad()

    }
    

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return Array_images.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "HealthCell", for: indexPath) as! HealthCell
        cell.cellimage.image = Array_images[indexPath.row]
        cell.cell_lbl.text = Array_text[indexPath.row]
        return cell
        
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if indexPath.row == 0 {
            
            let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

            let VC = storyBoard.instantiateViewController(withIdentifier: "HealthCellVC") as! HealthCellVC
            
            transitionVc3(vc: VC, duration: 0.3, type: .fromRight)

        }
        else if indexPath.row == 1 {
            let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

            let VC = storyBoard.instantiateViewController(withIdentifier: "InjuryVisitVC") as! InjuryVisitVC
            
            transitionVc3(vc: VC, duration: 0.3, type: .fromRight)

        }
        else if indexPath.row == 2 {
            let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

            let VC = storyBoard.instantiateViewController(withIdentifier: "VaccinationVC") as! VaccinationVC
            transitionVc3(vc: VC, duration: 0.3, type: .fromRight)

        }
        else if indexPath.row == 3 {
            let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

            let VC = storyBoard.instantiateViewController(withIdentifier: "MedicinesVC") as! MedicinesVC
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
        //iphone 11 pro
        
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

        
        return CGSize(width: collection.bounds.width/2, height: collection.bounds.height/2)
    }

    @IBAction func action_button(_ sender: Any) {
        
        
        
    }
}
