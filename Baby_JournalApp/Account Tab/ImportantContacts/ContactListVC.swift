//
//  ContactListVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 12/02/21.
//

import UIKit

class ContactListVC: UIViewController {
   var arraytitle = ["Type","Name", "Address", "Phone number"]
    var array = ["Relative","Jennifer Grey", "2953 Heavner Court, Garden City, New York - 11530", "516-661-3509"]

    @IBOutlet weak var save: UIButton!
    @IBOutlet var blurView: UIButton!
    @IBOutlet weak var table1: UITableView!
    @IBOutlet weak var table: UITableView!
    
    @IBOutlet var bottomView: UIView!
    var arrContact = [Contacts]()
    var isEditContact = false
    @IBOutlet weak var editContactLable: UILabel!
    var EditIndexValue = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        bottomView.isHidden = true
        blurView.isHidden = true
        // Do any additional setup after loading the view.
        table.estimatedRowHeight = 151
        table.rowHeight = UITableView.automaticDimension
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.tabBarController?.tabBar.isHidden = true
        getContactData()
    }
    
    func getContactData() {
        
        self.arrContact = DatabaseHelper.shareInstance.getContactsData()
        self.arrContact = arrContact.sorted(by: { $0.contact_id > $1.contact_id })
        if arrContact.count == 0 {
//            let VC = self.storyboard?.instantiateViewController(withIdentifier: "Event_EmptyVC") as! Event_EmptyVC
//            self.navigationController?.pushViewController(VC, animated: false)
            table.reloadData()
        }
        else{
            table.reloadData()
        }
        
    }
    
    @IBAction func save(_ sender: Any) {
//        bottomView.isHidden = true
//        blurView.isHidden = true
//        self.tabBarController?.tabBar.isHidden = false
        
        if isEditContact{
            self.EditContact()
        
        }else{
            self.createContact()
        }
        

    }
    
    func createContact() {
        let indexpathForPass = NSIndexPath(row: 0, section: 0)
        let passCell =  table1.cellForRow(at: indexpathForPass as IndexPath)! as! AddContactCell

        
        guard let contactType = passCell.contactInfoField.text, contactType.trimmingCharacters(in: .whitespaces).count > 0  else{
            self.showSnackBarAlert(messageStr: "Please enter contact Type")
            return
        }
        
        let indexpathForPass1 = NSIndexPath(row: 1, section: 0)
        let passCell1 =  table1.cellForRow(at: indexpathForPass1 as IndexPath)! as! AddContactCell
        
//        guard let contactName = passCell1.contactInfoField.text, contactName.trimmingCharacters(in: .whitespaces).count > 0 else {
//            self.showSnackBarAlert(messageStr: "Please enter contact Name")
//            return
//        }
        
        let indexpathForDateCell = NSIndexPath(row: 2, section: 0)
        let DateCell =  table1.cellForRow(at: indexpathForDateCell as IndexPath)! as! AddContactCell
        
//        guard let contactAddress = DateCell.contactInfoField.text, contactAddress.trimmingCharacters(in: .whitespaces).count > 0 else {
//            self.showSnackBarAlert(messageStr: "Please enter contact Address")
//            return
//        }
        
        let indexpathForTimeCell = NSIndexPath(row: 3, section: 0)
        let TimeCell =  table1.cellForRow(at: indexpathForTimeCell as IndexPath)! as! AddContactCell
        
        guard let contactPhone = TimeCell.contactInfoField.text, contactPhone.trimmingCharacters(in: .whitespaces).count > 0 else {
            self.showSnackBarAlert(messageStr: "Please enter contact phone number")
            return
        }
        
        let ContactModel = ContactViewModel()
        ContactModel.contact_type = contactType
        ContactModel.contact_name = passCell1.contactInfoField.text
        ContactModel.contact_address = DateCell.contactInfoField.text
        ContactModel.contact_phone = contactPhone
        ContactModel.baby_id = 101
        ContactModel.contact_id = Int64(Date().timeIntervalSince1970)
        
        ContactModel.CreateContacts()
        
        self.showSnackBarAlert(messageStr: "CONTACT CREATED SUCCESSFULLY")
       // passCell.imagebtn.isHidden = false
        bottomView.isHidden = true
        blurView.isHidden = true
        //self.tabBarController?.tabBar.isHidden = false
        getContactData()
        
    }
    
    func EditContact() {
        
        let indexpathForPass = NSIndexPath(row: 0, section: 0)
        let passCell =  table1.cellForRow(at: indexpathForPass as IndexPath)! as! AddContactCell

        
        guard let contactType = passCell.contactInfoField.text, contactType.trimmingCharacters(in: .whitespaces).count > 0  else{
            self.showSnackBarAlert(messageStr: "Please enter contact Type")
            return
        }
        
        let indexpathForPass1 = NSIndexPath(row: 1, section: 0)
        let passCell1 =  table1.cellForRow(at: indexpathForPass1 as IndexPath)! as! AddContactCell
        
//        guard let contactName = passCell1.contactInfoField.text, contactName.trimmingCharacters(in: .whitespaces).count > 0 else {
//            self.showSnackBarAlert(messageStr: "Please enter contact Name")
//            return
//        }
        
        let indexpathForDateCell = NSIndexPath(row: 2, section: 0)
        let DateCell =  table1.cellForRow(at: indexpathForDateCell as IndexPath)! as! AddContactCell
        
//        guard let contactAddress = DateCell.contactInfoField.text, contactAddress.trimmingCharacters(in: .whitespaces).count > 0 else {
//            self.showSnackBarAlert(messageStr: "Please enter contact Address")
//            return
//        }
        
        let indexpathForTimeCell = NSIndexPath(row: 3, section: 0)
        let TimeCell =  table1.cellForRow(at: indexpathForTimeCell as IndexPath)! as! AddContactCell
        
        guard let contactPhone = TimeCell.contactInfoField.text, contactPhone.trimmingCharacters(in: .whitespaces).count > 0 else {
            self.showSnackBarAlert(messageStr: "Please enter contact phone number")
            return
        }
        
        let ContactModel = ContactViewModel()
        ContactModel.contact_type = contactType
        ContactModel.contact_name = passCell1.contactInfoField.text
        ContactModel.contact_address = DateCell.contactInfoField.text
        ContactModel.contact_phone = contactPhone
        
        let ContactData = arrContact[EditIndexValue]
        ContactModel.baby_id = ContactData.baby_id
        ContactModel.contact_id = ContactData.contact_id
        
        ContactModel.editContactsInfo()
        
        self.showSnackBarAlert(messageStr: "CONTACT UPDATed SUCCESSFULLY")
        isEditContact = false
       // passCell.imagebtn.isHidden = false
        bottomView.isHidden = true
        blurView.isHidden = true
        //self.tabBarController?.tabBar.isHidden = false
        getContactData()
        
    }
    
    @IBAction func back_Action(_ sender: Any) {
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

        let VC = storyBoard.instantiateViewController(withIdentifier: "AccountVC") as! AccountVC
        self.navigationController?.popViewController(animated: true)

    }
    
    @IBAction func add_Contact(_ sender: Any) {
        
        if isEditContact {
            editContactLable.text = "Edit Contact"
            
        }else{
            editContactLable.text = "New Contact  "

            table1.reloadData()
            
        }
        
        bottomView.isHidden = false
        blurView.isHidden = false
        //self.tabBarController?.tabBar.isHidden = true


    }
    
    @IBAction func cross(_ sender: Any) {
        
        self.isEditContact = false
        bottomView.isHidden = true
        blurView.isHidden = true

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
extension ContactListVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == table {
            return arrContact.count
        }
        else if tableView == table1 {
            return 4
        }
        return Int(CGFloat())
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if tableView == table {
            let cell1  = tableView.dequeueReusableCell(withIdentifier: "listCell1", for: indexPath) as! listCell1
            let Dict = arrContact[indexPath.row]
            cell1.contact_name.text = Dict.contact_name
            cell1.contact_address.text = Dict.contact_address
            if cell1.contact_name.text == "" {
                cell1.nameHeight.constant = 0
            }else{
                cell1.nameHeight.constant = 23
            }
            if cell1.contact_address.text == ""{
                cell1.addressHeight.constant = 0
            }else{
                cell1.addressHeight.constant = 41
            }
            cell1.contact_type.setTitle(Dict.contact_type, for: .normal)
           // cell1.contact_phone.setTitle(Dict.contact_phone, for: .normal)
            cell1.contact_phoneLable.text = Dict.contact_phone
            cell1.contact_phone.tag = indexPath.row
            cell1.contact_phone.addTarget(self, action: #selector(CallContactPressed), for: .touchUpInside)
            
            cell1.editContactBtn.tag = indexPath.row
            cell1.editContactBtn.addTarget(self, action: #selector(buttonEditContactPressed), for: .touchUpInside)
            
            return cell1
        }
        else if tableView  == table1 {
            let cell2  = tableView.dequeueReusableCell(withIdentifier: "AddContactCell", for: indexPath) as! AddContactCell
            cell2.title.text = arraytitle[indexPath.row]
            cell2.contactInfoField.text = ""
            if indexPath.row == 3 {
                cell2.contactInfoField.keyboardType = .numberPad
            }

            return cell2

        }
        return UITableViewCell()
    }
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        if tableView == table {
            return UITableView.automaticDimension
        }
        else
        if tableView == table1 {
            
            return 68
            
        }
        return CGFloat()
        
    }
    @objc func CallContactPressed(sender:UIButton){
        let Dict = arrContact[sender.tag]
        print(Dict)
        if let url = NSURL(string: "tel://\(Dict.contact_phone!)"), UIApplication.shared.canOpenURL(url as URL) {
            UIApplication.shared.open(url as URL)
        }
    }
    
    @objc func buttonEditContactPressed(sender:UIButton){
        
        //event_id:Int64,index:Int) arrEvent[indexPath.row].event_Date
        let contact_id = arrContact[sender.tag].contact_id
        let index = sender.tag
        
        let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

        let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                        
        {
            (alert: UIAlertAction!) -> Void in
            let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this event?", preferredStyle: .alert)
            alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
            alertmessage.addAction(UIAlertAction(title: "Delete", style: .destructive, handler: {
                
                (alert: UIAlertAction!) -> Void in
                print("Delete Event")
                let ContactModel = ContactViewModel()
                ContactModel.contact_id =  contact_id
                
                ContactModel.deleteContacts()
                self.showSnackBarAlert(messageStr: "EVENT DELETED SUCCESSFULLY")
                self.getContactData()
                
            }))

            self.present(alertmessage, animated: true, completion: nil)
            
            

        })
        saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")
       let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
        {
            (alert: UIAlertAction!) -> Void in
            print("Edit")
            
            self.isEditContact = true
            self.add_Contact(self)
            self.setEditContactLayout(index: index)


        })
        deleteAction.setValue(UIColor.black, forKey: "titleTextColor")


        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler:
        {
            (alert: UIAlertAction!) -> Void in
            print("Cancelled")
        })
        cancelAction.setValue(UIColor.black, forKey: "titleTextColor")

        optionMenu.addAction(deleteAction)
        optionMenu.addAction(saveAction)
        optionMenu.addAction(cancelAction)
        
        self.present(optionMenu, animated: true, completion: nil)


    }
    
    func setEditContactLayout(index: Int)  {
        
        EditIndexValue = index
        let ContactData = arrContact[index]
        
        let indexpathForPass = NSIndexPath(row: 0, section: 0)
        let passCell =  table1.cellForRow(at: indexpathForPass as IndexPath)! as! AddContactCell
        passCell.contactInfoField.text = ContactData.contact_type
        
//        guard let contactType = passCell.contactInfoField.text, contactType.trimmingCharacters(in: .whitespaces).count > 0  else{
//            self.showSnackBarAlert(messageStr: "Please enter contact Type")
//            return
//        }
//
        let indexpathForPass1 = NSIndexPath(row: 1, section: 0)
        let passCell1 =  table1.cellForRow(at: indexpathForPass1 as IndexPath)! as! AddContactCell
        passCell1.contactInfoField.text = ContactData.contact_name
//        guard let contactName = passCell1.contactInfoField.text, contactName.trimmingCharacters(in: .whitespaces).count > 0 else {
//            self.showSnackBarAlert(messageStr: "Please enter contact Name")
//            return
//        }
        
        let indexpathForDateCell = NSIndexPath(row: 2, section: 0)
        let DateCell =  table1.cellForRow(at: indexpathForDateCell as IndexPath)! as! AddContactCell
        DateCell.contactInfoField.text = ContactData.contact_address
//        guard let contactAddress = DateCell.contactInfoField.text, contactAddress.trimmingCharacters(in: .whitespaces).count > 0 else {
//            self.showSnackBarAlert(messageStr: "Please enter contact Address")
//            return
//        }
        
        let indexpathForTimeCell = NSIndexPath(row: 3, section: 0)
        let TimeCell =  table1.cellForRow(at: indexpathForTimeCell as IndexPath)! as! AddContactCell
        TimeCell.contactInfoField.text = ContactData.contact_phone
//        guard let contactPhone = TimeCell.contactInfoField.text, contactPhone.trimmingCharacters(in: .whitespaces).count > 0 else {
//            self.showSnackBarAlert(messageStr: "Please enter contact phone number")
//            return
//        }
    
}
}
