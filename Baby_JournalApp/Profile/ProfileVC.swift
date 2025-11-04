//
//  ProfileVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 15/02/21.
//

import UIKit

class ProfileVC: UIViewController,UITableViewDelegate, UITableViewDataSource, UIImagePickerControllerDelegate , UINavigationControllerDelegate, PassdataDelegate ,PassDelegate, PassLengthDelegate,PassCircumferenceDelegate,bloodTypeDelegate {
    
    
    @IBOutlet weak var bloodtype_Sheet: UIView!
    
    @IBOutlet weak var weight_Popup: UIView!
    @IBOutlet weak var back_View: UIButton!
    var imagePicker = UIImagePickerController()
    var babyProfileArray = [[String:Any]]()
    //var babyNumberCount = 0
    @IBOutlet weak var removeBabyViewHeight: NSLayoutConstraint!
    var isHospitalSearch = false
    
    var isWeight_kg = false
    var isLength_cm = false
    var isCurcumference_cm = false
    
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
    @IBOutlet weak var table_view: UITableView!
    
    
    var babyProfileDict = Onboarding()
    var babyCount = 0
    
    var isFromSettingVC = false
    var babyArrayIndex = 0
    var baby_profileImagePathUrl : URL?
    var baby_footPrintImagePathUrl : URL?
    var baby_birthCertificateImagePathUrl : URL?
    
