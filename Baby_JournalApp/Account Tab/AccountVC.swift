//
//  AccountVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 11/02/21.
//

import UIKit
import MessageUI

class AccountVC: UIViewController, UITableViewDelegate, UITableViewDataSource, MFMailComposeViewControllerDelegate {
    
    let data = [["Tinny's Profile", "Rinny's Profile", "Add another child", "Important Contacts"], ["Push notification"], ["Help and Support", "Share with friends"]]
    var arrOnboarding = [Onboarding]()

    @IBOutlet weak var table: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let nib = UINib(nibName: "HeaderCell", bundle: nil)
        table.register(nib, forHeaderFooterViewReuseIdentifier: "HeaderCell")

        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.tabBarController?.tabBar.isHidden = false
        getOnboardingData()
        
    }
    
    func getOnboardingData() {
        
        self.arrOnboarding = DatabaseHelper.shareInstance.getOnboardingData()
        if arrOnboarding.count == 0 {
            
        }
        table.reloadData()
        
    }
    
    func calcAge(birthday: String) -> (Int,Int,Int) {
        let dateFormater = DateFormatter()
        dateFormater.dateFormat = "MMMM dd, yyyy"
        let birthdayDate = dateFormater.date(from: birthday)
        let calendar: NSCalendar! = NSCalendar(calendarIdentifier: .gregorian)
        let now = Date()
        let calcAge = calendar.components([.year,.month,.day], from: birthdayDate!, to: now, options: [])
        let age = calcAge.year
        let Month = calcAge.month
        let Days = calcAge.day

        return (calcAge.year!, calcAge.month!, calcAge.day!)
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if section == 0 {
            return 0
         }
        else if section == 1 {
            return 20
        }
        else if section  == 2 {
            
            return 20
        }
        
        return CGFloat()
        
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return data.count
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.section == 0 {
            
            if indexPath.row < arrOnboarding.count {
                return 65
            }
            
            return 50
            
//            if indexPath.row == 0 {
//                return 65
//            }
//            else if indexPath.row == 1 {
//                return 65
//            }
//            else if indexPath.row ==  2 {
//                return 50
//            }
//            else if indexPath.row == 3 {
//                return 50
//            }
            
        }
        else if indexPath.section == 1 {
            if indexPath.row == 0 {
                return 50
            }
        }
        else if indexPath.section == 2 {
            if indexPath.row == 0 {
                return 50
            }
            else if indexPath.row ==  1 {
                return 50
            }
            else if indexPath.row == 2 {
                return 50
            }
        }
            
            return 65

        }
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        if section == 0 {
            return arrOnboarding.count + 2
        }
        return data[section].count

    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if indexPath.section == 0 {

            if indexPath.row < arrOnboarding.count {
                let cell = tableView.dequeueReusableCell(withIdentifier: "AccountCell", for: indexPath) as! AccountCell
                let Dict = arrOnboarding[indexPath.row]
                print("profile-",Dict)
                cell.Label1.text = Dict.baby_name! + "'s Profile"
                
                let babyBirthdate = Dict.birth_date
                cell.subTitle.text = "\(calcAge(birthday: babyBirthdate!).0) Year ,\(calcAge(birthday: babyBirthdate!).1) Month, \(calcAge(birthday: babyBirthdate!).2) Days old"
                //cell1.imageview_Event.image = getImageFromDir(imagePath!)
                if let imagePath = Dict.baby_profileImage{
                    cell.imagecell.kf.setImage(with: URL(string: imagePath))
                    print("imagePath-",imagePath)
                }
                
                cell.selectionStyle = .none
              
                return cell
            }
            
            if indexPath.row < arrOnboarding.count + 1 {
                let cell2 = tableView.dequeueReusableCell(withIdentifier: "AccountCell2", for: indexPath) as! AccountCell2
                //cell2.lblAnother.text = data[indexPath.section][indexPath.row]

                return cell2
            }
            
            if indexPath.row < arrOnboarding.count + 2 {
                let cell3 = tableView.dequeueReusableCell(withIdentifier: "AccountCell3", for: indexPath) as! AccountCell3
                //cell3.lbl.text = data[indexPath.section][indexPath.row]
                return cell3
            }
            
//            if indexPath.row == 0 {
//                  let cell = tableView.dequeueReusableCell(withIdentifier: "AccountCell", for: indexPath) as! AccountCell
//              cell.Label1.text = data[indexPath.section][indexPath.row]
//
//                  return cell
//
//              }
//
//          else if indexPath.row == 1 {
//              let cell1 = tableView.dequeueReusableCell(withIdentifier: "AccountCell1", for: indexPath) as! AccountCell1
//              cell1.lblProfile.text = data[indexPath.section][indexPath.row]
//
//              return cell1
//
//          }
//          else if indexPath.row  == 2 {
//
//              let cell2 = tableView.dequeueReusableCell(withIdentifier: "AccountCell2", for: indexPath) as! AccountCell2
//              cell2.lblAnother.text = data[indexPath.section][indexPath.row]
//
//              return cell2
//
//
//          }
//          else if indexPath.row == 3 {
//
//              let cell3 = tableView.dequeueReusableCell(withIdentifier: "AccountCell3", for: indexPath) as! AccountCell3
//              cell3.lbl.text = data[indexPath.section][indexPath.row]
//              return cell3
//
//
//          }

        }
        
        else if indexPath.section == 1 {
            if indexPath.row  == 0 {
                
                let cell4 = tableView.dequeueReusableCell(withIdentifier: "Cell1", for: indexPath) as! Cell1
                cell4.label.text = data[indexPath.section][indexPath.row]
                
                if _APP_MANAGER.isUserEnableNotification {
                    cell4.switchBtn.isOn = true
                }else{
                    cell4.switchBtn.isOn = false
                }

                return cell4


            }
            
        }
        else if indexPath.section == 2 {
            if indexPath.row  == 0 {
                
                let cell5 = tableView.dequeueReusableCell(withIdentifier: "HelpCell", for: indexPath) as! HelpCell
                cell5.helpLabel.text = data[indexPath.section][indexPath.row]

                return cell5


            }
            if indexPath.row  == 1 {
                
                let cell6 = tableView.dequeueReusableCell(withIdentifier: "ShareCell", for: indexPath) as! ShareCell
                cell6.shareLabel.text = data[indexPath.section][indexPath.row]

                return cell6


            }
            if indexPath.row  == 2 {
                
                let cell7 = tableView.dequeueReusableCell(withIdentifier: "LogoutCell", for: indexPath) as! LogoutCell
                cell7.logoutLabel.text = data[indexPath.section][indexPath.row]

                return cell7


            }


            
        }

        

        
            return UITableViewCell()
        }
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
         if indexPath.section == 0 {
            
            if indexPath.row < arrOnboarding.count{
                
            let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
                
            let VC = storyBoard.instantiateViewController(withIdentifier: "ProfileVC") as! ProfileVC
            VC.babyProfileDict = arrOnboarding[indexPath.row]
            VC.babyCount = arrOnboarding.count
            self.navigationController?.pushViewController(VC, animated: true)
                
            }else if indexPath.row < arrOnboarding.count+1 {
                
                let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

                let VC = storyBoard.instantiateViewController(withIdentifier: "AddRecordVC") as! AddRecordVC
               self.tabBarController?.tabBar.isHidden = true
               VC.isFromSettingVC = true
                self.navigationController?.pushViewController(VC, animated: true)
                
            }else if indexPath.row < arrOnboarding.count+2 {
                
                let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

                let VC = storyBoard.instantiateViewController(withIdentifier: "ContactListVC") as! ContactListVC
                self.navigationController?.pushViewController(VC, animated: true)
            }
         }

 //       if indexPath.row == 0 {
