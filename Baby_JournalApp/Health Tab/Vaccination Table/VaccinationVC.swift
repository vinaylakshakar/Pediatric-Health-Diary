//
//  VaccinationVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 10/02/21.
//

import UIKit

class VaccinationVC: UIViewController, UITableViewDelegate, UITableViewDataSource{

    @IBOutlet weak var backview: UIButton!
    @IBOutlet weak var tablesheet: UITableView!
    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var table: UITableView!
    var headerArray = [String()]
    var imagebtn = [UIImage]()
    var babyimageArray = NSMutableArray()
    var VaccineDictArray = [NSDictionary]()
    var arrVaccination = [Vaccination]()
    var vaccine_id = 0
    var selectedDate = Date()

    var isFromTimeLine = false
    var isEditFromTimeLine = false
    var EditTimeLineDict = [String:Any]()
    var isEditVaccinationData = false

    override func viewDidLoad() {
        super.viewDidLoad()
        tablesheet.reloadData()
        bottomView.isHidden = true
        backview.isHidden = true
        let nib = UINib(nibName: "Header", bundle: nil)
        table.register(nib, forHeaderFooterViewReuseIdentifier: "Header")

        // Do any additional setup after loading the view.
        //getAllContent()
    }
    
    func getAllContent() {
        if let path = Bundle.main.path(forResource: "Vaccination", ofType: "plist") {
            let dictRoot = NSDictionary(contentsOfFile: path)
            if let dict = dictRoot {
                VaccineDictArray = dict["vaccinationList"] as! [NSDictionary]
                print(VaccineDictArray)
                getVAccinationData()
                
                
            }
        }
    }
    override func viewWillAppear(_ animated: Bool) {
        getAllContent()
    }
    
    
    func getVAccinationData() {
        
        self.arrVaccination = DatabaseHelper.shareInstance.getVaccinationData()
        table.reloadData()
        
        if arrVaccination.count == 0 {
            print("arrVaccination-",arrVaccination)
        }
        else{
            print("arrVaccination-",arrVaccination)
        }
        
    }
    
    
    @IBAction func save(_ sender: Any) {
        if isEditVaccinationData {
            updateVaccination()
        }else{
            CreateVaccination()
        }
        
    }
    
    func CreateVaccination() {
        
        let indexpathForvaccineCell = NSIndexPath(row: 0, section: 0)
        let vaccineNameCell =  tablesheet.cellForRow(at: indexpathForvaccineCell as IndexPath)! as! BottomCell1
        
        let indexpathForDateCell = NSIndexPath(row: 1, section: 0)
        let DateCell =  tablesheet.cellForRow(at: indexpathForDateCell as IndexPath)! as! DateCell
//        DateCell.datePicker.date = Date()
        guard let SelectedDate = DateCell.datefld.text, SelectedDate.trimmingCharacters(in: .whitespaces).count > 0 else {
            self.showSnackBarAlert(messageStr: "Please select Vaccination Date")
            return
        }
        
    
        let model = VaccinationViewModel()
        model.vaccine_Title = vaccineNameCell.vaccineNamelbl.text
        model.vaccine_Date = SelectedDate
        model.baby_id = _APP_MANAGER.selectedBabyid
        model.vaccine_id = Int64(self.vaccine_id)
        model.timeStamp = Int64(Date().timeIntervalSince1970)
        model.CreateVaccine()
        self.showSnackBarAlert(messageStr: "DATA SAVED SUCCESSFULLY")
        
        backview.isHidden = true
        bottomView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
        getVAccinationData()
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
    }
    