    @IBOutlet weak var tableHeightConstraint: NSLayoutConstraint!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        back_View.isHidden = true
        weight_Popup.isHidden = true
        bloodtype_Sheet.isHidden = true
        // Do any additional setup after loading the view.
//        babyArrayIndex = babyProfileArray.count-_APP_MANAGER.babycount
//        babyProfileDict = babyProfileArray[babyArrayIndex]
        self.setBabyProfile(Dict: babyProfileDict)
        self.updateTableViewConstraints()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.tabBarController?.tabBar.isHidden = true
        if self.babyCount == 1{
            self.removeBabyViewHeight.constant = 0
        }
    }
    
    func setBabyProfile(Dict:Onboarding) {
        print("profile Dict-",Dict)
        table_view.reloadData()
        if let babyName = Dict.baby_name{
            self.babyNameLable.text = babyName + "'s Profile"
        }
        
        let indexpathForWeightCell = NSIndexPath(row: 0, section: 1)
        let passWeightCell =  table_view.cellForRow(at: indexpathForWeightCell as IndexPath)! as! WeightCell1
        if Dict.isWeight_kg {
            //OtherVisitModel.visitInfo_weight_kg = Float(FeedingType7!)
            passWeightCell.birthWeight.text = "\(Dict.birth_weight_kg)"
            passWeightCell.birthWeightWidth.constant = getWidth(text: passWeightCell.birthWeight.text!)
            passWeightCell.weightUnit.text  = "kgs"
        }else{
            //OtherVisitModel.visitInfo_weight_lbs = Float(FeedingType7!)
            passWeightCell.birthWeight.text = "\(Dict.birth_weight_lbs)"
            passWeightCell.birthWeightWidth.constant = getWidth(text: passWeightCell.birthWeight.text!)
            passWeightCell.weightUnit.text  = "lbs"
        }
       
        if Dict.isLength_cm {
            //OtherVisitModel.visitInfo_weight_kg = Float(FeedingType7!)
            passWeightCell.length.text = "\(Dict.baby_length_cm)"
            passWeightCell.lengthWidth.constant = getWidth(text: passWeightCell.length.text!) - 3
            passWeightCell.lengthUnit.text = "cms"
        }else{
            //OtherVisitModel.visitInfo_weight_lbs = Float(FeedingType7!)
            passWeightCell.length.text = "\(Dict.baby_length_inch)"
            passWeightCell.lengthWidth.constant = getWidth(text: passWeightCell.length.text!)
            passWeightCell.lengthUnit.text = "inchs"
        }
        
        if Dict.isCircumference_cm {
            //OtherVisitModel.visitInfo_weight_kg = Float(FeedingType7!)
            passWeightCell.head.text = "\(Dict.baby_Circumference_cm)"
            passWeightCell.headWidth.constant = getWidth(text: passWeightCell.head.text!)
            passWeightCell.headCircumferenceUnit.text = "cms"
        }else{
            //OtherVisitModel.visitInfo_weight_lbs = Float(FeedingType7!)
            passWeightCell.head.text = "\(Dict.baby_Circumference_inc)"
            passWeightCell.headWidth.constant = getWidth(text: passWeightCell.head.text!)
            passWeightCell.headCircumferenceUnit.text = "inchs"
        }
         //passWeightCell.head.text = "\(Dict.baby_headCircumference)"
        
        let indexpathForPass = NSIndexPath(row: 0, section: 4)
        let passCell =  self.table_view.cellForRow(at: indexpathForPass as IndexPath)! as! InformationCell1
        
        if let bornhospital = Dict.born_hospital{
            passCell.bornHospitalField.text = bornhospital
            
        }
        
        if let birthMode = Dict.birth_mode{
            passCell.birthModeField.text = birthMode
            
        }
        
        if let BloodType = Dict.blood_type{
            passCell.babyBloodType.text = BloodType
            
        }
        
        if let BankLocation = Dict.blood_bank_location{
            passCell.bloodBankLocation.text = BankLocation
            
        }
        
        if Dict.is_opt_for_card_bloodBanking{
            passCell.segment1.selectedSegmentIndex = 0
            passCell.segment1_Action(self)
        }
        
        if Dict.is_passed_for_HearingScreening{
            passCell.segment2.selectedSegmentIndex = 0
        }
        
        if Dict.is_normal_for_NewBornScreen{
            passCell.segment3.selectedSegmentIndex = 0
        }
        
        //For Profile image
        let indexpathForImageProfile = NSIndexPath(row: 0, section: 0)
        let ImageProfileCell =  table_view.cellForRow(at: indexpathForImageProfile as IndexPath)! as! ImageProfileCell1
        
        if let imagePath = Dict.baby_profileImage{
            baby_profileImagePathUrl = URL(string: imagePath)
            ImageProfileCell.profileimage.kf.setImage(with: baby_profileImagePathUrl)
            print("imagePath-",imagePath)
        }
        
        //For Foot print image
        let indexpathForploadPic = NSIndexPath(row: 0, section: 2)
        let ploadPicCell =  table_view.cellForRow(at: indexpathForploadPic as IndexPath)! as! uploadPicCell1
        
        if let imagePath = Dict.baby_footPrintImage{
            baby_footPrintImagePathUrl = URL(string: imagePath)
            ploadPicCell.uploadView.kf.setImage(with: baby_footPrintImagePathUrl)
            print("imagePath-",imagePath)
        }
        
        //For Foot print image
        let indexpathbirthCertificate = NSIndexPath(row: 0, section: 3)
        let birthCertificateCell =  table_view.cellForRow(at: indexpathbirthCertificate as IndexPath)! as! birthCertificateCell
        
        if let imagePath = Dict.baby_birthCertificateImage{
            baby_birthCertificateImagePathUrl = URL(string: imagePath)
            birthCertificateCell.upload.kf.setImage(with: baby_birthCertificateImagePathUrl)
            print("imagePath-",imagePath)
        }
    }
    
    func PassbabyCount(babyCount: Int) {
        _APP_MANAGER.babycount = babyCount + 1
        print("back babyNumberCount-",_APP_MANAGER.babycount)
    }
    
    func updateTableViewConstraints() {
        DispatchQueue.main.async {
            
            self.tableHeightConstraint.constant = self.table_view.contentSize.height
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
        
        return CGFloat(Int())
        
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
                

                return 570
                }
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
                cell1.circumference_Btn.addTarget(self,action: #selector(openPopupSheet2), for:.touchUpInside)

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
                cell5.searchHospital_Btn.addTarget(self, action: #selector(openSearchHospitalView), for: .touchUpInside)
               // cell5.drop.addTarget(self, action: #selector(buttonbtnlikePressed), for: .touchUpInside)
                
                cell5.bloodtype_select.addTarget(self, action: #selector(bloodtypePopupSheet), for: .touchUpInside)


                if let birthmode = babyProfileDict.birth_mode as? String{
                    cell5.birthModeField.text = birthmode
                }
                
                if let born_hospital = babyProfileDict.born_hospital as? String{
                    cell5.bornHospitalField.text = born_hospital
                }
                
                cell5.locationHeight.constant = 10
                
                return cell5


             }
          
        }
        
        return UITableViewCell()

       }


    @objc func openSearchLocationView() {
        isHospitalSearch = false
        print("SearchLocationVC")
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "SearchLocationVC") as! SearchLocationVC
        myView.delegate = self
        //self.navigationController?.pushViewController(myView, animated: true)
        self.present(myView, animated: true, completion: nil)

    }
    
    @objc func openSearchHospitalView() {
        print("openSearchHospitalView")
        isHospitalSearch = true
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "SearchLocationVC") as! SearchLocationVC
        myView.delegate = self
        //self.navigationController?.pushViewController(myView, animated: true)
        self.present(myView, animated: true, completion: nil)

    }
    @objc func bloodtypePopupSheet() {
        back_View.isHidden = false
        bloodtype_Sheet.isHidden = false
        let popOverVC = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "bloodListVC") as! bloodListVC
        self.addChild(popOverVC)
        popOverVC.view.frame = self.view.frame
        self.bloodtype_Sheet.addSubview(popOverVC.view)
        popOverVC.didMove(toParent: self)

