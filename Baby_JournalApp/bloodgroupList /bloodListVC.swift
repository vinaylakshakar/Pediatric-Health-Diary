//
//  bloodListVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 22/06/21.
//

import UIKit

protocol bloodTypeDelegate {
    func bloodtype(list_label: String)
}

class bloodListVC: UIViewController, UITableViewDelegate, UITableViewDataSource {
    var selectedStr:String?

    var delegate : bloodTypeDelegate!
    @IBOutlet weak var table: UITableView!
    let bloodGroupArray = ["A+", "A-"," B+", "B-", "O+", "O-", "AB+"," A"]

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
}
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50 
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return bloodGroupArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "bloodListCell", for: indexPath) as! bloodListCell
        cell.bloodtype_text.text = bloodGroupArray[indexPath.row]
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let cell1 = tableView.cellForRow(at: indexPath) as! bloodListCell
        cell1.bloodtype_text.text = bloodGroupArray[indexPath.row]
        print("select type-\(cell1.bloodtype_text.text!)")
        selectedStr = "\(cell1.bloodtype_text.text!)"
        
    }

    @IBAction func cancelView(_ sender: Any) {
        self.delegate.bloodtype(list_label: "")

    }
    @IBAction func saveBtn(_ sender: Any) {

        self.delegate?.bloodtype(list_label: selectedStr!)
        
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