    func updateVaccination() {
        isEditVaccinationData = false
        let indexpathForvaccineCell = NSIndexPath(row: 0, section: 0)
        let vaccineNameCell =  tablesheet.cellForRow(at: indexpathForvaccineCell as IndexPath)! as! BottomCell1
        
        let indexpathForDateCell = NSIndexPath(row: 1, section: 0)
        let DateCell =  tablesheet.cellForRow(at: indexpathForDateCell as IndexPath)! as! DateCell
//        DateCell.datePicker.date = Date()
        guard let SelectedDate = DateCell.datefld.text, SelectedDate.trimmingCharacters(in: .whitespaces).count > 0 else {
            self.showSnackBarAlert(messageStr: "Please select Vaccination Date")
            return
        }
        
    
        let model = VaccinationViewModel()
        model.vaccine_Title = vaccineNameCell.vaccineNamelbl.text
        model.vaccine_Date = SelectedDate
        model.baby_id = _APP_MANAGER.selectedBabyid
        model.vaccine_id = Int64(self.vaccine_id)
        model.timeStamp = Int64(Date().timeIntervalSince1970)
        model.editVaccinationInfo()
        self.showSnackBarAlert(messageStr: "DATA SAVED SUCCESSFULLY")
        
        backview.isHidden = true
        bottomView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
        getVAccinationData()
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
    }
//    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
//
//
//
//            let headerCell1 = Bundle.main.loadNibNamed("HeaderView", owner: self, options: nil)?.first as? HeaderView
//
//            headerCell1!.add.addTarget(self, action: "buttonClicked" ,for: UIControl.Event.touchUpInside)
//        headerCell1!.birthlbl.text = headerArray[section]
//        headerCell1!.imageCircle.image = imagebtn[section]
//        headerCell1!.babybirthimage.image = babyimageArray[section]
//        return headerCell1
//
//
//    }
    
    
    
//    func numberOfSections(in tableView: UITableView) -> Int {
//
//        if tableView == table {
//            return 3
//
//        }
//        else if tableView == tablesheet {
//            return 1
//        }
//
//       return 0
//
//    }
    
    


    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        if tableView == table {
            
            return VaccineDictArray.count
//            if section == 0 {
//                return 0
//
//            }
//            else if section == 1 {
//                return 2
//            }
//
//            else if section ==  2
//                {
//                  return 4
//                }

        }
        else if tableView == tablesheet {
            return 3
        }
        
        return Int(CGFloat())
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        if tableView == table {
            
//           if indexPath.row == 0 {
//                return 68
//
//            }
//           else if indexPath.row == 1 {
//            return 68
//           }
            return 68

        }
        else if tableView == tablesheet {
            if indexPath.row == 0 {
                return 49

            }
            else if indexPath.row == 1 {
                return 49

            }

        }
        
        return CGFloat()

    }
