//
//  AddRecordVC.swift
//  Baby_JournalApp
//
//  Created on 16/03/21.
//

import UIKit

class AddRecordVC: UIViewController, UITableViewDelegate, UITableViewDataSource, PassdataDelegate {

    
    @IBOutlet weak var table: UITableView!
    var babyNumberCount = 1
    var babyProfileArray = [[String:Any]]()
    @IBOutlet weak var tableHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var backBtn: UIButton!
    var isFromSettingVC = false
    @IBOutlet weak var continueView: UIView!
    var arrSignIn = [SignIn]()
    var selectDate: NSDate!
    var isNewBabyAdded = false
    var rowIndexValue = Int()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        

        if isFromSettingVC {
            self.backBtn.isHidden = false
           // self.continueView.isHidden = true
        }
        // Do any additional setup after loading the view.
        self.arrSignIn = DatabaseHelper.shareInstance.getLoginData()
        print("self.arrSignIn",self.arrSignIn[0])
        self.updateTableViewConstraints()
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 547
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return babyNumberCount
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "recordCell", for: indexPath)
        as! recordCell
        
        if babyNumberCount == 1 {
            cell.addBabyView.isHidden = false
            cell.removeBabyView.isHidden = true
            cell.stackBtnView.isHidden = true
            cell.addBabyBtn.addTarget(self, action: #selector(addBabyClicked(sender:)), for: .touchUpInside)
            let formatter = DateFormatter()
            formatter.dateFormat = "MMMM dd, yyyy"
            cell.datefield.text = formatter.string(from: NSDate() as Date)
            let Timeformatter = DateFormatter()
            Timeformatter.dateFormat = "hh:mm a"
            cell.timeField.text = Timeformatter.string(from: NSDate() as Date)
            
        }else{
            if indexPath.row+1 == babyNumberCount {
                
                if isNewBabyAdded {
                    cell.babyNameField.text = ""
                    cell.babyBoyBtn.isSelected = false
                    cell.babyGirlBtn.isSelected = false
                    cell.babyBoyBtn.BorderWith(Width: 1, color: UIColor(red: 0.94, green: 0.94, blue: 0.94, alpha: 1.00))
                    cell.babyGirlBtn.BorderWith(Width: 1, color: UIColor(red: 0.94, green: 0.94, blue: 0.94, alpha: 1.00))
                    let formatter = DateFormatter()
                    formatter.dateFormat = "MMMM dd, yyyy"
                    cell.datefield.text = formatter.string(from: NSDate() as Date)
                    //cell.datefield.text = ""
                    let Timeformatter = DateFormatter()
                    Timeformatter.dateFormat = "hh:mm a"
                    cell.timeField.text = Timeformatter.string(from: NSDate() as Date)
                    //cell.timeField.text = ""
                    cell.birthModeField.text = ""
                    cell.bornHospitalField.text = ""
                    isNewBabyAdded = false
                }
                
                cell.addBabyView.isHidden = true
                cell.removeBabyView.isHidden = true
                cell.stackBtnView.isHidden = false
                cell.addBabyStackBtn.addTarget(self, action: #selector(addBabyClicked(sender:)), for: .touchUpInside)
                cell.removeBabyStackBtn.tag = indexPath.row
                cell.removeBabyStackBtn.addTarget(self, action: #selector(removeBabyClicked(sender:)), for: .touchUpInside)
            }else{
                cell.addBabyView.isHidden = true
                cell.removeBabyView.isHidden = false
                cell.stackBtnView.isHidden = true
                cell.removeBabyBtn.tag = indexPath.row
                cell.removeBabyBtn.addTarget(self, action: #selector(removeBabyClicked(sender:)), for: .touchUpInside)
            }
        }
        cell.searchLocation_Btn.tag = indexPath.row
        cell.searchLocation_Btn.addTarget(self, action: #selector(openSearchLocationView), for: .touchUpInside)

        cell.babyBoyBtn.tag = indexPath.row
        cell.babyGirlBtn.tag = indexPath.row
        cell.babyBoyBtn.addTarget(self, action: #selector(selectBabySex(sender:)), for: .touchUpInside)
        cell.babyGirlBtn.addTarget(self, action: #selector(selectBabySex(sender:)), for: .touchUpInside)
        
        return cell
    }

    @objc func openSearchLocationView(sender:UIButton) {
        rowIndexValue = sender.tag
        print("SearchLocationVC")
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "SearchLocationVC") as! SearchLocationVC
        myView.delegate = self
        //self.navigationController?.pushViewController(myView, animated: true)
        self.present(myView, animated: true, completion: nil)

    }
    
    func passdata(address: String) {
        let indexpathForInformationCell1 = NSIndexPath(row: rowIndexValue, section: 0)
        let passInformationCell =  table.cellForRow(at: indexpathForInformationCell1 as IndexPath)! as! recordCell
        passInformationCell.bornHospitalField.text = address
        
        print(passInformationCell.bornHospitalField.text ?? "address")
    }
    
    @IBAction func back_View(_ sender: Any) {
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

        self.navigationController?.popViewController( animated: true)

    }
    
    func updateTableViewConstraints() {
        DispatchQueue.main.async {
           
            self.tableHeightConstraint.constant = self.table.contentSize.height
            //tableHeightConstraint.constant = table.contentSize.height
            print("tableHeightConstraint.constant",self.tableHeightConstraint.constant)
        }
        
    }
    
    @objc func addBabyClicked(sender: UIButton) {
//            let buttonRow = sender.tag
//            print(buttonRow)
        isNewBabyAdded = true
        babyNumberCount = babyNumberCount + 1
        table.reloadData()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                //call any function
            
            
            let indexPath = NSIndexPath(item: self.babyNumberCount-1, section: 0)
            self.table.scrollToRow(at: indexPath as IndexPath, at: UITableView.ScrollPosition.bottom, animated: true)
            self.updateTableViewConstraints()
            }
        
    }
    
//    func clearRow()  {
//
//        let indexpathForPass = NSIndexPath(row: babyNumberCount, section: 0)
//        let passCell =  table.cellForRow(at: indexpathForPass as IndexPath)! as! recordCell
//        passCell.babyNameField.text = ""
//        passCell.babyBoyBtn.isSelected = false
//        passCell.babyGirlBtn.isSelected = false
//        passCell.datefield.text = ""
//        passCell.timeField.text = ""
//        passCell.birthModeField.text = ""
//        passCell.bornHospitalField.text = ""
//
//    }
    
    @objc func removeBabyClicked(sender: UIButton) {
//            let buttonRow = sender.tag
        print("sender.tag-",sender.tag)
        if babyNumberCount>1 {
            babyNumberCount = babyNumberCount - 1
            //table.reloadData()
            self.table.deleteRows(at: [IndexPath(row: sender.tag, section: 0)], with: .automatic)
            table.reloadData()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                    //call any function
                let indexPath = NSIndexPath(item: self.babyNumberCount-1, section: 0)
                self.table.scrollToRow(at: indexPath as IndexPath, at: UITableView.ScrollPosition.bottom, animated: true)
                self.updateTableViewConstraints()
                }
        }
        
    }
    
    @objc func selectBabySex(sender: UIButton) {
//            let buttonRow = sender.tag
//            print(buttonRow)
        let indexpathForPass = NSIndexPath(row: sender.tag, section: 0)
        let passCell =  table.cellForRow(at: indexpathForPass as IndexPath)! as! recordCell
        
        if sender == passCell.babyBoyBtn {
            if !passCell.babyBoyBtn.isSelected {
                passCell.babyBoyBtn.isSelected = true
                passCell.babyBoyBtn.BorderWith(Width: 1, color: UIColor(red: 0.00, green: 0.75, blue: 0.65, alpha: 1.00))
                passCell.babyBoyBtn.cornerRadiusV = 10
                passCell.babyGirlBtn.isSelected = false
                passCell.babyGirlBtn.BorderWith(Width: 1, color: UIColor(red: 0.94, green: 0.94, blue: 0.94, alpha: 1.00))
            }
            
        }else{
            
            if !passCell.babyGirlBtn.isSelected {
                passCell.babyGirlBtn.isSelected = true
                passCell.babyGirlBtn.BorderWith(Width: 1, color: UIColor(red: 0.00, green: 0.75, blue: 0.65, alpha: 1.00))
                passCell.babyGirlBtn.cornerRadiusV = 10
                passCell.babyBoyBtn.isSelected = false
                passCell.babyBoyBtn.BorderWith(Width: 1, color: UIColor(red: 0.94, green: 0.94, blue: 0.94, alpha: 1.00))
            }
        }
        
        
        
    }
    
    @IBAction func continueBtnAction(_ sender: Any) {
 
        babyProfileArray.removeAll()
        
        for i in 0..<babyNumberCount {
           
            let indexpathForPass = NSIndexPath(row: i, section: 0)
            let passCell =  table.cellForRow(at: indexpathForPass as IndexPath)! as! recordCell

            guard let babyName = passCell.babyNameField.text, babyName.trimmingCharacters(in: .whitespaces).count > 0 else {
                self.showSnackBarAlert(messageStr: "Please enter Baby name")
                return
            }
            
            if !passCell.babyBoyBtn.isSelected && !passCell.babyGirlBtn.isSelected {
                self.showSnackBarAlert(messageStr: "Please select baby sex")
                return
            }
            
            guard let Birthdate = passCell.datefield.text, Birthdate.trimmingCharacters(in: .whitespaces).count > 0 else {
                self.showSnackBarAlert(messageStr: "Please select Baby Birth date")
                return
            }
            
            guard let Birthtime = passCell.timeField.text, Birthtime.trimmingCharacters(in: .whitespaces).count > 0 else {
                self.showSnackBarAlert(messageStr: "Please select Baby Birth time")
                return
            }
            
            let birthMode = (passCell.birthModeField.text ?? "") as String
            let born_hospital = (passCell.bornHospitalField.text ?? "") as String
            
            
            let babyDict = ["baby_name":babyName,"sex": getBabysex(babyBoyBtn: passCell.babyBoyBtn),"birth_date":Birthdate, "birth_time":Birthtime, "birth_mode": birthMode,"born_hospital": born_hospital]
                babyProfileArray.append(babyDict)
            
            
        }
        
        let VC = self.storyboard?.instantiateViewController(withIdentifier: "babyProfile1_VC") as! babyProfile1_VC
        VC.babyProfileArray = babyProfileArray
        _APP_MANAGER.babycount = babyNumberCount
        VC.isFromSettingVC = isFromSettingVC
        self.navigationController?.pushViewController(VC,animated: true)
        
    }
    
    func getBabysex(babyBoyBtn:UIButton) -> String {
        
        if babyBoyBtn.isSelected {
            return "Boy"
        }
        
        return "Girl"
    }
}
