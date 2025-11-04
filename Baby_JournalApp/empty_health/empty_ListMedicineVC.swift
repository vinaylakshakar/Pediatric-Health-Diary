//
//  empty_ListMedicineVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 31/03/21.
//

import UIKit

class empty_ListMedicineVC: UIViewController, UITableViewDelegate, UITableViewDataSource {
    

    @IBOutlet weak var table: UITableView!
    @IBOutlet weak var medicationView: UIView!
    @IBOutlet weak var backBtn: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()
        backBtn.isHidden = true
        medicationView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
        // Do any additional setup after loading the view.
    }
    
    @IBAction func backView(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
        self.tabBarController?.tabBar.isHidden = false

    }
    
    @IBAction func saveView(_ sender: Any) {
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
        self.tabBarController?.tabBar.isHidden = false

        let VC = storyBoard.instantiateViewController(withIdentifier: "MedicinesVC") as! MedicinesVC
        self.navigationController?.pushViewController(VC, animated: true)

    }
    
    @IBAction func addMedicine(_ sender: Any) {

        self.tabBarController?.tabBar.isHidden = true
        medicationView.isHidden = false
        backBtn.isHidden = false
    }
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 5
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
            if indexPath.row == 0 {
                return 70
            }
            else if indexPath.row == 1 {
                return 50
            }
            else if indexPath.row == 2 {
                return 50
            }
            else if indexPath.row == 3 {
                return 50
            }
            else if indexPath.row == 4 {
                return 100
            }
        
        return CGFloat()
        
        }
    

    
    @IBAction func crossView(_ sender: Any) {
        medicationView.isHidden = true
        backBtn.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "empty_medicineCell1")

        if indexPath.row == 0 {
            
            let cell5 = tableView.dequeueReusableCell(withIdentifier: "empty_medicineCell1", for: indexPath) as! empty_medicineCell1
            
            return cell5

        }
        else if indexPath.row == 1 {
            let cell1 = tableView.dequeueReusableCell(withIdentifier: "empty_medicineCell2", for: indexPath) as! empty_medicineCell2
            
            return cell1

        }
        else if indexPath.row == 2 {
            let cell2 = tableView.dequeueReusableCell(withIdentifier: "empty_medicineCell3", for: indexPath) as! empty_medicineCell3
            
            return cell2

        }
        else if indexPath.row == 3 {
            
            let cell3 = tableView.dequeueReusableCell(withIdentifier: "empty_medicineCell4", for: indexPath) as! empty_medicineCell4
            
            return cell3

        }
        else if indexPath.row == 4 {
            
            let cell4 = tableView.dequeueReusableCell(withIdentifier: "empty_medicineCell5", for: indexPath) as! empty_medicineCell5
            
            return cell4

        }
         return cell!

    }
}

        
    