//    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
//
//        if tableView == table {
//            if section == 0 {
//
//                return 68
//             }
//            else if section == 1 {
//                return 68
//            }
//
//        }
//        else if tableView == tablesheet {
//
//             if section == 0 {
//                return 0
//            }
//
//        }
//
//
//
//        return 0
//
//    }

    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if tableView == table {
            if indexPath.row == 1 || indexPath.row == 25 || indexPath.row == 26 || indexPath.row == 27 || indexPath.row == 28 || indexPath.row == 17  || indexPath.row == 30 || indexPath.row == 31 {
                let dict = VaccineDictArray[indexPath.row]
                let cell1 = tableView.dequeueReusableCell(withIdentifier: "Vaccine_cell") as! Vaccine_cell
                cell1.label_text.text = dict["name"] as? String
                //cell1.babyImage1.image = UIImage.init(named: (dict["image"] as? String)!)
                if let image = UIImage.init(named: (dict["image"] as? String)!) {
                    cell1.babyImage1.image = image
                }else{
                    cell1.babyImage1.image = UIImage.init(named: "baby-toy")
                }

                cell1.labelImage.text = dict["time1"] as? String

                if cell1.labelImage.text == "" {
                    cell1.babyImage1.isHidden = true
                }else{
                    cell1.babyImage1.isHidden = false
                }

                if self.arrVaccination.contains(where: { $0.vaccine_id == dict["vaccine_id"] as? Int64 })  {
                        print("Hello")
                    cell1.add1.isSelected = true
    //                cell1.add.setImage(UIImage(named: "check_icon.png"), for: .normal)
                    cell1.add1.isUserInteractionEnabled = false
                    cell1.edit.isHidden = false
                    cell1.edit.tag = indexPath.row
                    cell1.edit.addTarget(self, action: #selector(self.editButtonClicked) ,for: UIControl.Event.touchUpInside)
                }else{
                    cell1.edit.isHidden = true
                    cell1.add1.isSelected = false
                    cell1.add1.isUserInteractionEnabled = true
                    cell1.add1.tag = indexPath.row
                    cell1.add1.addTarget(self, action: #selector(self.buttonClicked) ,for: UIControl.Event.touchUpInside)
                       
                }
                //cell1.babyImage2.image = UIImage.init(named: (dict["image1"] as? String)!)
                if let image = UIImage.init(named: (dict["image1"] as? String)!) {
                    cell1.babyImage2.image = image
                }else{
                    cell1.babyImage2.image = UIImage.init(named: "baby-toy")
                }
               

                cell1.babyname.text = dict["time"] as? String

                if cell1.babyname.text == "" {
                    cell1.babyImage2.isHidden = true
                }else{
                    cell1.babyImage2.isHidden = false
                }



            return cell1
            }
//            if indexPath.row == 11 {
//                let dict = VaccineDictArray[indexPath.row]
//                let cell1 = tableView.dequeueReusableCell(withIdentifier: "Vaccine_cell") as! Vaccine_cell
//                cell1.label_text.text = dict["name"] as? String
//                cell1.babyImage1.image = UIImage.init(named: (dict["image"] as? String)!)
//
//                cell1.labelImage.text = dict["time1"] as? String
//
//                if cell1.labelImage.text == "" {
//                    cell1.babyImage1.isHidden = true
//                }else{
//                    cell1.babyImage1.isHidden = false
//                }
//
//                if self.arrVaccination.contains(where: { $0.vaccine_id == dict["vaccine_id"] as? Int64 })  {
//                        print("Hello")
//                    cell1.add1.isSelected = true
//    //                cell1.add.setImage(UIImage(named: "check_icon.png"), for: .normal)
//                    cell1.add1.isUserInteractionEnabled = false
//                }else{
//                    cell1.add1.isSelected = false
//                    cell1.add1.isUserInteractionEnabled = true
//                    cell1.add1.tag = indexPath.row
//                    cell1.add1.addTarget(self, action: #selector(self.buttonClicked) ,for: UIControl.Event.touchUpInside)
//
//                }
//                cell1.babyImage2.image = UIImage.init(named: (dict["image1"] as? String)!)
//
//                cell1.babyname.text = dict["time"] as? String
//
//                if cell1.babyname.text == "" {
//                    cell1.babyImage2.isHidden = true
//                }else{
//                    cell1.babyImage2.isHidden = false
//                }
//
//
//
//             return cell1
//            }

            else {
                let cell1 = tableView.dequeueReusableCell(withIdentifier: "VaccineCell") as! VaccineCell
            let dict = VaccineDictArray[indexPath.row]
            cell1.vaccineNamelbl.text = dict["name"] as? String
            
                if cell1.vaccineNamelbl.text == "MMR" {
                    print("indexPath.row-",indexPath.row)
                }
//            babyimageArray.add(dict["image"] as? String)
//            var objCMutableArray = NSMutableArray(object: babyimageArray[indexPath.row])
//print("", objCMutableArray)
//            cell1.babyimage.image = babyimageArray[indexPath.row] as? UIImage
//            print("hello", babyimageArray[indexPath.row])
//            print("cell", cell1.babyimage.image)
            print("dict-",dict,"indexPath.row-",indexPath.row)
            //cell1.babyimage.image = UIImage.init(named: (dict["image"] as? String)!)
                if let image = UIImage.init(named: (dict["image"] as? String)!) {
                    cell1.babyimage.image = image
                }else{
                    cell1.babyimage.image = UIImage.init(named: "baby-toy")
                }
            
            cell1.birthlbl.text = dict["time"] as? String
            if cell1.birthlbl.text == "" {
                cell1.imageview.isHidden = true
            }else{
                cell1.imageview.isHidden = false
            }
            
            if self.arrVaccination.contains(where: { $0.vaccine_id == dict["vaccine_id"] as? Int64 })  {
                    print("Hello")
                cell1.add.isSelected = true
//                cell1.add.setImage(UIImage(named: "check_icon.png"), for: .normal)
                print(cell1.add.currentImage)
                cell1.add.isUserInteractionEnabled = false
                cell1.edit.isHidden = false
                cell1.edit.tag = indexPath.row
                cell1.edit.addTarget(self, action: #selector(self.editButtonClicked) ,for: UIControl.Event.touchUpInside)
            }else{
                cell1.edit.isHidden = true
                cell1.add.isSelected = false
                cell1.add.isUserInteractionEnabled = true
                cell1.add.tag = indexPath.row
                cell1.add.addTarget(self, action: #selector(self.buttonClicked) ,for: UIControl.Event.touchUpInside)
                   
            }
            
            return cell1
            }

        }
        else if tableView == tablesheet {
            
            if indexPath.row == 0 {
                let cell2 = tableView.dequeueReusableCell(withIdentifier: "BottomCell1") as! BottomCell1
                

                return cell2


            }
            else if indexPath.row == 1 {
                let cell3 = tableView.dequeueReusableCell(withIdentifier: "DateCell") as! DateCell
                let formatter = DateFormatter()
                formatter.dateStyle = .medium
                formatter.timeStyle = .none
                formatter.dateFormat = "MMMM dd, yyyy"
                cell3.datefld.text = formatter.string(from: NSDate() as Date)

                return cell3



            }

        }
        
        return UITableViewCell()
        
       }
    
    
    
    @objc func  buttonClicked(sender:UIButton) {
        isEditVaccinationData = false
//        let headerCell1 = Bundle.main.loadNibNamed("HeaderView", owner: self, options: nil)?.first as? HeaderView
//
//        headerCell1?.add.setImage(UIImage(named: "plus-circle-2") , for: .normal)
        
//        headerCell1?.imageCircle.image = #imageLiteral(resourceName: <#T##String#>)
        let dict = VaccineDictArray[sender.tag]
        vaccine_id = dict["vaccine_id"] as! Int
        
        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = tablesheet.cellForRow(at: indexPath as IndexPath) as? BottomCell1
        feedCell?.vaccineNamelbl.text = dict["name"] as? String
        let DateCellindexPath = NSIndexPath(row: 1, section: 0)
        let DateCell = tablesheet.cellForRow(at: DateCellindexPath as IndexPath) as? DateCell
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        formatter.dateFormat = "MMMM dd, yyyy"
        DateCell?.datefld.text = formatter.string(from: NSDate() as Date)
       // DateCell?.datefld.text = ""
        
        backview.isHidden = false
        bottomView.isHidden = false

        
        self.tabBarController?.tabBar.isHidden = true

        
    }
    
    @objc func  editButtonClicked(sender:UIButton) {
        
//        let headerCell1 = Bundle.main.loadNibNamed("HeaderView", owner: self, options: nil)?.first as? HeaderView
//
//        headerCell1?.add.setImage(UIImage(named: "plus-circle-2") , for: .normal)
        
//        headerCell1?.imageCircle.image = #imageLiteral(resourceName: <#T##String#>)
        isEditVaccinationData = true
        let dict = VaccineDictArray[sender.tag]
        vaccine_id = dict["vaccine_id"] as! Int
        
        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = tablesheet.cellForRow(at: indexPath as IndexPath) as? BottomCell1
        feedCell?.vaccineNamelbl.text = dict["name"] as? String
        
        let DateCellindexPath = NSIndexPath(row: 1, section: 0)
        let DateCell = tablesheet.cellForRow(at: DateCellindexPath as IndexPath) as? DateCell
        if let Dict = arrVaccination.first(where: {$0.vaccine_id == vaccine_id}) {
           // do something with foo
            DateCell?.datefld.text = Dict.vaccine_Date
        }
//        DateCell?.datefld.text = dict["vaccine_Date"] as? String
        
        backview.isHidden = false
        bottomView.isHidden = false

        
        self.tabBarController?.tabBar.isHidden = true

        
    }
    
    
    @IBAction func backView(_ sender: Any) {
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
            
        }else{
            //let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

            //let VC = storyBoard.instantiateViewController(withIdentifier: "HealthVC") as! HealthVC
            self.navigationController?.popViewController(animated: true)
        }
        

        
    }
    
    @IBAction func alert(_ sender: Any) {
        let VC = self.storyboard!.instantiateViewController(withIdentifier: "VaccinationScheduleVC") as! VaccinationScheduleVC
        VC.arrVaccination = self.arrVaccination
        VC.VaccineDictArray = self.VaccineDictArray
        self.navigationController?.pushViewController(VC, animated: true)
        
    }
    
    
//    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
//
//            return 68
//        }

    
    @IBAction func cross(_ sender: Any) {
        isEditVaccinationData = false
        bottomView.isHidden = true
        backview.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
    }
  
}
extension String {

      func stringToImage(_ handler: @escaping ((UIImage?)->())) {
          if let url = URL(string: self) {
              URLSession.shared.dataTask(with: url) { (data, response, error) in
                  if let data = data {
                      let image = UIImage(data: data)
                      handler(image)
                  }
              }.resume()
          }
      }
  }
