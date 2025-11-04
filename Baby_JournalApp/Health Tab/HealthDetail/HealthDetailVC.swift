//
//  HealthDetailVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 09/02/21.
//

import UIKit

protocol EditWellnessVisitDelegateProtocol {
    func sendVisitDataToFirstVC(detailVisitDict: WellnessVisit)
}

class HealthDetailVC: UIViewController, UITableViewDelegate, UITableViewDataSource {
    

    @IBOutlet weak var table: UITableView!
    var wellnessDetailDict = WellnessVisit()
    var isFromInjuryVisit = false
    var delegate: EditWellnessVisitDelegateProtocol? = nil
    
    override func viewDidLoad() {
        super.viewDidLoad()
        table.separatorColor = .clear
        // Do any additional setup after loading the view.
        print("wellnessDetailDict-",wellnessDetailDict)
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 10
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {

        switch indexPath.row  {
        case 0:
            if wellnessDetailDict.wellness_newVisit_FollowUpVisitDate != "" {
                return 230
            }
            return 90
        case 1:
            
            return 50
        case 2:
            
            if wellnessDetailDict.wellness_visitInfo_Age_Months == "" {
                return 0
            }
            
        case 3:
            
            if wellnessDetailDict.wellness_visitInfo_Temperature == "" {
                return 0
            }
            
//        case 4:
//
//            if wellnessDetailDict.wellness_visitInfo_Weight == "" {
//                return 0
//            }

        case 5:
            
            if wellnessDetailDict.wellness_visitInfo_HR == "" {
                return 0
            }

        case 6:
            
            if wellnessDetailDict.wellness_visitInfo_RR == "" {
                return 0
            }

        case 7:
            if wellnessDetailDict.wellness_visitInfo_PO == "" {
                return 0
            }

        case 8:
            if wellnessDetailDict.wellness_VisitInfo_BP == "" {
                return 0
            }

        case 9:
            if wellnessDetailDict.wellness_newVisit_Notes == "" {
                return 0
            }
            return 101
        default:
            break
        }
        
        return 50
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "DetailCell1")

        if indexPath.row == 0 {
            let cell1 = tableView.dequeueReusableCell(withIdentifier: "DetailCell1", for: indexPath) as! DetailCell1
            
            if wellnessDetailDict.wellness_newVisit_FollowUpVisitDate != ""  {
                cell1.follow_datefld.isHidden = false
                let followupDate = "Follow-up Visit: \(String(describing: wellnessDetailDict.wellness_newVisit_FollowUpVisitDate!))"
                cell1.follow_datefld.setTitle(followupDate, for: .normal)
            }else{
                cell1.follow_datefld.isHidden = true
            }
            
            cell1.pediatrician_name.text = wellnessDetailDict.wellness_newVisit_PediatricianName
            let visitDate = "Visited on: \(String(describing: wellnessDetailDict.wellness_newVisit_Date!)) \(String(describing: wellnessDetailDict.wellness_visitInfo_time!))"
            cell1.datetxt_field.text = visitDate
            
            if let imagePath = wellnessDetailDict.wellness_newVisit_Image{
                cell1.baby_image.kf.setImage(with: URL(string: imagePath))
                print("imagePath-",imagePath)
            }
            
            return cell1

        }
        else if indexPath.row == 1 {
            let cell2 = tableView.dequeueReusableCell(withIdentifier: "DetailCell2", for: indexPath) as! DetailCell2
            cell2.reasonvisit_fld.text = wellnessDetailDict.wellness_newVisit_ReasonForVisit
            
            return cell2

        }
        else if indexPath.row > 1 && indexPath.row < 9 {
            let cell3 = tableView.dequeueReusableCell(withIdentifier: "WeightDetail", for: indexPath) as! WeightDetail
            
            switch indexPath.row  {
            case 2:
                cell3.lblName.text = "Age"
                cell3.lblDetail.text = wellnessDetailDict.wellness_visitInfo_Age_Months ?? "0" + "Month"
            case 3:
                cell3.lblName.text = "Temperature"
                cell3.lblDetail.text = wellnessDetailDict.wellness_visitInfo_Temperature
            case 4:
                cell3.lblName.text = "Weight"
                //print("wellness_VisitInfo_weight_lbs-",wellnessDetailDict.wellness_VisitInfo_weight_lbs)
                if wellnessDetailDict.isWeight_kg {
                    //OtherVisitModel.visitInfo_weight_kg = Float(FeedingType7!)
                    cell3.lblDetail.text = "\(wellnessDetailDict.wellness_VisitInfo_weight_kg) kgs"
                }else{
                    //OtherVisitModel.visitInfo_weight_lbs = Float(FeedingType7!)
                    cell3.lblDetail.text = "\(wellnessDetailDict.wellness_VisitInfo_weight_lbs) lbs"
                }
                //cell3.lblDetail.text = "\(wellnessDetailDict.wellness_VisitInfo_weight_lbs)"
            case 5:
                cell3.lblName.text = "HR"
                cell3.lblDetail.text = wellnessDetailDict.wellness_visitInfo_HR
            case 6:
                cell3.lblName.text = "RR"
                cell3.lblDetail.text = wellnessDetailDict.wellness_visitInfo_RR
            case 7:
                cell3.lblName.text = "PO"
                cell3.lblDetail.text = wellnessDetailDict.wellness_visitInfo_PO
            case 8:
                cell3.lblName.text = "BP"
                cell3.lblDetail.text = wellnessDetailDict.wellness_VisitInfo_BP
            default:
                break
            }
            
            return cell3

        }
//        else if indexPath.row == 3 {
//            let cell4 = tableView.dequeueReusableCell(withIdentifier: "HeightDetail", for: indexPath) as! HeightDetail
//
//            return cell4
//
//        }
//        else if indexPath.row == 4 {
//            let cell3 = tableView.dequeueReusableCell(withIdentifier: "HeadDetail", for: indexPath) as! HeadDetail
//
//            return cell3
//
//        }
        else if indexPath.row == 9 {
            let cell4 = tableView.dequeueReusableCell(withIdentifier: "NotesDetail", for: indexPath) as! NotesDetail
            cell4.text_Note.text = wellnessDetailDict.wellness_newVisit_Notes
            return cell4

        }

      return cell!
        
    }


