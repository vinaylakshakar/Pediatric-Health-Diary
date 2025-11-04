//
//  ChooseEventDrawer.swift
//  Baby_JournalApp
//
//  Created by Silstone on 08/02/21.
//

import UIKit

class ChooseEventDrawer: UIViewController, UITableViewDelegate,UITableViewDataSource  {
    
    @IBOutlet weak var container: UIView!

    @IBOutlet weak var table: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        container.isHidden = true
        table.delegate = self
        table.dataSource = self

        // Do any additional setup after loading the view.
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 5
    }


    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "photosCell")
        
        if indexPath.row == 0 {
            
            let cell1 = tableView.dequeueReusableCell(withIdentifier: "photosCell") as! photosCell

            return cell1

        }
        else if indexPath.row == 1 {
            let cell2 = tableView.dequeueReusableCell(withIdentifier: "GenderCell") as! GenderCell
            return cell2

        }
        else if indexPath.row == 2 {
            let cell3 = tableView.dequeueReusableCell(withIdentifier: "BabyShowerCell") as! BabyShowerCell
            
            return cell3

        }
        else if indexPath.row == 3 {
            let cell4 = tableView.dequeueReusableCell(withIdentifier: "Sip_SeePartyCell") as! Sip_SeePartyCell
            
            return cell4

        }
        else if indexPath.row == 4 {
            let cell5 = tableView.dequeueReusableCell(withIdentifier: "AddNewCell") as! AddNewCell
            
            return cell5

        }
        
        return cell!

    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        container.isHidden = false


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


