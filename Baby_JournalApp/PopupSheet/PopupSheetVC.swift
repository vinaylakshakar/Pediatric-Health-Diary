//
//  PopupSheetVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 30/04/21.
//

import UIKit

protocol popUpselectedDelegateProtocol {
    func sendDataToFirstViewController(selectedData: String)
}
class PopupSheetVC: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var headerLabel: UILabel!
    @IBOutlet weak var popupTable: UITableView!
    @IBOutlet weak var saveBtn: UIButton!
    @IBOutlet weak var doneBtn: UIButton!
    @IBOutlet weak var cancelBtn: UIButton!
    
    var Array = ["Type","Loose", "Firm", "Option 3"]
    var delegate: popUpselectedDelegateProtocol? = nil
    var selectedStr:String?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return Array.count
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        return 50
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "popupCell", for: indexPath) as? popupCell
        cell!.label.text = Array[indexPath.row]
        return cell!
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        selectedStr = Array[indexPath.row]
    }
    
    @IBAction func selectBtnAction(_ sender: UIButton) {
        
        //self.view.removeFromSuperview()
        if self.delegate != nil && selectedStr != nil {
            self.delegate?.sendDataToFirstViewController(selectedData: selectedStr ?? "")
                    dismiss(animated: true, completion: nil)
                }
    }
    
    
}