    @IBAction func back_action(_ sender: Any) {
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

        let VC = storyBoard.instantiateViewController(withIdentifier: "HealthCellVC") as! HealthCellVC
     self.navigationController?.popViewController (animated: true)
    }
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */
    @IBAction func buttonEditVisitPressed(_ sender: Any) {
        
//        let event_id = arrEvent[sender.tag].event_id
//        let index = sender.tag
        
        let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

        let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                        
        {
            (alert: UIAlertAction!) -> Void in
            let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this data?", preferredStyle: .alert)
            alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
            alertmessage.addAction(UIAlertAction(title: "Delete", style: .destructive, handler: {
                
                (alert: UIAlertAction!) -> Void in
                print("Delete Event")

                let Model = Wellness_VisitViewModel()
                Model.wellness_id = self.wellnessDetailDict.wellness_id
                
                Model.deleteWellnessInfo()
                self.showSnackBarAlert(messageStr: "DATA DELETED SUCCESSFULLY")
                self.navigationController?.popViewController(animated: true)
                
            }))

            self.present(alertmessage, animated: true, completion: nil)
            
            

        })
        saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")
       let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
        {
            (alert: UIAlertAction!) -> Void in
            print("Edit")
            
            if self.delegate != nil {
                self.navigationController?.popViewController(animated: false)
                self.delegate?.sendVisitDataToFirstVC(detailVisitDict: self.wellnessDetailDict)
            }
//            self.isEditEvent = true
//            self.addEvent(self.addnewevent!)
//            self.setEditEvetLayout(index: index)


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
}