//            let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
//
//            let VC = storyBoard.instantiateViewController(withIdentifier: "babyProfile1_VC") as! babyProfile1_VC
//            self.navigationController?.pushViewController(VC, animated: true)
//        }
        else if indexPath.section == 2 && indexPath.row == 0 {
            let mailComposeViewController = configureMailComposer()
            if MFMailComposeViewController.canSendMail(){
                self.present(mailComposeViewController, animated: true, completion: nil)
            }else{
                print("Can't send email")
                self.showSnackBarAlert(messageStr: "Please configure your email with device.")
            }
         }
         
         

        else if indexPath.section == 2 && indexPath.row == 1 {
            if let name = URL(string: "https://apps.apple.com/us/app/pediatric-health-diary/id1560351299"), !name.absoluteString.isEmpty {
              let objectsToShare = [name]
              let activityVC = UIActivityViewController(activityItems: objectsToShare, applicationActivities: nil)
              self.present(activityVC, animated: true, completion: nil)
            } else {
              // show alert for not available
            }
         }
//
//
//        if indexPath.row == 3 {
//
//            let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
//
//            let VC = storyBoard.instantiateViewController(withIdentifier: "ContactListVC") as! ContactListVC
//            self.navigationController?.pushViewController(VC, animated: true)
//
//        }
//         }

        }
    
    func configureMailComposer() -> MFMailComposeViewController{
        let mailComposeVC = MFMailComposeViewController()
        mailComposeVC.mailComposeDelegate = self
        mailComposeVC.setToRecipients(["phd.contact.pediatric@gmail.com"])
        mailComposeVC.setSubject("PHD")
        return mailComposeVC
    }
    
    //MARK: - MFMail compose method
    func mailComposeController(_ controller: MFMailComposeViewController, didFinishWith result: MFMailComposeResult, error: Error?) {
        
        if result == .sent {
            print("mail sent")
        }else{
            print("mail can not be send")
        }
        
       // self.showSnackBarAlert(messageStr: "Mail has been sent to Mentor.")
        controller.dismiss(animated: true, completion: nil)
    }
        
    @IBAction func back_Action(_ sender: Any) {
        
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

        self.navigationController?.popViewController( animated: true)


    }
}