popOverVC.delegate = self

    }

    @objc func openPopupSheet() {
        back_View.isHidden = false
        weight_Popup.isHidden = false

                    let popOverVC = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "BabyWeightVC") as! BabyWeightVC
                    self.addChild(popOverVC)
                    popOverVC.view.frame = self.view.frame
                    self.weight_Popup.addSubview(popOverVC.view)
                    popOverVC.didMove(toParent: self)
            popOverVC.delegate = self
            
    }

    @objc func openPopupSheet1() {
        back_View.isHidden = false
        weight_Popup.isHidden = false

                    let popOverVC = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "BabyLengthVC") as! BabyLengthVC
                    self.addChild(popOverVC)
                    popOverVC.view.frame = self.view.frame
                    self.weight_Popup.addSubview(popOverVC.view)
                    popOverVC.didMove(toParent: self)
            popOverVC.delegate = self
            
    }
    @objc func openPopupSheet2() {
        back_View.isHidden = false
        weight_Popup.isHidden = false

                    let popOverVC = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "BabyHeadVC") as! BabyHeadVC
                    self.addChild(popOverVC)
                    popOverVC.view.frame = self.view.frame
                    self.weight_Popup.addSubview(popOverVC.view)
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
                
                if let cell: ImageProfileCell1 = table_view.cellForRow(at: IndexPath(row: 0, section: 0)) as? ImageProfileCell1 {

                         cell.profileimage.image = image
                        baby_profileImagePathUrl = imagePath

            }
            case 2:
                
                 if let cell1: uploadPicCell1 = table_view.cellForRow(at: IndexPath(row: 0, section: 2)) as? uploadPicCell1 {
                    

                    cell1.uploadView.image = image
                    //cell1.uploadBtn.isHidden = true
                    cell1.galleryimage.isHidden = true
                    cell1.btnView.isHidden = true
                    //cell1.uploadBtn.isHidden = true
                    baby_footPrintImagePathUrl = imagePath

            }
            case 3:
                
                if let cell2: birthCertificateCell = table_view.cellForRow(at: IndexPath(row: 0, section: 3)) as? birthCertificateCell {

                   cell2.upload.image = image
                   baby_birthCertificateImagePathUrl = imagePath
                   cell2.btnView.isHidden = true

                 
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
        
        
        //let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

        self.navigationController?.popViewController( animated: true)

    }
