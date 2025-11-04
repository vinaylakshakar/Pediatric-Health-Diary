//
//  Event_EmptyVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 31/03/21.
//

import UIKit
import AVKit
import AVFoundation
import PhotosUI

class Event_EmptyVC: UIViewController, UITableViewDelegate, UITableViewDataSource,UIActionSheetDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate,PHPickerViewControllerDelegate {
    
    
    
    
    @IBOutlet weak var choose_Table: UITableView!
    @IBOutlet weak var choose_View: UIView!
    @IBOutlet weak var eventTable: UITableView!
    @IBOutlet weak var eventView: UIView!
    @IBOutlet weak var backView: UIButton!
    @IBOutlet weak var addEvent: UIButton!
    var imagePicker = UIImagePickerController()
    var chooseEventArray = ["Prenatal Photos!","Gender Reveal Celebration!","Baby Shower!!","Sip and See Party"]
    var imagePathUrl : URL?
    var videoPathUrl: NSURL?
    var isVideoEvent : Bool?
    var imageViews = [UIImageView]()
    var galleryDictArray = [NSDictionary]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        eventView.isHidden = true
        backView.isHidden = true
        choose_View.isHidden = true
    
        self.tabBarController?.tabBar.isHidden = false

        // Do any additional setup after loading the view.
    }
    
    @IBAction func cross_view(_ sender: Any) {
        self.view.endEditing(true)
        eventView.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    
    @IBAction func save_Event(_ sender: Any) {
        print("galleryDictArray-",galleryDictArray)
//        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
//        self.tabBarController?.tabBar.isHidden = false
//        let VC = storyBoard.instantiateViewController(withIdentifier: "EventVC") as! EventVC
//        self.navigationController?.pushViewController(VC, animated: true)
        let indexpathForPass = NSIndexPath(row: 0, section: 0)
        let passCell =  eventTable.cellForRow(at: indexpathForPass as IndexPath)! as! empty_imageCell

        
        guard passCell.selected_image.image != nil  else{
            self.showSnackBarAlert(messageStr: "Please select Event Image or video")
            return
        }
        
        guard let EventtTitle = passCell.eventTitleTxt.text, EventtTitle.trimmingCharacters(in: .whitespaces).count > 0 else {
            self.showSnackBarAlert(messageStr: "Please enter Event title")
            return
        }
        
        let indexpathForDateCell = NSIndexPath(row: 1, section: 0)
        let DateCell =  eventTable.cellForRow(at: indexpathForDateCell as IndexPath)! as! DateCell
        
        guard let SelectedDate = DateCell.datefld.text, SelectedDate.trimmingCharacters(in: .whitespaces).count > 0 else {
            self.showSnackBarAlert(messageStr: "Please select Event Date")
            return
        }
        
        let indexpathForTimeCell = NSIndexPath(row: 2, section: 0)
        let TimeCell =  eventTable.cellForRow(at: indexpathForTimeCell as IndexPath)! as! TimeCell
        
        guard let SelectedTime = TimeCell.time_fld.text, SelectedTime.trimmingCharacters(in: .whitespaces).count > 0 else {
            self.showSnackBarAlert(messageStr: "Please select Event Time")
            return
        }
        
        let EventModel = EventViewModel()
        EventModel.event_Image = imagePathUrl?.absoluteString
        EventModel.event_Video = videoPathUrl?.absoluteString
        EventModel.event_Title = EventtTitle
        EventModel.event_Date = SelectedDate
        EventModel.event_Time = SelectedTime
        EventModel.isVideoEvent = isVideoEvent
        EventModel.baby_id = _APP_MANAGER.selectedBabyid
        EventModel.event_id = Int64(Date().timeIntervalSince1970)
        
        EventModel.CreateEvent()
        self.saveGalleryImages(event_id: EventModel.event_id!)
      

    }
    
    func saveGalleryImages(event_id:Int64) {
        
        for Dict in galleryDictArray {
            let Event_GalleryModel = Event_GalleryViewModel()
            Event_GalleryModel.baby_id = _APP_MANAGER.selectedBabyid
            Event_GalleryModel.event_id = event_id
            Event_GalleryModel.isVideoSelected = Dict["isVideoSelected"] as? Bool
            Event_GalleryModel.gallery_Image = Dict["gallery_Image"] as? String
            Event_GalleryModel.gallery_Video = Dict["gallery_Video"] as? String
            Event_GalleryModel.gallery_id = Int64.random(in: 1...99) + Int64(Date().timeIntervalSince1970)
            Event_GalleryModel.CreateEventGallery()
            
        }
        
        //print("getEventGallery-",DatabaseHelper.shareInstance.getEventGallery(event_id: event_id))
        
        CreateEventAlert()
    }
    
    func CreateEventAlert()  {

        self.showSnackBarAlert(messageStr: "EVENT CREATED SUCCESSFULLY")
        self.tabBarController?.tabBar.isHidden = false
        self.navigationController?.popViewController(animated: false)
        _APP_MANAGER.setEventPosted(state: true)
    }
    
    @IBAction func addnewEvent(_ sender: Any) {
        
        self.tabBarController?.tabBar.isHidden = true
        eventView.isHidden = false
        backView.isHidden = false

    }
    
    @objc func OpenGallery() {

        imagePicker.delegate = self
        let optionMenu = UIAlertController(title: nil, message: "Add Photo", preferredStyle: .actionSheet)

        let galleryAction = UIAlertAction(title: "Gallery", style: .default, handler:{
            (alert: UIAlertAction!) -> Void in
            //self.addImageOnTapped()
            self.pickPhotos()
        })

        let cameraAction = UIAlertAction(title: "Camera", style: .default, handler:{
            (alert: UIAlertAction!) -> Void in
            self.openCameraButton()
            //self.pickPhotos()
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
            imagePicker.mediaTypes = ["public.image", "public.movie"]
            imagePicker.allowsEditing = true

            self.present(imagePicker, animated: true, completion: nil)
        }

    }
    
    func previewImageFromVideo(url:NSURL) -> UIImage? {
        
        let asset = AVAsset(url:url as URL)
        let imageGenerator = AVAssetImageGenerator(asset:asset)
        imageGenerator.appliesPreferredTrackTransform = true
        
        let timestamp = CMTime(seconds: 2, preferredTimescale: 60)

        do {
            let imageRef = try imageGenerator.copyCGImage(at: timestamp, actualTime: nil)
            return UIImage(cgImage: imageRef)
        } catch {
            return nil
        }
    }
    
    
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {

        

        if let pickedImage = info[UIImagePickerController.InfoKey.originalImage] as? UIImage {
            
            let fileManager = FileManager.default
            let documentsPath = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first
           
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyyMMddhhmmss"

            let filename = dateFormatter.string(from: Date()).appending(".png")
            let imagePath = documentsPath?.appendingPathComponent(filename)
            imagePathUrl = imagePath
            self.isVideoEvent = false

            let imageData = pickedImage.jpegData(compressionQuality: 0.75)
            try! imageData?.write(to: imagePathUrl!)
            guard let userPickedImage = info[.editedImage] as? UIImage else { return }
            
            let cell = eventTable.cellForRow(at: NSIndexPath(row: 0, section: 0) as IndexPath) as! empty_imageCell
            cell.imagebtn.backgroundColor = UIColor.clear
            cell.imagebtn.setImage(nil, for: .normal)

             cell.selected_image.image = userPickedImage
             cell.playVideoBtn.isHidden = true
            cell.imagebtn.isHidden = false
            

//            let indexpathForPass = NSIndexPath(row: 0, section: 0)
//            let passCell =  table3.cellForRow(at: indexpathForPass as IndexPath)! as! imageCell
//            passCell.imageupload.image = image
          
        }
        
        if let videoURL = info[UIImagePickerController.InfoKey.mediaURL] as? NSURL {
            self.videoPathUrl = videoURL
            self.isVideoEvent = true
//            let asset = AVAsset(url: videoURL as URL)
//            let duration = asset.duration
//            let durationTime = CMTimeGetSeconds(duration)
            
//            if durationTime>20 {
//                self.showSnackBarAlert(messageStr: "Please select Video upto 20 second")
//                self.dismiss(animated: true, completion: nil)
//                return
//            }
            let cell = eventTable.cellForRow(at: NSIndexPath(row: 0, section: 0) as IndexPath) as! empty_imageCell
            cell.selected_image.image = self.previewImageFromVideo(url: videoURL)
            cell.playVideoBtn.isHidden = false
            cell.imagebtn.setImage(nil, for: .normal)
            cell.imagebtn.backgroundColor = UIColor.clear
        }
        
        picker.dismiss(animated: true, completion: nil)
    }

    

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {

        imagePicker.dismiss(animated: true, completion: nil)

    }
    


    
    //MARK: tableview delegate and datasource-
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == eventTable {
            return 3
        }
        else if tableView == choose_Table {
            return 4
        }
        return 4
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView == eventTable {
        let cell = tableView.dequeueReusableCell(withIdentifier: "empty_imageCell")
        
        if indexPath.row == 0 {
            
            let cell1 = tableView.dequeueReusableCell(withIdentifier: "empty_imageCell") as! empty_imageCell
            
            cell1.choose_Btn.addTarget(self, action: #selector(buttonClicked), for: .touchUpInside)
            cell1.imagebtn.addTarget(self, action: #selector(OpenGallery), for: .touchUpInside)

            return cell1

        }
        else if indexPath.row == 1 {
            let cell2 = tableView.dequeueReusableCell(withIdentifier: "DateCell") as! DateCell
            let formatter = DateFormatter()
            formatter.dateStyle = .medium
            formatter.timeStyle = .none
            formatter.dateFormat = "MMMM dd, yyyy"
            cell2.datefld.text = formatter.string(from: NSDate() as Date)
            return cell2

        }
        else if indexPath.row == 2 {
            let cell3 = tableView.dequeueReusableCell(withIdentifier: "TimeCell") as! TimeCell
            let Timeformatter = DateFormatter()
            Timeformatter.dateFormat = "hh:mm a"
            cell3.time_fld.text = Timeformatter.string(from: NSDate() as Date)
            return cell3

         }
            return cell!

    }
        else if tableView == choose_Table {
            let cell = tableView.dequeueReusableCell(withIdentifier: "photosCell")
            
            if indexPath.row == 0 {
                
                let cell1 = tableView.dequeueReusableCell(withIdentifier: "photosCell")

                return cell1!

            }
            else if indexPath.row == 1 {
                let cell2 = tableView.dequeueReusableCell(withIdentifier: "GenderCell")
                return cell2!

            }
            else if indexPath.row == 2 {
                let cell3 = tableView.dequeueReusableCell(withIdentifier: "BabyShowerCell")
                
                return cell3!

            }
            else if indexPath.row == 3 {
                let cell4 = tableView.dequeueReusableCell(withIdentifier: "Sip_SeePartyCell")
                
                return cell4!

            }
            
          return cell!
        }
        
        return UITableViewCell()

    }
    @objc func buttonClicked()
    {
        self.eventView.isHidden = true
        self.choose_View.isHidden = false
        backView.isHidden = false

    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if tableView == eventTable {
        if indexPath.row == 0 {
            
            return 231
       
        }
        
        else  {
            
            return 49


        }
    }
        
        else if tableView == choose_Table {
            return 49

        }
        
        return 49

    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if tableView == eventView {
            
        }
        else if tableView == choose_Table {
            
            

            eventView.isHidden = false
            backView.isHidden = false
            choose_View.isHidden = true
             let cell1 = eventTable.cellForRow(at: NSIndexPath(row: 0, section: 0) as IndexPath) as! empty_imageCell
            cell1.eventTitleTxt.text = chooseEventArray[indexPath.row]
            print("select event-",cell1.eventTitleTxt.text!)
        }
    }
    
    @IBAction func cross_View(_ sender: Any) {
        
        choose_View.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
    }
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

    @objc func pickPhotos()
        {
            var config = PHPickerConfiguration()
            config.selectionLimit = 0
            //config.filter = PHPickerFilter.images
            
            let pickerViewController = PHPickerViewController(configuration: config)
            pickerViewController.delegate = self
            self.present(pickerViewController, animated: true, completion: nil)
        }
    
    // MARK: PHPickerViewControllerDelegate
        
        func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
            picker.dismiss(animated: true, completion: nil)
            print(picker)
            print(results)
            galleryDictArray.removeAll()
            self.imageViews.removeAll()
            
//            if self.galleryDictArray.count == 0{
//
//                self.galleryDictArray.append(self.saveImagePathUrl(pickedImage: imv.image!))
//                self.dealWithImage(result)
//
//
//            }else{
//
//                self.galleryDictArray.append(self.saveImagePathUrl(pickedImage: imv.image!))
//
//            }
            
//            if self.galleryDictArray.count == 0{
//                self.galleryDictArray.append(saveVideoPathUrl(videoURL: url))
//                dealWithVideo(result)
//
//            }else{
//                self.galleryDictArray.append(saveVideoPathUrl(videoURL: url))
//
//            }
            
            for result in results {
                // proving you don't get asset id unless you specified library
                            let assetid = result.assetIdentifier
                            print(assetid as Any)
                            // what did we get? I think the way to find out is to ask the provider
                            let prov = result.itemProvider
                            let types = prov.registeredTypeIdentifiers
                            print("types:", types)
                            // for image, "public.jpeg" or "public.png" etc
                            // for video, "com.apple.quicktime-movie"
                            // for live photo, ["com.apple.live-photo-bundle", "public.jpeg"]
                            // for looping live photo, ["com.apple.private.auto-loop-gif", "com.apple.quicktime-movie", "com.compuserve.gif"]
                            
                            // NB UTType is new in iOS 14! where did they document this????
                            if prov.hasItemConformingToTypeIdentifier(UTType.movie.identifier) {
                                self.dealWithVideo(result)
                            }  else if prov.canLoadObject(ofClass: UIImage.self) {
                                self.dealWithImage(result)
                            }
            }
        }
    
    func dealWithImage(_ result: PHPickerResult) {
            let prov = result.itemProvider
            prov.loadObject(ofClass: UIImage.self) { im, err in
                if let im = im as? UIImage {
                    DispatchQueue.main.async {
                        //self.showImage(im)
                        // ??? but how do I pick up the image metadata
                        // well, the provider can provide the image data
                        //self.fetchMetadata(prov)
                                    if self.galleryDictArray.count == 0{
                        
                                        self.galleryDictArray.append(self.saveImagePathUrl(pickedImage: im))
                                        let cell = self.eventTable.cellForRow(at: NSIndexPath(row: 0, section: 0) as IndexPath) as! empty_imageCell
                                        cell.imagebtn.backgroundColor = UIColor.clear
                                        cell.imagebtn.setImage(nil, for: .normal)

                                        cell.selected_image.image = im
                                         cell.playVideoBtn.isHidden = true
                                        cell.imagebtn.isHidden = false
                        
                        
                                    }else{
                        
                                        self.galleryDictArray.append(self.saveImagePathUrl(pickedImage: im))
                        
                                    }
                        
                    }
                }
            }
        }
     func dealWithVideo(_ result: PHPickerResult) {
          // this is the hardest case
          // there is no class that represents "a movie"
          // plus, we don't want the movie in memory, we want a file on disk
          // so ask the provider to save the data for us
          let movie = UTType.movie.identifier // "com.apple.quicktime-movie"
          let prov = result.itemProvider
          // NB we could have a Progress here if we want one
          prov.loadFileRepresentation(forTypeIdentifier: movie) { url, err in
              if let url = url {
                  // ok but there's a problem: the file wants to be deleted
                  // so I use `main.sync` to pin it down long enough to configure the presentation
                  DispatchQueue.main.sync {
                      // this type is private but I don't see how else to know it loops
                      let loopType = "com.apple.private.auto-loop-gif"
                      if prov.hasItemConformingToTypeIdentifier(loopType) {
                          print("looping movie")
                          //self.showLoopingMovie(url: url)
                      } else {
                          print("normal movie")
                         // self.showMovie(url: url)
                                    if self.galleryDictArray.count == 0{
                                        self.galleryDictArray.append(self.saveVideoPathUrl(videoURL: url as NSURL))
                                        let cell = self.eventTable.cellForRow(at: NSIndexPath(row: 0, section: 0) as IndexPath) as! empty_imageCell
                                        cell.selected_image.image = self.previewImageFromVideo(url: url as NSURL)

                                        cell.playVideoBtn.isHidden = false
                                        cell.selected_image.backgroundColor = UIColor.clear

                                        cell.imagebtn.isHidden = true
                                        cell.selected_image.backgroundColor = UIColor.clear
                        
                                    }else{
                                        self.galleryDictArray.append(self.saveVideoPathUrl(videoURL: url as NSURL))
                        
                                    }
                       
                      }
                  }
              }
          }
      }

        
        func newImageView(image:UIImage?) -> UIImageView {
            let imv = UIImageView()
            imv.backgroundColor = .black
            imv.image = image
            return imv
        }
    
    func saveImagePathUrl(pickedImage:UIImage) -> NSDictionary  {
        
        let fileManager = FileManager.default
        let documentsPath = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first
       
//        let dateFormatter = DateFormatter()
//        dateFormatter.dateFormat = "yyyyMMddhhmmss"
//
//        let filename = dateFormatter.string(from: Date()).appending(".png")
        let imagePath = documentsPath?.appendingPathComponent("\(Date().timeIntervalSince1970).png")
        imagePathUrl = imagePath
        self.isVideoEvent = false

        let imageData = pickedImage.jpegData(compressionQuality: 0.75)
        try! imageData?.write(to: imagePathUrl!)
        
        
        var galleryDict = [String:Any]()
        galleryDict["gallery_Image"] = imagePath?.absoluteString
        galleryDict["gallery_Video"] = ""
        galleryDict["isVideoSelected"] = false
       
//            let indexpathForPass = NSIndexPath(row: 0, section: 0)
//            let passCell =  table3.cellForRow(at: indexpathForPass as IndexPath)! as! imageCell
//            passCell.imageupload.image = image
        
        return galleryDict as NSDictionary
      
    }
    
    func saveVideoPathUrl(videoURL:NSURL) -> NSDictionary {
//        self.videoPathUrl = videoURL
        self.isVideoEvent = true
//            let asset = AVAsset(url: videoURL as URL)
//            let duration = asset.duration
//            let durationTime = CMTimeGetSeconds(duration)
        
//            if durationTime>20 {
//                self.showSnackBarAlert(messageStr: "Please select Video upto 20 second")
//                self.dismiss(animated: true, completion: nil)
//                return
//            }
        //let videoURL = info[UIImagePickerControllerMediaURL] as! NSURL

            // *** load video data from URL *** //
        let videoData = NSData(contentsOf: videoURL as URL)

            // *** Get documents directory path *** //
        let fileManager = FileManager.default
        let documentsPath = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first

            // *** Append video file name *** //
//                let dateFormatter = DateFormatter()
//                dateFormatter.dateFormat = "yyyyMMddhhmmss"
//
//               let filename = dateFormatter.string(from: Date()).appending(".mp4")
        let dataPath = documentsPath?.appendingPathComponent("\(Date().timeIntervalSince1970).mp4")

            // *** Write video file data to path *** //
       // videoData?.write(toFile: dataPath, atomically: false)
       
        try! videoData?.write(to: dataPath!)
        
        var galleryDict = [String:Any]()
        galleryDict["gallery_Image"] = ""
        galleryDict["gallery_Video"] = dataPath?.absoluteString
        galleryDict["isVideoSelected"] = true
        self.videoPathUrl = dataPath as NSURL?
        return galleryDict as NSDictionary
    }
}
