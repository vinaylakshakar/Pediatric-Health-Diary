//
//  MedicinesVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 11/02/21.
//

import UIKit

class MedicinesVC: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var bottomtbl: UITableView!
    @IBOutlet weak var backBlur: UIButton!
    @IBOutlet weak var bottomview: UIView!
    @IBOutlet weak var table: UITableView!
    var arrMedication = [Medication]()
    var isEditMedicine = false
    @IBOutlet weak var editMedicineLable: UILabel!
    var EditIndexValue = 0
    @IBOutlet weak var empty_view: UIView!
    var isFromTimeLine = false
    var isEditFromTimeLine = false
    var EditTimeLineDict = [String:Any]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        bottomview.isHidden = true
        backBlur.isHidden = true
        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        
        if isFromTimeLine {
            showTimeLinePopup()
        }else{
            getMedicationData()
        }
    }
    
    func showTimeLinePopup()  {
        if isEditFromTimeLine {
            setEditLayoutForTimeLine(editDictionary: EditTimeLineDict as NSDictionary)
        }else{
            self.add_Medicine(self)
        }
    }
    
    func setEditLayoutForTimeLine(editDictionary:NSDictionary) {
        bottomtbl.reloadData()
        self.isEditMedicine = true
        self.add_Medicine(self)
        
        let indexpathForPass = NSIndexPath(row: 0, section: 0)
        let medicineNameCell =  bottomtbl.cellForRow(at: indexpathForPass as IndexPath)! as! btnCell1
        medicineNameCell.medicine_namefld.text = editDictionary["medication_Name"] as? String
        
//        guard let medicineName = medicineNameCell.medicine_namefld.text, medicineName.trimmingCharacters(in: .whitespaces).count > 0 else {
//            self.showSnackBarAlert(messageStr: "Please enter Medicine Name")
//            return
//        }
        
        let indexpathForDosagePass = NSIndexPath(row: 1, section: 0)
        let DosageCell =  bottomtbl.cellForRow(at: indexpathForDosagePass as IndexPath)! as! btnCell2
        DosageCell.dose_fld.text = editDictionary["medication_Dosage"] as? String
        
//        guard let dosage = DosageCell.dose_fld.text, dosage.trimmingCharacters(in: .whitespaces).count > 0 else {
//            self.showSnackBarAlert(messageStr: "Please enter dosage")
//            return
//        }
        
        
        let indexpathForDateCell = NSIndexPath(row: 2, section: 0)
        let DateCell =  bottomtbl.cellForRow(at: indexpathForDateCell as IndexPath)! as! DateCell
        DateCell.datefld.text = editDictionary["medication_Date"] as? String
        
//        guard let SelectedDate = DateCell.datefld.text, SelectedDate.trimmingCharacters(in: .whitespaces).count > 0 else {
//            self.showSnackBarAlert(messageStr: "Please select Medicine Date")
//            return
//        }
        
        let indexpathForTimeCell = NSIndexPath(row: 3, section: 0)
        let TimeCell =  bottomtbl.cellForRow(at: indexpathForTimeCell as IndexPath)! as! TimeCell
        TimeCell.time_fld.text = editDictionary["medication_Time"] as? String
        
//        guard let SelectedTime = TimeCell.time_fld.text, SelectedTime.trimmingCharacters(in: .whitespaces).count > 0 else {
//            self.showSnackBarAlert(messageStr: "Please select Medicine Time")
//            return
//        }
        
        let indexpathForNoteCell = NSIndexPath(row: 4, section: 0)
        let NoteCell =  bottomtbl.cellForRow(at: indexpathForNoteCell as IndexPath)! as! btnCell5
        NoteCell.notetxt_fld.text = editDictionary["medication_Note"] as? String
    }
    
    func getMedicationData()  {
        self.arrMedication = DatabaseHelper.shareInstance.getMedicineData()
        table.reloadData()
        
        if arrMedication.count == 0 {
            print("error")
            self.empty_view.isHidden = false
        }else{
            self.empty_view.isHidden = true
        }
        print("self.arrMedication-",self.arrMedication)
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == table {
            return arrMedication.count

        }
        else if tableView == bottomtbl {
          return 6
        }
        return Int(CGFloat())
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if tableView == table {
           return 100
        }
        else if tableView == bottomtbl{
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
        }
        return CGFloat()
    }

    @IBAction func save(_ sender: Any) {
        
        if isEditMedicine {
            EditMedicine()
        }else{
            CreateMedicine()
        }
       
    }
    
    
    func CreateMedicine() {
        
        let indexpathForPass = NSIndexPath(row: 0, section: 0)
        let medicineNameCell =  bottomtbl.cellForRow(at: indexpathForPass as IndexPath)! as! btnCell1
        
        guard let medicineName = medicineNameCell.medicine_namefld.text, medicineName.trimmingCharacters(in: .whitespaces).count > 0 else {
            self.showSnackBarAlert(messageStr: "Please enter Medicine Name")
            return
        }
        
        let indexpathForDosagePass = NSIndexPath(row: 1, section: 0)
        let DosageCell =  bottomtbl.cellForRow(at: indexpathForDosagePass as IndexPath)! as! btnCell2
        
        guard let dosage = DosageCell.dose_fld.text, dosage.trimmingCharacters(in: .whitespaces).count > 0 else {
            self.showSnackBarAlert(messageStr: "Please enter dosage")
            return
        }
        
        
        let indexpathForDateCell = NSIndexPath(row: 2, section: 0)
        let DateCell =  bottomtbl.cellForRow(at: indexpathForDateCell as IndexPath)! as! DateCell
        
        guard let SelectedDate = DateCell.datefld.text, SelectedDate.trimmingCharacters(in: .whitespaces).count > 0 else {
            self.showSnackBarAlert(messageStr: "Please select Medicine Date")
            return
        }
        
        let indexpathForTimeCell = NSIndexPath(row: 3, section: 0)
        let TimeCell =  bottomtbl.cellForRow(at: indexpathForTimeCell as IndexPath)! as! TimeCell
        
        guard let SelectedTime = TimeCell.time_fld.text, SelectedTime.trimmingCharacters(in: .whitespaces).count > 0 else {
            self.showSnackBarAlert(messageStr: "Please select Medicine Time")
            return
        }
        
        let indexpathForNoteCell = NSIndexPath(row: 4, section: 0)
        let NoteCell =  bottomtbl.cellForRow(at: indexpathForNoteCell as IndexPath)! as! btnCell5
        
        let model = MedicationViewModel()
        model.medication_Name = medicineName
        model.medication_Dosage = dosage
        model.medication_Date = SelectedDate
        model.medication_Time = SelectedTime
        model.medication_Note = NoteCell.notetxt_fld.text
        model.baby_id = _APP_MANAGER.selectedBabyid
        model.medication_Id = Int64(Date().timeIntervalSince1970)
        model.CreateMedicine()
        self.showSnackBarAlert(messageStr: "DATA SAVED SUCCESSFULLY")
        
        bottomview.isHidden = true
        backBlur.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
        getMedicationData()
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
    }
    
    func EditMedicine() {
        
       
        let indexpathForPass = NSIndexPath(row: 0, section: 0)
        let medicineNameCell =  bottomtbl.cellForRow(at: indexpathForPass as IndexPath)! as! btnCell1
        
        guard let medicineName = medicineNameCell.medicine_namefld.text, medicineName.trimmingCharacters(in: .whitespaces).count > 0 else {
            self.showSnackBarAlert(messageStr: "Please enter Medicine Name")
            return
        }
        
        let indexpathForDosagePass = NSIndexPath(row: 1, section: 0)
        let DosageCell =  bottomtbl.cellForRow(at: indexpathForDosagePass as IndexPath)! as! btnCell2
        
        guard let dosage = DosageCell.dose_fld.text, dosage.trimmingCharacters(in: .whitespaces).count > 0 else {
            self.showSnackBarAlert(messageStr: "Please enter dosage")
            return
        }
        
        
        let indexpathForDateCell = NSIndexPath(row: 2, section: 0)
        let DateCell =  bottomtbl.cellForRow(at: indexpathForDateCell as IndexPath)! as! DateCell
        
        guard let SelectedDate = DateCell.datefld.text, SelectedDate.trimmingCharacters(in: .whitespaces).count > 0 else {
            self.showSnackBarAlert(messageStr: "Please select Medicine Date")
            return
        }
        
        let indexpathForTimeCell = NSIndexPath(row: 3, section: 0)
        let TimeCell =  bottomtbl.cellForRow(at: indexpathForTimeCell as IndexPath)! as! TimeCell
        
        guard let SelectedTime = TimeCell.time_fld.text, SelectedTime.trimmingCharacters(in: .whitespaces).count > 0 else {
            self.showSnackBarAlert(messageStr: "Please select Medicine Time")
            return
        }
        
        let indexpathForNoteCell = NSIndexPath(row: 4, section: 0)
        let NoteCell =  bottomtbl.cellForRow(at: indexpathForNoteCell as IndexPath)! as! btnCell5
        
        let model = MedicationViewModel()
        model.medication_Name = medicineName
        model.medication_Dosage = dosage
        model.medication_Date = SelectedDate
        model.medication_Time = SelectedTime
        model.medication_Note = NoteCell.notetxt_fld.text
        
        if isFromTimeLine {
            let babyid = EditTimeLineDict["baby_id"] as? Int64
            let visitInfo_id = EditTimeLineDict["medication_Id"] as? Int64
            model.baby_id = babyid
            model.medication_Id = visitInfo_id
        }else{
            let MedicationData = arrMedication[EditIndexValue]
            model.baby_id = MedicationData.baby_id
            model.medication_Id = MedicationData.medication_Id
        }
        
        model.editMedicineInfo()
        self.showSnackBarAlert(messageStr: "DATA UPDATED SUCCESSFULLY")
        isEditMedicine = false
        
        bottomview.isHidden = true
        backBlur.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
        getMedicationData()
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
    }
    
    @IBAction func back_View(_ sender: Any) {
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

        let VC = storyBoard.instantiateViewController(withIdentifier: "HealthVC") as! HealthVC
        self.navigationController?.popViewController(animated: true)
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if tableView == table {
                let cell = tableView.dequeueReusableCell(withIdentifier: "MedicineCell1", for: indexPath) as! MedicineCell1
            cell.medname.text = arrMedication[indexPath.row].medication_Name
            cell.dosage.text = arrMedication[indexPath.row].medication_Dosage
            let dosageDate = "\(String(describing: arrMedication[indexPath.row].medication_Date!)), \(String(describing: arrMedication[indexPath.row].medication_Time!))"
            cell.nextdosageTime.setTitle(dosageDate, for: .normal)
            cell.nextdosageTime.isUserInteractionEnabled = false
            cell.dotBtn.tag = indexPath.row
            cell.dotBtn.addTarget(self, action: #selector(ActionSheet),for: .touchUpInside )
                return cell

       }
        else if tableView == bottomtbl {
            
            if indexPath.row == 0 {
                
                let cell = tableView.dequeueReusableCell(withIdentifier: "btnCell1", for: indexPath) as! btnCell1
                cell.medicine_namefld.text = ""
                
                return cell

            }
            else if indexPath.row == 1 {
                let cell1 = tableView.dequeueReusableCell(withIdentifier: "btnCell2", for: indexPath) as! btnCell2
                cell1.dose_fld.text = ""
                
                return cell1

            }
            else if indexPath.row == 2 {
                let cell2 = tableView.dequeueReusableCell(withIdentifier: "DateCell", for: indexPath) as! DateCell
                //cell2.datePicker.maximumDate = Date()
                let formatter = DateFormatter()
                formatter.dateStyle = .medium
                formatter.timeStyle = .none
                formatter.dateFormat = "MMMM dd, yyyy"
                //datefld.text = formatter.string(from: sender.date)
                cell2.datefld.text = formatter.string(from: NSDate() as Date)
                return cell2

            }
            else if indexPath.row == 3 {
                
                let cell3 = tableView.dequeueReusableCell(withIdentifier: "TimeCell", for: indexPath) as! TimeCell
                let Timeformatter = DateFormatter()
                Timeformatter.dateFormat = "hh:mm a"
                cell3.time_fld.text = Timeformatter.string(from: NSDate() as Date)
                //cell3.time_fld.text = ""
                return cell3

            }
            else if indexPath.row == 4 {
                
                let cell4 = tableView.dequeueReusableCell(withIdentifier: "btnCell5", for: indexPath) as! btnCell5
                cell4.notetxt_fld.text = ""
                return cell4

            }


        }
        return UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
    }
    
//    @IBAction func save_Action(_ sender: Any) {
//
//    }
    
    @objc func ActionSheet(sender:UIButton) {
        
        let medication_Id = arrMedication[sender.tag].medication_Id
        let index = sender.tag
        
        let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

        let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                        
        {
            (alert: UIAlertAction!) -> Void in
            let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this data?", preferredStyle: .alert)
            alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
            alertmessage.addAction(UIAlertAction(title: "Delete", style: .destructive, handler: {
                
                (alert: UIAlertAction!) -> Void in
                print("Delete Event")
                let model = MedicationViewModel()
                model.medication_Id =  medication_Id
                
                model.deleteMedicine()
                self.showSnackBarAlert(messageStr: "DATA DELETED SUCCESSFULLY")
                self.getMedicationData()
                
            }))

            self.present(alertmessage, animated: true, completion: nil)
            print("Delete")
            

        })
        saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")

        let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
        {
            (alert: UIAlertAction!) -> Void in
            print("Edit")

            
            self.isEditMedicine = true
            self.add_Medicine(self)
            self.setEditMedicineLayout(index: index)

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
    
    
    func setEditMedicineLayout(index: Int)  {
        
        EditIndexValue = index
        let MedicatioeData = arrMedication[index]
        
        let indexpathForPass = NSIndexPath(row: 0, section: 0)
        let medicineNameCell =  bottomtbl.cellForRow(at: indexpathForPass as IndexPath)! as! btnCell1
        medicineNameCell.medicine_namefld.text = MedicatioeData.medication_Name
        
//        guard let medicineName = medicineNameCell.medicine_namefld.text, medicineName.trimmingCharacters(in: .whitespaces).count > 0 else {
//            self.showSnackBarAlert(messageStr: "Please enter Medicine Name")
//            return
//        }
        
        let indexpathForDosagePass = NSIndexPath(row: 1, section: 0)
        let DosageCell =  bottomtbl.cellForRow(at: indexpathForDosagePass as IndexPath)! as! btnCell2
        DosageCell.dose_fld.text = MedicatioeData.medication_Dosage
        
//        guard let dosage = DosageCell.dose_fld.text, dosage.trimmingCharacters(in: .whitespaces).count > 0 else {
//            self.showSnackBarAlert(messageStr: "Please enter dosage")
//            return
//        }
        
        
        let indexpathForDateCell = NSIndexPath(row: 2, section: 0)
        let DateCell =  bottomtbl.cellForRow(at: indexpathForDateCell as IndexPath)! as! DateCell
        DateCell.datefld.text = MedicatioeData.medication_Date
        
//        guard let SelectedDate = DateCell.datefld.text, SelectedDate.trimmingCharacters(in: .whitespaces).count > 0 else {
//            self.showSnackBarAlert(messageStr: "Please select Medicine Date")
//            return
//        }
        
        let indexpathForTimeCell = NSIndexPath(row: 3, section: 0)
        let TimeCell =  bottomtbl.cellForRow(at: indexpathForTimeCell as IndexPath)! as! TimeCell
        TimeCell.time_fld.text = MedicatioeData.medication_Time
        
//        guard let SelectedTime = TimeCell.time_fld.text, SelectedTime.trimmingCharacters(in: .whitespaces).count > 0 else {
//            self.showSnackBarAlert(messageStr: "Please select Medicine Time")
//            return
//        }
        
        let indexpathForNoteCell = NSIndexPath(row: 4, section: 0)
        let NoteCell =  bottomtbl.cellForRow(at: indexpathForNoteCell as IndexPath)! as! btnCell5
        NoteCell.notetxt_fld.text = MedicatioeData.medication_Note
    }
    
    @IBAction func cross_Action(_ sender: Any) {
        if arrMedication.count == 0 {

        isEditMedicine = false
        backBlur.isHidden = true
        bottomview.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
            self.empty_view.isHidden = false
        }
        else {
            isEditMedicine = false
            backBlur.isHidden = true
            bottomview.isHidden = true
            self.tabBarController?.tabBar.isHidden = false
            self.empty_view.isHidden = true

        }
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }

    }
    
    @IBAction func add_Medicine(_ sender: Any) {
        
        if isEditMedicine {
            editMedicineLable.text = "Edit Medication  "
            
        }else{
            editMedicineLable.text = "Medication "

            bottomtbl.reloadData()
            
        }
        
        self.empty_view.isHidden = true
        bottomview.isHidden = false
        backBlur.isHidden = false
        self.tabBarController?.tabBar.isHidden = true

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
