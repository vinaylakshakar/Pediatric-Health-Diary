//
//  Grow&LearnVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 22/02/21.
//

import UIKit
import Firebase
import FirebaseDatabase
import iProgressHUD
import AVFoundation
import AVKit

class Grow_LearnVC: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    @IBOutlet weak var table: UITableView!
    var allAgeDataArray = [NSDictionary]()
    @IBOutlet weak var titleLable: UILabel!
    var isFromInsight = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupProgressHud(view: view)
        // Set automatic dimensions for row height
        table.rowHeight = UITableView.automaticDimension
        table.estimatedRowHeight = 733
        // Do any additional setup after loading the view.
        if isFromInsight {
            titleLable.text = "Grow and Learn with your baby"
        }else{
            titleLable.text = "Notifications"
        }
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(self.updateBabyDataFromFirebase),
            name: NSNotification.Name(rawValue: "updateGrowAndLearnVCData"),
            object: nil)

        getBabyDataFromFirebase()
        
    }
    
    // handle notification
    @objc func updateBabyDataFromFirebase(notification: NSNotification) {

        self.table.reloadData()
        //singhlton class:
       // NotificationControl.shared.scheduleNotification(notificationType: "for baby growth")
     }
    
    func getBabyDataFromFirebase() {
        self.view.showProgress()
        let ref = Database.database().reference().child(_Grow_and_Learn)

        ref.observeSingleEvent(of: .value, with: { (snapshot) in
             if let dict = snapshot.value as? [String:Any] {
                  //Do not cast print it directly may be score is Int not string
                  
                
                var values = [NSDictionary]()
                for i in dict {
                    let dict = i.value as! NSDictionary
                    
                    
                    values.append(dict)
             }
                
                self.allAgeDataArray = values.sorted(by: { $1["IndexValue"] as! Int64 > $0["IndexValue"] as! Int64 })
                //print("BabyData-",self.allAgeDataArray)
                self.table.reloadData()
                self.view.dismissProgress()
        }
    }){ error in
            print(error.localizedDescription)
          }
    }
    
    func calcAge(birthday: String) -> (Int,Int,Int) {
        let dateFormater = DateFormatter()
        dateFormater.dateFormat = "MMMM dd, yyyy"
        dateFormater.timeZone = TimeZone(abbreviation: "UTC")
        let birthdayDate = dateFormater.date(from: birthday)
        let calendar: NSCalendar! = NSCalendar(calendarIdentifier: .gregorian)
        let now = Date()
        let calcAge = calendar.components([.year,.month,.day], from: birthdayDate!, to: now, options: [])
//        let age = calcAge.year
//        let Month = calcAge.month
//        let Days = calcAge.day

        return (calcAge.year!, calcAge.month!, calcAge.day!)
    }
    
    func babyAge() -> Int {
        let babyBirthdate = _APP_MANAGER.savedbayBirthdate
        
        let yearCount = calcAge(birthday: babyBirthdate ).0
        let monthCount = calcAge(birthday: babyBirthdate ).1
        var countValue:Int?
        
        if yearCount>=4 {
            countValue = 9
        }else if yearCount>=3{
            countValue = 8
        }else if yearCount>=2{
            countValue = 7
        }else if monthCount>=18{
            countValue = 6
            
        }else if monthCount>=12{
            countValue = 5
        }else if monthCount>=9{
            countValue = 4
            
        }else if monthCount>=6{
            countValue = 3
        }else if monthCount>=4{
            countValue = 2
            
        }else if monthCount>=2{
            countValue = 1
        }
            
        return countValue ?? 0
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if allAgeDataArray.count > 0 {
            return babyAge()
        }
       
        return allAgeDataArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "growCell1", for: indexPath) as! growCell1
        
        let AgeDataDict = allAgeDataArray[indexPath.row]
        cell.babyAgeLable.text = AgeDataDict["Age"] as? String
        let htmlText = AgeDataDict["Description"] as? String
        
        if let image = UIImage(named: cell.babyAgeLable.text!) {
            cell.babyImageView.image = image
        }else{
            cell.babyImageView.image = UIImage(named:"Image-2")
        }
        
        cell.AgeDescritionLable.attributedText = htmlText?.htmlToAttributedString
        cell.playVideoBtn.tag = indexPath.row
        cell.playVideoBtn.addTarget(self, action: #selector(playFirebaseVideo), for: .touchUpInside)
        return cell
//        else if indexPath.row == 1 {
//            let cell1 = tableView.dequeueReusableCell(withIdentifier: "growCell2", for: indexPath) as! growCell2
//
//            return cell1
//
//        }
//        return UITableViewCell()
    }
 //   func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
//        if indexPath.row == 0 {
//            return 569
//        }
//        else if indexPath.row == 1 {
//            return 733
//        }
//        return UITableView.automaticDimension
//    }
    
    @objc func playFirebaseVideo(sender:UIButton){
        
        //event_id:Int64,index:Int) arrEvent[indexPath.row].event_Date
        print("index-",sender.tag)
        if let videoURL = allAgeDataArray[sender.tag]["vedioUrl"] as? String{
            
            let player = AVPlayer(url: URL(string: videoURL)! as URL)
            
            let playerViewController = AVPlayerViewController()
            playerViewController.player = player
            
            present(playerViewController, animated: true){
                playerViewController.player!.play()
            }
        }

    }
    
    @IBAction func back_View(_ sender: Any) {
        
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

        let VC = storyBoard.instantiateViewController(withIdentifier: "Grow_LearnVC") as! Grow_LearnVC
        self.navigationController?.popViewController(animated: true)
    }
}

extension String {
    var htmlToAttributedString: NSAttributedString? {
        guard let data = data(using: .utf8) else { return nil }
        do {
            return try NSAttributedString(data: data, options: [.documentType: NSAttributedString.DocumentType.html, .characterEncoding:String.Encoding.utf8.rawValue], documentAttributes: nil)
        } catch {
            return nil
        }
    }
    var htmlToString: String {
        return htmlToAttributedString?.string ?? ""
    }
}
