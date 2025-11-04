//
//  babyProfile1VC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 16/03/21.
//

import UIKit
import CoreLocation
import MapKit

class babyProfile1VC: UIViewController,UITableViewDelegate, UITableViewDataSource, UIImagePickerControllerDelegate , UINavigationControllerDelegate, PassdataDelegate ,PassDelegate, PassLengthDelegate {

    
    @IBOutlet weak var weightPopup: UIView!
    @IBOutlet weak var backView: UIButton!
    var imagePicker = UIImagePickerController()
    var babyProfileArray = [[String:Any]]()
    var babyNumberCount = 0
    var isWeight_kg = false
    var isLength_cm = false

    var sectiontag = Int()
     let sections : [String: [String]] = [
         
         "0": ["list1"],
         "1": ["list1"],
         "2": ["list1"],
         "3": ["list1"],
         "4": ["list1"]

     ]
    let header = ["0","1","2","3","4"]

    @IBOutlet weak var babyNameLable: UILabel!
    
    @IBOutlet weak var table: UITableView!
    var babyProfileDict = [String:Any]()
    var isFromSettingVC = false
    var babyArrayIndex = 0
    var baby_profileImagePathUrl : URL?
    var baby_footPrintImagePathUrl : URL?
    var baby_birthCertificateImagePathUrl : URL?
    @IBOutlet weak var tableHeightConstraint: NSLayoutConstraint!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        backView.isHidden = true
        weightPopup.isHidden = true
        // Do any additional setup after loading the view.
        babyArrayIndex = babyProfileArray.count-babyNumberCount
        babyProfileDict = babyProfileArray[babyArrayIndex]
        self.setBabyProfile(Dict: babyProfileDict as NSDictionary)
        self.updateTableViewConstraints()
    }
    
    func setBabyProfile(Dict:NSDictionary) {
        
        if let babyName = Dict["baby_name"] as? String{
            self.babyNameLable.text = babyName + "'s Profile"
        }
        
        if let bornhospital = Dict["born_hospital"] as? String{
//            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
//                    //call any function
//                let indexpathForPass = NSIndexPath(row: 0, section: 0)
//                let passCell =  self.table.cellForRow(at: indexpathForPass as IndexPath)! as! InformationCell1
//                passCell.bornHospitalField.text = bornhospital
//                }
            
        }
        
    }
    
    func updateTableViewConstraints() {
        DispatchQueue.main.async {
            
            self.tableHeightConstraint.constant = self.table.contentSize.height
            print("tableHeightConstraint.constant",self.tableHeightConstraint.constant)
        }
        
    }
   
    func numberOfSections(in tableView: UITableView) -> Int {
        return sections.count

    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        
        if section == 0 {
            
            return 0
            
    }
        else if section == 1 {
            
            return 34
            
    }
        else if section  == 2 {
            
            
            return 34
            
    }
        else if section  == 3 {
            
            
            return 34
            
    }

        else if section  == 4 {
            
            
            return 34
            
    }
        


        return 0
        
    }
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {

        return 0

    }

    

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.section == 0 {
            if indexPath.row == 0 {
                return 121
              }
         }
        
        
        else if indexPath.section == 1 {

         if indexPath.row == 0 {
            
            return 190
            
          }
        }
        
        else if indexPath.section == 2 {
            
            if indexPath.row == 0 {
                return 190
                

            }
        }
        
        else if indexPath.section == 3 {
            
            if indexPath.row == 0 {
                
                return 280

            }
        }
        
        else if indexPath.section == 4 {
            
            if indexPath.row == 0 {
                
                return 589
                
//                if cell5.bloodBankLocation.isHidden == true {
//
//                    return 529
//
//                }
//
//                else {
//                    return 589
//
//                }

            }
            
        }

        
        return CGFloat()
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if section == 0 {

        return 1
          }
        else if section == 1 {
            return 1
           }
        else if section == 2 {
            return 1
          }
        else if section == 3 {
            return 1
        }
        else if section == 4 {
            return 1
        }


        return 1
    }
    
    
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if indexPath.section == 0 {

            if indexPath.row == 0 {

                let cell = tableView.dequeueReusableCell(withIdentifier: "ImageProfileCell1", for: indexPath) as! ImageProfileCell1
                
                cell.uploadBtn.tag = indexPath.section
                cell.uploadBtn.addTarget(self,action: #selector(action), for:.touchUpInside)

                print("\(indexPath.section)")
                
                return cell
               
            }

        }
        else if indexPath.section == 1 {
            
            if indexPath.row == 0 {

               let cell1 = tableView.dequeueReusableCell(withIdentifier: "WeightCell1", for: indexPath) as! WeightCell1
                cell1.weightBtn.addTarget(self,action: #selector(openPopupSheet), for:.touchUpInside)
                cell1.lengthBtn.addTarget(self,action: #selector(openPopupSheet1), for:.touchUpInside)

          return cell1
                
            }
        }


    else if indexPath.section == 2 {
            if indexPath.row == 0 {
               let cell2 = tableView.dequeueReusableCell(withIdentifier: "uploadPicCell1", for: indexPath) as! uploadPicCell1
                cell2.uploadBtn.tag = indexPath.section

                cell2.uploadBtn.addTarget(self, action: #selector(action), for: .touchUpInside)

               return cell2


           }
        }


        else if indexPath.section == 3 {
        
            if indexPath.row == 0 {
               let cell4 = tableView.dequeueReusableCell(withIdentifier: "birthCertificateCell", for: indexPath) as! birthCertificateCell
                
                cell4.uploadBtn.tag = indexPath.section
//
                cell4.uploadBtn.addTarget(self, action: #selector(action), for: .touchUpInside)
                print("\(indexPath.section)")
               return cell4


             }
        }
        else if indexPath.section == 4 {

            if indexPath.row == 0 {
               let cell5 = tableView.dequeueReusableCell(withIdentifier: "InformationCell1", for: indexPath) as! InformationCell1
                cell5.bloodBankLocation.isHidden = true
                cell5.searchLocation_Btn.isHidden = true
                        cell5.bottom_line.isHidden = true
                        cell5.location_Label.isHidden = true
            
                cell5.searchLocation_Btn.addTarget(self, action: #selector(openSearchLocationView), for: .touchUpInside)
                
                cell5.drop.addTarget(self, action: #selector(buttonbtnlikePressed), for: .touchUpInside)
                

                if let birthmode = babyProfileDict["birth_mode"] as? String{
                    cell5.birthModeField.text = birthmode
                }
                
                if let born_hospital = babyProfileDict["born_hospital"] as? String{
                    cell5.bornHospitalField.text = born_hospital
                }
                
                return cell5


             }
        }
    
        return UITableViewCell()

       }


    @objc func openSearchLocationView() {
        
        print("SearchLocationVC")
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "SearchLocationVC") as! SearchLocationVC
        myView.delegate = self
        //self.navigationController?.pushViewController(myView, animated: true)
        self.present(myView, animated: true, completion: nil)

    }
    @objc func openPopupSheet() {
        backView.isHidden = false
        weightPopup.isHidden = false

                    let popOverVC = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "BabyWeightVC") as! BabyWeightVC
                    self.addChild(popOverVC)
                    popOverVC.view.frame = self.view.frame
                    self.weightPopup.addSubview(popOverVC.view)
                    popOverVC.didMove(toParent: self)
            popOverVC.delegate = self
            
    }
    @objc func openPopupSheet1() {
        backView.isHidden = false
        weightPopup.isHidden = false

                    let popOverVC = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "BabyLengthVC") as! BabyLengthVC
                    self.addChild(popOverVC)
                    popOverVC.view.frame = self.view.frame
                    self.weightPopup.addSubview(popOverVC.view)
                    popOverVC.didMove(toParent: self)
            popOverVC.delegate = self
            
    }
    


    @objc func action(sender: UIButton) {
        sectiontag = sender.tag
        OpenGallery()
    }

    @objc func OpenGallery() {

        imagePicker.delegate = self
        let optionMenu = UIAlertController(title: nil, message: "Add Photo", preferredStyle: .actionSheet)

        let galleryAction = UIAlertAction(title: "Gallery", style: .default, handler:{
            (alert: UIAlertAction!) -> Void in
            self.addImageOnTapped()
        })

        let cameraAction = UIAlertAction(title: "Camera", style: .default, handler:{
            (alert: UIAlertAction!) -> Void in
            self.openCameraButton()
        })

        let cancleAction = UIAlertAction(title: "Cancel", style: .cancel, handler:{
            (alert: UIAlertAction!) -> Void in
            print("Cancel")
        })

        optionMenu.addAction(galleryAction)
        optionMenu.addAction(cameraAction)
        optionMenu.addAction(cancleAction)
        self.present(optionMenu, animated: true, completion: nil)


    }


    func openCameraButton(){
        if UIImagePickerController.isSourceTypeAvailable(UIImagePickerController.SourceType.camera)
        {
            imagePicker = UIImagePickerController()
            imagePicker.delegate = self
            imagePicker.sourceType = UIImagePickerController.SourceType.camera;
            imagePicker.allowsEditing = true
            self.present(imagePicker, animated: true, completion: nil)
        }
    }


    func addImageOnTapped(){

        if UIImagePickerController.isSourceTypeAvailable(UIImagePickerController.SourceType.photoLibrary){
            imagePicker = UIImagePickerController()
             imagePicker.delegate = self
            imagePicker.sourceType = UIImagePickerController.SourceType.photoLibrary;
            imagePicker.allowsEditing = true

            self.present(imagePicker, animated: true, completion: nil)
        }

    }

    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        
        
        let fileManager = FileManager.default
        let documentsPath = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first
       
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyyMMddhhmmss"

        let filename = dateFormatter.string(from: Date()).appending(".jpg")
        let imagePath = documentsPath?.appendingPathComponent(filename)
        
        if let image = info[UIImagePickerController.InfoKey.originalImage] as? UIImage {
            
            let imageData = image.jpegData(compressionQuality: 0.75)
            try! imageData?.write(to: imagePath!)

            switch sectiontag {
            case 0:
                
                if let cell: ImageProfileCell1 = table.cellForRow(at: IndexPath(row: 0, section: 0)) as? ImageProfileCell1 {

                         cell.profileimage.image = image
                        baby_profileImagePathUrl = imagePath

            }
            case 2:
                
                 if let cell1: uploadPicCell1 = table.cellForRow(at: IndexPath(row: 0, section: 2)) as? uploadPicCell1 {
                    

                    cell1.uploadView.image = image
                    cell1.uploadBtn.isHidden = true
                    cell1.galleryimage.isHidden = true
                    cell1.btnView.isHidden = true
                    cell1.uploadBtn.isHidden = true
                    baby_footPrintImagePathUrl = imagePath

            }
            case 3:
                
                if let cell2: birthCertificateCell = table.cellForRow(at: IndexPath(row: 0, section: 3)) as? birthCertificateCell {

                   cell2.upload.image = image
                   baby_birthCertificateImagePathUrl = imagePath

                 
               }


            default:
                break
                
            }
    
        }

        picker.dismiss(animated: true, completion: nil)
    }

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {

        imagePicker.dismiss(animated: true, completion: nil)

    }


    @objc func buttonbtnlikePressed(){
        let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

        let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                        
        {
            (alert: UIAlertAction!) -> Void in
            let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this event?", preferredStyle: .alert)
            alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
            alertmessage.addAction(UIAlertAction(title: "Delete", style: .default, handler: nil))

            self.present(alertmessage, animated: true, completion: nil)
            print("Delete")
            

        })
        saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")



        let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
        {
            (alert: UIAlertAction!) -> Void in
            print("Edit")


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



    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        
        var headerTitle : String?

        if section == 1
        {
            headerTitle = "Measurement"
        }
        if section == 2
        {
            headerTitle = "Baby FootPrint"
        }
        if section == 3
        {
            headerTitle = "Baby Certificate"
        }
        if section == 4
        {
            headerTitle = "More information"
        }

        return headerTitle
    }
    
    @IBAction func back_Action(_ sender: Any) {
        
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

        self.navigationController?.popViewController( animated: true)


    }
    
    func updateBabyProfileInfoDict() -> NSDictionary {
        var profileDict = [String:Any]()
        
        profileDict["baby_name"] = babyProfileDict["baby_name"]
        profileDict["sex"] = babyProfileDict["sex"]
        profileDict["birth_date"] = babyProfileDict["birth_date"]
        profileDict["birth_time"] = babyProfileDict["birth_time"]
        
        let indexpathForWeightCell = NSIndexPath(row: 0, section: 1)
        let passWeightCell =  table.cellForRow(at: indexpathForWeightCell as IndexPath)! as! WeightCell1
        
//        profileDict["birth_weight"] = Int64(passWeightCell.birthWeight.text ?? "0")
//        profileDict["baby_length"] = Int64(passWeightCell.length.text ?? "0")
//        profileDict["baby_headCircumference"] = Int64(passWeightCell.head.text ?? "0")
        
        profileDict["birth_weight"] = passWeightCell.birthWeight.text
        profileDict["baby_length"] = passWeightCell.length.text
        profileDict["baby_headCircumference"] = passWeightCell.head.text
        
        let indexpathForInformationCell1 = NSIndexPath(row: 0, section: 4)
        let passInformationCell =  table.cellForRow(at: indexpathForInformationCell1 as IndexPath)! as! InformationCell1
        
        profileDict["birth_mode"] = passInformationCell.birthModeField.text
        profileDict["born_hospital"] = passInformationCell.bornHospitalField.text
        profileDict["blood_type"] = passInformationCell.babyBloodType.text
        profileDict["blood_bank_location"] = passInformationCell.bloodBankLocation.text

        if passInformationCell.segment1.selectedSegmentIndex == 0 {
            profileDict["is_opt_for_card_bloodBanking"] = true
        }else{
            profileDict["is_opt_for_card_bloodBanking"] = false

        }
        
        
        if passInformationCell.segment2.selectedSegmentIndex == 0 {
            profileDict["is_passed_for_HearingScreening"] = true
        }else{
            profileDict["is_passed_for_HearingScreening"] = false
        }
        
        if passInformationCell.segment3.selectedSegmentIndex == 0 {
            profileDict["is_normal_for_NewBornScreen"] = true
        }else{
            profileDict["is_normal_for_NewBornScreen"] = false
        }
        
        profileDict["baby_profileImage"] = baby_profileImagePathUrl?.absoluteString
        profileDict["baby_footPrintImage"] = baby_footPrintImagePathUrl?.absoluteString
        profileDict["baby_birthCertificateImage"] = baby_birthCertificateImagePathUrl?.absoluteString
        
        profileDict["baby_id"] = Int64(Date().timeIntervalSince1970)
//        let indexpathForDateCell = NSIndexPath(row: 1, section: 0)
//        let DateCell =  table1.cellForRow(at: indexpathForDateCell as IndexPath)! as! DateCell
//        
//        DateCell.datefld.text = EventData.event_Date
//        
//        
//        let indexpathForTimeCell = NSIndexPath(row: 2, section: 0)
//        let TimeCell =  table1.cellForRow(at: indexpathForTimeCell as IndexPath)! as! TimeCell
//        
//        TimeCell.time_fld.text = EventData.event_Time
//        
        return profileDict as NSDictionary
    }
    

    @IBAction func continueBtnAction(_ sender: Any) {
        
        self.babyProfileArray[babyArrayIndex] = updateBabyProfileInfoDict() as! [String : Any]
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                //call any function
            self.continueOnboarding()
            
            }
        
        
    }
    
    func continueOnboarding() {
        
        if babyNumberCount == 1 {
            
            if isFromSettingVC {
                self.navigationController?.popToRootViewController(animated: false)
            }else{
                
                self.saveOnBoardingData(babyProfileArray: self.babyProfileArray as NSArray)
            }
            

            print("error ")
        }else{
            babyNumberCount = babyNumberCount - 1
            let VC = self.storyboard?.instantiateViewController(withIdentifier: "babyProfile1VC") as! babyProfile1VC
            VC.babyProfileArray = babyProfileArray
            VC.babyNumberCount = babyNumberCount
            VC.isFromSettingVC = isFromSettingVC
            self.navigationController?.pushViewController(VC,animated: true)
        }
        
    }
    //MARK: FOR CONVERT WEIGHT-
    func convertKgToLbs(kgValue: Float) -> Float {
        
        var lbsValue = Measurement(value:Double(kgValue), unit: UnitMass.kilograms)
        lbsValue.convert(to:UnitMass.pounds)
        guard let value = Float(lbsValue.description) else { return 0 }
        return value
    }
    
    func convertLbsToKg(lbsValue: Float) -> Float {
        
        var kgValue = Measurement(value:Double(lbsValue), unit: UnitMass.pounds)
        kgValue.convert(to:UnitMass.kilograms)
        guard let value = Float(kgValue.description) else { return 0 }
        return value
    }
    
    //MARK: FOR CONVERT LENGTH-
    
    func convertCmToInch(cmValue: Float) -> Float {
        
        var inchValue = Measurement(value:Double(cmValue), unit: UnitLength.centimeters)
        inchValue.convert(to:UnitLength.inches)
        guard let value = Float(inchValue.description) else { return 0 }
        return value
    }
    
    func convertInchToCm(inchValue: Float) -> Float {
        
        var cmValue = Measurement(value:Double(inchValue), unit: UnitLength.inches)
        cmValue.convert(to:UnitLength.centimeters)
        guard let value = Float(cmValue.description) else { return 0 }
        return value
    }
    
    func saveOnBoardingData(babyProfileArray:NSArray) {
        
        for babyDict in babyProfileArray {
            
            let Dict = babyDict as! [String:Any]
            
            print("babyDict-",Dict)
            
            let onboardingModel = OnboardingViewModel()
            onboardingModel.baby_id = Dict["baby_id"] as? Int64
            onboardingModel.sex = Dict["sex"] as? String
            onboardingModel.birth_date = Dict["birth_date"] as? String
            onboardingModel.birth_time = Dict["birth_time"] as? String
            
            onboardingModel.birth_mode = Dict["birth_mode"] as? String
            onboardingModel.born_hospital = Dict["born_hospital"] as? String
            onboardingModel.baby_name = Dict["baby_name"] as? String
            onboardingModel.baby_profileImage = Dict["baby_profileImage"] as? String
            
            //For Weight
            onboardingModel.isWeight_kg = isWeight_kg
            if isWeight_kg {
                let str = Dict["birth_weight"] as? NSString
                onboardingModel.birth_weight_kg = str?.floatValue
                //need to convert kg to lbs
                onboardingModel.birth_weight_lbs = convertKgToLbs(kgValue: str?.floatValue ?? 0)
            }else{
                let str = Dict["birth_weight"] as? NSString
                onboardingModel.birth_weight_lbs = str?.floatValue
                //need to convert lbs to kg
                onboardingModel.birth_weight_kg = convertLbsToKg(lbsValue: str?.floatValue ?? 0)
            }
            
            //For Length
            onboardingModel.isLength_cm = isLength_cm
            if isLength_cm {
                let str = Dict["baby_length"] as? NSString
                onboardingModel.baby_length_cm =  str?.floatValue
                //need to convert cm to inch
                onboardingModel.baby_length_inch = convertCmToInch(cmValue: str?.floatValue ?? 0)
            }else{
                let str = Dict["baby_length"] as? NSString
                onboardingModel.baby_length_inch = str?.floatValue
                //need to convert inch to cm
                onboardingModel.baby_length_cm = convertInchToCm(inchValue: str?.floatValue ?? 0)
            }
//            onboardingModel.birth_weight = Dict["birth_weight"] as? Float
//            onboardingModel.baby_length = Dict["baby_length"] as? Float
            onboardingModel.baby_headCircumference = Dict["baby_headCircumference"] as? Float
            onboardingModel.baby_footPrintImage = Dict["baby_footPrintImage"] as? String
            
            onboardingModel.baby_birthCertificateImage = Dict["baby_birthCertificateImage"] as? String
            onboardingModel.blood_type = Dict["blood_type"] as? String
            onboardingModel.is_opt_for_card_bloodBanking = Dict["is_opt_for_card_bloodBanking"] as? Bool
            onboardingModel.blood_bank_location = Dict["blood_bank_location"] as? String
            
            onboardingModel.is_passed_for_HearingScreening = Dict["is_passed_for_HearingScreening"] as? Bool
            onboardingModel.is_normal_for_NewBornScreen = Dict["is_normal_for_NewBornScreen"] as? Bool
            
            onboardingModel.saveOnboardingInfo()
            
        }
        
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

        let VC = storyBoard.instantiateViewController(withIdentifier: "TabBarController")
        self.navigationController?.pushViewController(VC,animated: true)
        _APP_MANAGER.setUserOnboarded(state: true)
    }

    func passdata(address: String) {
        let indexpathForInformationCell1 = NSIndexPath(row: 0, section: 4)
        let passInformationCell =  table.cellForRow(at: indexpathForInformationCell1 as IndexPath)! as! InformationCell1
        passInformationCell.bloodBankLocation.text = address
        
        print(passInformationCell.bloodBankLocation.text ?? "address")
    }
    func passdata1(weight: String, isWeight_kg: Bool) {
        self.isWeight_kg = isWeight_kg
        let indexpathForInformationCell1 = NSIndexPath(row: 0, section: 1)
        let passInformationCell =  table.cellForRow(at: indexpathForInformationCell1 as IndexPath)! as! WeightCell1
        passInformationCell.birthWeight.text = weight
        
        print(passInformationCell.birthWeight.text ?? "weight")
        backView.isHidden = true
        weightPopup.isHidden = true
        
    }

    func passLengthData(length: String, isLength_cm: Bool) {
        self.isLength_cm = isLength_cm
        let indexpathForInformationCell1 = NSIndexPath(row: 0, section: 1)
        let passInformationCell =  table.cellForRow(at: indexpathForInformationCell1 as IndexPath)! as! WeightCell1
        passInformationCell.length.text = length
        
        print(passInformationCell.length.text ?? "length")
        backView.isHidden = true
        weightPopup.isHidden = true
        

    }

}
