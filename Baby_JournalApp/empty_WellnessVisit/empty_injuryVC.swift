//
//  empty_injuryVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 31/03/21.
//

import UIKit

class empty_injuryVC: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    @IBOutlet weak var backView: UIButton!
    @IBOutlet weak var table: UITableView!
    
    @IBOutlet weak var VisitView: UIView!
    let sections : [String: [String]] = [
      "Today": ["list1", "list2", "list3","list4", "list5", "list6"],
      "Yesterday": ["list1", "list2", "list3", "list4", "list5", "list6", "list7"]
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        VisitView.isHidden = true
        backView.isHidden = true
        // Do any additional setup after loading the view.
    }
    
    @IBAction func addnew_visit(_ sender: Any) {
        self.tabBarController?.tabBar.isHidden = true
        VisitView.isHidden = false
        backView.isHidden = false
        
    }
    
    @IBAction func back_Action(_ sender: Any) {
        
        self.navigationController?.popViewController(animated: true)
    }
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */
    @IBAction func saveView(_ sender: Any) {
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
        
        self.tabBarController?.tabBar.isHidden = false
        let VC = storyBoard.instantiateViewController(withIdentifier: "HealthCellVC") as! HealthCellVC
        self.navigationController?.pushViewController(VC, animated: true)

        
    }
    @IBAction func cross_View(_ sender: Any) {
        
        VisitView.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    func numberOfSections(in tableView: UITableView) -> Int {
        
            
               return sections.count
        
    }
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        
            return "Details"

        
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        if section == 0 {
           return 6
        }
        else if section == 1 {
            return 7

        }
        
        return 2

    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        
            
            if section == 0 {
                return 0
             }
            else if section == 1 {
                return 30
            }

        
        
        return 0
        
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        
            if indexPath.section == 0 {
                
                if indexPath.row == 0 {
                    return 225
                }
                else if indexPath.row == 1 {
                    return 75
                }
                else if indexPath.row == 2 {
                    return 138
                }
                else if indexPath.row == 3 {
                    return 58
                }
                else if indexPath.row == 4 {
                    return 58
                }

            }
            else if indexPath.section == 1 {
                
                if indexPath.row == 0 {
                    return 58
                }
                else if indexPath.row == 1 {
                    return 58
                }
                else if indexPath.row == 2 {
                    return 58
                }
                else if indexPath.row == 3 {
                    return 58
                }
                else if indexPath.row == 4 {
                    return 58
                }
                else if indexPath.row == 5 {
                    return 58
                }
                else if indexPath.row == 6 {
                    return 58
                }



            }
        return 50

        
        
    }


    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "VisitCell1")

        if indexPath.section == 0 {
            
            if indexPath.row == 0 {
                let cell1 = tableView.dequeueReusableCell(withIdentifier: "VisitCell1")
                return cell1!

            }
            else if indexPath.row == 1 {
                let cell2 = tableView.dequeueReusableCell(withIdentifier: "VisitCell2")
                
                return cell2!

            }
            else if indexPath.row == 2 {
                let cell5 = tableView.dequeueReusableCell(withIdentifier: "VisitCell3")
                
                return cell5!

            }
            else if indexPath.row == 3 {
                let cell6 = tableView.dequeueReusableCell(withIdentifier: "VisitCell4")
                
                return cell6!

            }
            else if indexPath.row == 4 {
                let cell6 = tableView.dequeueReusableCell(withIdentifier: "VisitCell5")
                
                return cell6!

            }
            else if indexPath.row == 5 {
                let cell6 = tableView.dequeueReusableCell(withIdentifier: "DetailVisit1")
                
                return cell6!

            }

            
        }
    
       else if indexPath.section == 1 {
            
            if indexPath.row == 0 {
               let cell7 = tableView.dequeueReusableCell(withIdentifier: "DetailVisit2")
               
               return cell7!

           }
           else if indexPath.row == 1 {
               let cell7 = tableView.dequeueReusableCell(withIdentifier: "DetailVisit3")
               
               return cell7!

           }
           else if indexPath.row == 2 {
               let cell9 = tableView.dequeueReusableCell(withIdentifier: "DetailVisit4")
               
               return cell9!

           }
           else if indexPath.row == 3 {
               let cell10 = tableView.dequeueReusableCell(withIdentifier: "DetailVisit5")
               
               return cell10!

           }
           else if indexPath.row == 4 {
               let cell11 = tableView.dequeueReusableCell(withIdentifier: "DetailVisit6")
               
               return cell11!

           }
           else if indexPath.row == 5 {
               let cell12 = tableView.dequeueReusableCell(withIdentifier: "DetailVisit7")
               
               return cell12!

           }
           else if indexPath.row == 6 {
               let cell13 = tableView.dequeueReusableCell(withIdentifier: "DetailVisit8")
               
               return cell13!

           }



        }
        return UITableViewCell()

    }
}