//
//    func updateBabyProfileInfoDict() -> NSDictionary {
//        var profileDict = [String:Any]()
//
//        profileDict["baby_name"] = babyProfileDict.baby_name
//        profileDict["sex"] = babyProfileDict.sex
//        profileDict["birth_date"] = babyProfileDict.birth_date
//        profileDict["birth_time"] = babyProfileDict.birth_time
//
//        let indexpathForWeightCell = NSIndexPath(row: 0, section: 1)
//        let passWeightCell =  table_view.cellForRow(at: indexpathForWeightCell as IndexPath)! as! WeightCell1
//
////        profileDict["birth_weight"] = Int64(passWeightCell.birthWeight.text ?? "0")
////        profileDict["baby_length"] = Int64(passWeightCell.length.text ?? "0")
////        profileDict["baby_headCircumference"] = Int64(passWeightCell.head.text ?? "0")
//
//        profileDict["birth_weight"] = passWeightCell.birthWeight.text
//        profileDict["baby_length"] = passWeightCell.length.text
//        profileDict["baby_headCircumference"] = passWeightCell.head.text
//
//        let indexpathForInformationCell1 = NSIndexPath(row: 0, section: 4)
//        let passInformationCell =  table_view.cellForRow(at: indexpathForInformationCell1 as IndexPath)! as! InformationCell1
//
//        profileDict["birth_mode"] = passInformationCell.birthModeField.text
//        profileDict["born_hospital"] = passInformationCell.bornHospitalField.text
//        profileDict["blood_type"] = passInformationCell.babyBloodType.text
//        profileDict["blood_bank_location"] = passInformationCell.bloodBankLocation.text
//
//        if passInformationCell.segment1.selectedSegmentIndex == 0 {
//            profileDict["is_opt_for_card_bloodBanking"] = true
//        }else{
//            profileDict["is_opt_for_card_bloodBanking"] = false
//
//        }
//
//
//        if passInformationCell.segment2.selectedSegmentIndex == 0 {
//            profileDict["is_passed_for_HearingScreening"] = true
//        }else{
//            profileDict["is_passed_for_HearingScreening"] = false
//        }
//
//        if passInformationCell.segment3.selectedSegmentIndex == 0 {
//            profileDict["is_normal_for_NewBornScreen"] = true
//        }else{
//            profileDict["is_normal_for_NewBornScreen"] = false
//        }
//
//        profileDict["baby_profileImage"] = baby_profileImagePathUrl?.absoluteString
//        profileDict["baby_footPrintImage"] = baby_footPrintImagePathUrl?.absoluteString
//        profileDict["baby_birthCertificateImage"] = baby_birthCertificateImagePathUrl?.absoluteString
//
//        profileDict["baby_id"] = Int64(Date().timeIntervalSince1970)
////        let indexpathForDateCell = NSIndexPath(row: 1, section: 0)
////        let DateCell =  table1.cellForRow(at: indexpathForDateCell as IndexPath)! as! DateCell
////
////        DateCell.datefld.text = EventData.event_Date
////
////
////        let indexpathForTimeCell = NSIndexPath(row: 2, section: 0)
////        let TimeCell =  table1.cellForRow(at: indexpathForTimeCell as IndexPath)! as! TimeCell
////
////        TimeCell.time_fld.text = EventData.event_Time
////
//        return profileDict as NSDictionary
//    }
    

    @IBAction func deleteBtnAction(_ sender: Any) {
        
        let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this data?", preferredStyle: .alert)
        alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
        alertmessage.addAction(UIAlertAction(title: "Delete", style: .destructive, handler: {
            
            (alert: UIAlertAction!) -> Void in
            print("Delete baby Profile")

            let Model = OnboardingViewModel()
            Model.baby_id = self.babyProfileDict.baby_id
            
            if self.babyCount > 1{
                Model.deleteOnboardingInfo()
                self.showSnackBarAlert(messageStr: "baby profile deleted successfully")
                _APP_MANAGER.SaveBabyProfileForApp()
                self.navigationController?.popViewController(animated: true)
            }else{
                self.showSnackBarAlert(messageStr: "You can not delete single baby profile")
            }
            
            
        }))

        self.present(alertmessage, animated: true, completion: nil)


    }
    
    @IBAction func updateBtnAction(_ sender: Any){
        
        let onboardingModel = OnboardingViewModel()
        onboardingModel.baby_id = babyProfileDict.baby_id
        onboardingModel.sex = babyProfileDict.sex
        onboardingModel.birth_date = babyProfileDict.birth_date
        onboardingModel.birth_time = babyProfileDict.birth_time
        onboardingModel.baby_name = babyProfileDict.baby_name
        
        let indexpathForInformationCell1 = NSIndexPath(row: 0, section: 4)
        let passInformationCell =  table_view.cellForRow(at: indexpathForInformationCell1 as IndexPath)! as! InformationCell1
        
        onboardingModel.birth_mode = passInformationCell.birthModeField.text
        onboardingModel.born_hospital = passInformationCell.bornHospitalField.text
        onboardingModel.blood_type = passInformationCell.babyBloodType.text
        onboardingModel.blood_bank_location = passInformationCell.bloodBankLocation.text
        
        if passInformationCell.segment1.selectedSegmentIndex == 0 {
            onboardingModel.is_opt_for_card_bloodBanking = true
        }else{
            onboardingModel.is_opt_for_card_bloodBanking = false

        }
        
        if passInformationCell.segment2.selectedSegmentIndex == 0 {
            onboardingModel.is_passed_for_HearingScreening = true
        }else{
            onboardingModel.is_passed_for_HearingScreening = false
        }
        
        if passInformationCell.segment3.selectedSegmentIndex == 0 {
            onboardingModel.is_normal_for_NewBornScreen = true
        }else{
            onboardingModel.is_normal_for_NewBornScreen = false
        }
        
//        onboardingModel.baby_profileImage = Dict["baby_profileImage"] as? String
        
        let indexpathForWeightCell = NSIndexPath(row: 0, section: 1)
        let passWeightCell =  table_view.cellForRow(at: indexpathForWeightCell as IndexPath)! as! WeightCell1
        //For Weight
        onboardingModel.isWeight_kg = isWeight_kg
        if isWeight_kg {
            let str = passWeightCell.birthWeight.text as? NSString
            onboardingModel.birth_weight_kg = str?.floatValue
            //need to convert kg to lbs
            onboardingModel.birth_weight_lbs = _APP_MANAGER.convertKgToLbs(kgValue: str?.floatValue ?? 0)
        }else{
            let str = passWeightCell.birthWeight.text as? NSString
            onboardingModel.birth_weight_lbs = str?.floatValue
            //need to convert lbs to kg
            onboardingModel.birth_weight_kg = _APP_MANAGER.convertLbsToKg(lbsValue: str?.floatValue ?? 0)
        }
        
        //For Circumference
        onboardingModel.isCircumference_cm = isCurcumference_cm
        if isCurcumference_cm {
            let str = passWeightCell.head.text as? NSString
            onboardingModel.baby_Circumference_cm = str?.floatValue
            //need to convert kg to lbs
            onboardingModel.baby_Circumference_inc = _APP_MANAGER.convertCmToInch(cmValue: str?.floatValue ?? 0)
        }else{
            let str = passWeightCell.head.text as? NSString
            onboardingModel.baby_Circumference_inc = str?.floatValue
            //need to convert lbs to kg
            onboardingModel.baby_Circumference_cm = _APP_MANAGER.convertInchToCm(inchValue: str?.floatValue ?? 0)
        }

        
        //For Length
        onboardingModel.isLength_cm = isLength_cm
        if isLength_cm {
            let str = passWeightCell.length.text as? NSString
            onboardingModel.baby_length_cm =  str?.floatValue
            //need to convert cm to inch
            onboardingModel.baby_length_inch = _APP_MANAGER.convertCmToInch(cmValue: str?.floatValue ?? 0)
        }else{
            let str = passWeightCell.length.text as? NSString
            onboardingModel.baby_length_inch = str?.floatValue
            //need to convert inch to cm
            onboardingModel.baby_length_cm = _APP_MANAGER.convertInchToCm(inchValue: str?.floatValue ?? 0)
        }
//            onboardingModel.birth_weight = Dict["birth_weight"] as? Float
//            onboardingModel.baby_length = Dict["baby_length"] as? Float
        
        //For Head
        onboardingModel.isCircumference_cm = self.isCurcumference_cm
        if isCurcumference_cm {
            let str = passWeightCell.head.text as? NSString
            onboardingModel.baby_Circumference_cm =  str?.floatValue
            //need to convert cm to inch
            onboardingModel.baby_Circumference_inc = _APP_MANAGER.convertCmToInch(cmValue: str?.floatValue ?? 0)
        }else{
            let str = passWeightCell.head.text as? NSString
            onboardingModel.baby_Circumference_inc = str?.floatValue
            //need to convert inch to cm
            onboardingModel.baby_Circumference_cm = _APP_MANAGER.convertInchToCm(inchValue: str?.floatValue ?? 0)
        }
//        let str = passWeightCell.head.text as? NSString
//        onboardingModel.baby_headCircumference = str?.floatValue
//        onboardingModel.baby_footPrintImage = Dict["baby_footPrintImage"] as? String
        
        //onboardingModel.baby_birthCertificateImage = Dict["baby_birthCertificateImage"] as? String
        onboardingModel.baby_profileImage = baby_profileImagePathUrl?.absoluteString
        onboardingModel.baby_footPrintImage = baby_footPrintImagePathUrl?.absoluteString
        onboardingModel.baby_birthCertificateImage = baby_birthCertificateImagePathUrl?.absoluteString
        
        
        
        
        onboardingModel.editOnboardingInfo()
        self.showSnackBarAlert(messageStr: "baby profile updated successfully")
        self.navigationController?.popViewController(animated: true)
        
    }
    
    func continueOnboarding() {
        
        if _APP_MANAGER.babycount == 1 {
 //           _APP_MANAGER.babycount = 0
//            if isFromSettingVC {
//                self.navigationController?.popToRootViewController(animated: false)
//            }else{
//
//                self.saveOnBoardingData(babyProfileArray: self.babyProfileArray as NSArray)
//            }
//            self.saveOnBoardingData(babyProfileArray: self.babyProfileArray as NSArray)

            print("error ")
        }else{
//            _APP_MANAGER.babycount = _APP_MANAGER.babycount - 1
//            print("continue babyNumberCount-",_APP_MANAGER.babycount)
//            let VC = self.storyboard?.instantiateViewController(withIdentifier: "babyProfile1_VC") as! babyProfile1_VC
//            VC.babyProfileArray = babyProfileArray
//            //VC.babyNumberCount = babyNumberCount
//            VC.isFromSettingVC = isFromSettingVC
//            VC.delegate = self
//            self.navigationController?.pushViewController(VC,animated: true)
        }
        
    }
    
    
//    func saveOnBoardingData(babyProfileArray:NSArray) {
//        
//        for babyDict in babyProfileArray {
//            
//            let Dict = babyDict as! [String:Any]
//            
//            print("babyDict-",Dict)
//            
//            let onboardingModel = OnboardingViewModel()
//            onboardingModel.baby_id = Dict["baby_id"] as? Int64
//            onboardingModel.sex = Dict["sex"] as? String
//            onboardingModel.birth_date = Dict["birth_date"] as? String
//            onboardingModel.birth_time = Dict["birth_time"] as? String
//            
//            onboardingModel.birth_mode = Dict["birth_mode"] as? String
//            onboardingModel.born_hospital = Dict["born_hospital"] as? String
//            onboardingModel.baby_name = Dict["baby_name"] as? String
//            onboardingModel.baby_profileImage = Dict["baby_profileImage"] as? String
//            
//            //For Weight
//            onboardingModel.isWeight_kg = isWeight_kg
//            if isWeight_kg {
//                let str = Dict["birth_weight_kg"] as? NSString
//                onboardingModel.birth_weight_kg = str?.floatValue
//                //need to convert kg to lbs
//                onboardingModel.birth_weight_lbs = _APP_MANAGER.convertKgToLbs(kgValue: str?.floatValue ?? 0)
//            }else{
//                let str = Dict["birth_weight_lbs"] as? NSString
//                onboardingModel.birth_weight_lbs = str?.floatValue
//                //need to convert lbs to kg
//                onboardingModel.birth_weight_kg = _APP_MANAGER.convertLbsToKg(lbsValue: str?.floatValue ?? 0)
//            }
//            
//            //For Length
//            onboardingModel.isLength_cm = isLength_cm
//            if isLength_cm {
//                let str = Dict["baby_length_cm"] as? NSString
//                onboardingModel.baby_length_cm =  str?.floatValue
//                //need to convert cm to inch
//                onboardingModel.baby_length_inch = _APP_MANAGER.convertCmToInch(cmValue: str?.floatValue ?? 0)
//            }else{
//                let str = Dict["baby_length_inch"] as? NSString
//                onboardingModel.baby_length_inch = str?.floatValue
//                //need to convert inch to cm
//                onboardingModel.baby_length_cm = _APP_MANAGER.convertInchToCm(inchValue: str?.floatValue ?? 0)
//            }
//            
//            //For Circumference
//            onboardingModel.isCircumference_cm = isCurcumference_cm
//            if isCurcumference_cm {
//                let str = Dict["baby_Circumference_cm"] as? NSString
//                onboardingModel.baby_Circumference_cm = str?.floatValue
//                //need to convert kg to lbs
//                onboardingModel.baby_Circumference_inc = _APP_MANAGER.convertCmToInch(cmValue: str?.floatValue ?? 0)
//            }else{
//                let str = Dict["baby_Circumference_inc"] as? NSString
//                onboardingModel.baby_Circumference_inc = str?.floatValue
//                //need to convert lbs to kg
//                onboardingModel.baby_Circumference_cm = _APP_MANAGER.convertInchToCm(inchValue: str?.floatValue ?? 0)
//            }
//
////            onboardingModel.birth_weight = Dict["birth_weight"] as? Float
////            onboardingModel.baby_length = Dict["baby_length"] as? Float
////            onboardingModel.baby_headCircumference = Dict["baby_headCircumference"] as? Float
//            onboardingModel.baby_footPrintImage = Dict["baby_footPrintImage"] as? String
//            
//            onboardingModel.baby_birthCertificateImage = Dict["baby_birthCertificateImage"] as? String
//            onboardingModel.blood_type = Dict["blood_type"] as? String
//            onboardingModel.is_opt_for_card_bloodBanking = Dict["is_opt_for_card_bloodBanking"] as? Bool
//            onboardingModel.blood_bank_location = Dict["blood_bank_location"] as? String
//            
//            onboardingModel.is_passed_for_HearingScreening = Dict["is_passed_for_HearingScreening"] as? Bool
//            onboardingModel.is_normal_for_NewBornScreen = Dict["is_normal_for_NewBornScreen"] as? Bool
//            
//            onboardingModel.saveOnboardingInfo()
//            
//        }
//        
//        if isFromSettingVC {
//            self.navigationController?.popToRootViewController(animated: false)
//        }else{
//            
//            let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
//
//            let VC = storyBoard.instantiateViewController(withIdentifier: "TabBarController")
//            self.navigationController?.pushViewController(VC,animated: true)
//            _APP_MANAGER.setUserOnboarded(state: true)
//        }
//        
//    }
    
    func getWidth(text: String) -> CGFloat
   {
       let txtField = UITextField(frame: .zero)
       txtField.text = text
       txtField.sizeToFit()
       return txtField.frame.size.width
   }

    func passdata(address: String) {
        
        let indexpathForInformationCell1 = NSIndexPath(row: 0, section: 4)
        let passInformationCell =  table_view.cellForRow(at: indexpathForInformationCell1 as IndexPath)! as! InformationCell1
        
        if isHospitalSearch {
            passInformationCell.bornHospitalField.text = address
        }else{
            
            passInformationCell.bloodBankLocation.text = address
        }
        print(address)
    }
    
    func passdata1(weight: String, isWeight_kg: Bool) {
        
        if weight != "" {
            
            self.isWeight_kg = isWeight_kg
            let indexpathForInformationCell1 = NSIndexPath(row: 0, section: 1)
            let passInformationCell =  table_view.cellForRow(at: indexpathForInformationCell1 as IndexPath)! as! WeightCell1
            passInformationCell.birthWeight.text = weight
            passInformationCell.birthWeightWidth.constant = getWidth(text: weight) - 2
            
            if self.isWeight_kg {
                passInformationCell.weightUnit.text = "kgs"
            }else{
                passInformationCell.weightUnit.text = "lbs"
            }
            print(passInformationCell.birthWeight.text ?? "weight")
        }
        
        back_View.isHidden = true
        weight_Popup.isHidden = true
        
    }

    func passLengthData(length: String, isLength_cm: Bool) {
        
        if length != "" {
            self.isLength_cm = isLength_cm
            let indexpathForInformationCell1 = NSIndexPath(row: 0, section: 1)
            let passInformationCell =  table_view.cellForRow(at: indexpathForInformationCell1 as IndexPath)! as! WeightCell1
            passInformationCell.length.text = length
            passInformationCell.lengthWidth.constant = getWidth(text: length) - 3
            
            if self.isLength_cm {
                passInformationCell.lengthUnit.text = "cms"
            }else{
                passInformationCell.lengthUnit.text = "inchs"
            }
            
            print(passInformationCell.length.text ?? "length")
        }
        
        back_View.isHidden = true
        weight_Popup.isHidden = true
        

    }
    func passCircumferenceData(Circumference: String, isCircumference_cm: Bool) {
        
        if Circumference != "" {
            self.isCurcumference_cm = isCircumference_cm
            let indexpathForInformationCell1 = NSIndexPath(row: 0, section: 1)
            let passInformationCell =  table_view.cellForRow(at: indexpathForInformationCell1 as IndexPath)! as! WeightCell1
            passInformationCell.head.text = Circumference
            passInformationCell.headWidth.constant = getWidth(text: Circumference) - 3
            
            if self.isCurcumference_cm {
                passInformationCell.headCircumferenceUnit.text = "cms"
            }else{
                passInformationCell.headCircumferenceUnit.text = "inchs"
            }
            print(passInformationCell.head.text ?? "Circumference")
        }
        
        back_View.isHidden = true
        weight_Popup.isHidden = true

    }
    func bloodtype(list_label: String) {
        
        if list_label != "" {

        let indexpathForInformationCell1 = NSIndexPath(row: 0, section: 4)
        let passInformationCell =  table_view.cellForRow(at: indexpathForInformationCell1 as IndexPath)! as! InformationCell1
        passInformationCell.babyBloodType.text = list_label
        }
    
        bloodtype_Sheet.isHidden = true
        back_View.isHidden = true
    }
}



    
    

