//
//  EventVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 05/02/21.
//

import UIKit
import AssetsLibrary
import AVKit
import AVFoundation
import Kingfisher
import PhotosUI



class EventVC: UIViewController, UITableViewDelegate, UITableViewDataSource,UIActionSheetDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate, UITextFieldDelegate {
    

    
    @IBOutlet weak var cross: UIButton!
    @IBOutlet weak var addnewevent: UIButton!
    @IBOutlet weak var table2: UITableView!
    @IBOutlet weak var table1: UITableView!
    var viewcontroller = editEventDrawer()
    @IBOutlet weak var viw1: UIView!
    @IBOutlet weak var view2: UIView!
    var imagePicker = UIImagePickerController()
    @IBOutlet weak var backblur_View: UIButton!
    @IBOutlet weak var eventTable: UITableView!
    var playerlayer = AVPlayerLayer()
    var asset: AVAsset!
    var arrEvent = [Event]()
    var imagePathUrl : URL?
    var chooseEventArray = ["Prenatal Photos!","Gender Reveal Celebration!","Baby Shower!!","Sip and See Party"]
    @IBOutlet weak var editEventLable: UILabel!
    var isEditEvent = false
    var EditIndexValue = 0
    var videoPathUrl: NSURL?
    var isVideoEvent : Bool?
    var isFromTimeLine = false
    var isEditFromTimeLine = false
    var EditTimeLineDict = [String:Any]()
    var galleryDictArray = [NSDictionary]()
    var imageViews = [UIImageView]()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if !_APP_MANAGER.isEventPosted {
            let VC = self.storyboard?.instantiateViewController(withIdentifier: "Event_EmptyVC") as! Event_EmptyVC
            self.navigationController?.pushViewController(VC, animated: false)
        }
//      table3.delegate = self
//      table3.dataSource = self
        table1.delegate = self
        table1.dataSource = self
        viw1.isHidden = true
        self.backblur_View.isHidden = true
        //self.container.isHidden = true
        eventTable.delegate = self
        eventTable.dataSource = self
        eventTable.separatorStyle = UITableViewCell.SeparatorStyle.none
        view2.isHidden = true
        let nib1 = UINib(nibName: "EventCell", bundle: nil)
        eventTable.register(nib1, forCellReuseIdentifier: "EventCell")


    }
    override func viewWillAppear(_ animated: Bool) {
        
        if isFromTimeLine {
            self.showTimeLinePopup()
        }else{
            getEventData()
        }
        
    }
    
    
    func showTimeLinePopup()  {
        if isEditFromTimeLine {
            setEditLayoutForTimeLine(editDictionary: EditTimeLineDict as NSDictionary)
        }else{
            self.addEvent(self)
        }
    }
    
    func setEditLayoutForTimeLine(editDictionary:NSDictionary) {
        table1.reloadData()
        self.isEditEvent = true
        self.addEvent(self.addnewevent!)
        
        let indexpathForPass = NSIndexPath(row: 0, section: 0)
        let passCell =  table1.cellForRow(at: indexpathForPass as IndexPath)! as! empty_imageCell
    
        passCell.eventTitleTxt.text = editDictionary["event_Title"] as? String
        
        
        let indexpathForDateCell = NSIndexPath(row: 1, section: 0)
        let DateCell =  table1.cellForRow(at: indexpathForDateCell as IndexPath)! as! DateCell
        
        DateCell.datefld.text = editDictionary["event_Date"] as? String
        
        
        let indexpathForTimeCell = NSIndexPath(row: 2, section: 0)
        let TimeCell =  table1.cellForRow(at: indexpathForTimeCell as IndexPath)! as! TimeCell
        
        TimeCell.time_fld.text = editDictionary["event_Time"] as? String
        
//        let indexpathForEvent = NSIndexPath(row: index, section: 0)
//        let EventPassCell =  eventTable.cellForRow(at: indexpathForEvent as IndexPath)! as! EventCell
//        passCell.selected_image.image = EventPassCell.imageview_Event.image
        
        let isVideoEvent = editDictionary["isVideoEvent"] as? Bool
        if isVideoEvent! {
            passCell.playVideoBtn.isHidden = false
            videoPathUrl = URL(string: editDictionary["event_Video"] as! String) as NSURL?
            self.isVideoEvent = isVideoEvent
//            let videoURL = EventData.event_Video
//            passCell.imageview_Event.image = self.previewImageFromVideo(url: URL(string: videoURL!)! as NSURL)
            
            let cell = table1.cellForRow(at: NSIndexPath(row: 0, section: 0) as IndexPath) as! empty_imageCell
            cell.selected_image.image = self.previewImageFromVideo(url: videoPathUrl!)
            cell.imagebtn.backgroundColor = UIColor.clear
            cell.imagebtn.setImage(nil, for: .normal)
            //cell.imagebtn.isHidden = true
            //cell.selected_image.backgroundColor = UIColor.clear
        }else{
            passCell.playVideoBtn.isHidden = true
            imagePathUrl = URL(string: editDictionary["event_Image"] as! String)
            self.isVideoEvent = isVideoEvent
//            let imagePath = arrEvent[indexPath.row].event_Image
//            passCell.imageview_Event.kf.setImage(with: URL(string: imagePath!))
//
//            print("imagePath-",imagePath!)
            let cell = table1.cellForRow(at: NSIndexPath(row: 0, section: 0) as IndexPath) as! empty_imageCell
            cell.selected_image.kf.setImage(with: imagePathUrl)
            cell.imagebtn.backgroundColor = UIColor.clear
            cell.imagebtn.setImage(nil, for: .normal)
            //cell.imagebtn.isHidden = true
            //cell.selected_image.backgroundColor = UIColor.clear
            
        }
    }
    
    func getEventData() {
        
        self.arrEvent = DatabaseHelper.shareInstance.getEventData()
        self.arrEvent = arrEvent.sorted(by: { $0.event_id > $1.event_id })
        if arrEvent.count == 0 {
            let VC = self.storyboard?.instantiateViewController(withIdentifier: "Event_EmptyVC") as! Event_EmptyVC
            self.navigationController?.pushViewController(VC, animated: false)
        }
        else{
            eventTable.reloadData()
        }
        
    }

    @IBAction func save(_ sender: Any) {
        
        if isEditEvent {
            editEvet()
        
        }else{
            createEvent()
        }
        
    }
    
    func createEvent() {
        print("galleryDictArray-",galleryDictArray)
        
        let indexpathForPass = NSIndexPath(row: 0, section: 0)
        let passCell =  table1.cellForRow(at: indexpathForPass as IndexPath)! as! empty_imageCell

        
        guard passCell.selected_image.image != nil  else{
            self.showSnackBarAlert(messageStr: "Please select Event Image or video")
            return
        }
        
        guard let EventtTitle = passCell.eventTitleTxt.text, EventtTitle.trimmingCharacters(in: .whitespaces).count > 0 else {
            self.showSnackBarAlert(messageStr: "Please enter Event title")
            return
        }
        
        let indexpathForDateCell = NSIndexPath(row: 1, section: 0)
        let DateCell =  table1.cellForRow(at: indexpathForDateCell as IndexPath)! as! DateCell
        
        guard let SelectedDate = DateCell.datefld.text, SelectedDate.trimmingCharacters(in: .whitespaces).count > 0 else {
            self.showSnackBarAlert(messageStr: "Please select Event Date")
            return
        }
        
        let indexpathForTimeCell = NSIndexPath(row: 2, section: 0)
        let TimeCell =  table1.cellForRow(at: indexpathForTimeCell as IndexPath)! as! TimeCell
        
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
        
        self.showSnackBarAlert(messageStr: "EVENT CREATED SUCCESSFULLY")
       // passCell.imagebtn.isHidden = false
        viw1.isHidden = true
        backblur_View.isHidden = true
        addnewevent.isHidden = false
        self.tabBarController?.tabBar.isHidden = false
        getEventData()
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
        
    }

    
    func editEvet() {
        
        let indexpathForPass = NSIndexPath(row: 0, section: 0)
        let passCell =  table1.cellForRow(at: indexpathForPass as IndexPath)! as! empty_imageCell

        
        guard passCell.selected_image.image != nil  else{
            self.showSnackBarAlert(messageStr: "Please select Event Image or video")
            return
        }
        
        guard let EventtTitle = passCell.eventTitleTxt.text, EventtTitle.trimmingCharacters(in: .whitespaces).count > 0 else {
            self.showSnackBarAlert(messageStr: "Please enter Event title")
            return
        }
        
        let indexpathForDateCell = NSIndexPath(row: 1, section: 0)
        let DateCell =  table1.cellForRow(at: indexpathForDateCell as IndexPath)! as! DateCell
        
        guard let SelectedDate = DateCell.datefld.text, SelectedDate.trimmingCharacters(in: .whitespaces).count > 0 else {
            self.showSnackBarAlert(messageStr: "Please select Event Date")
            return
        }
        
        let indexpathForTimeCell = NSIndexPath(row: 2, section: 0)
        let TimeCell =  table1.cellForRow(at: indexpathForTimeCell as IndexPath)! as! TimeCell
        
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
        
        if isFromTimeLine {
            let babyid = EditTimeLineDict["baby_id"] as? Int64
            let event_id = EditTimeLineDict["event_id"] as? Int64
            print(babyid!,event_id!)
            EventModel.baby_id = babyid
            EventModel.event_id = event_id
        }else{
            let EventData = arrEvent[EditIndexValue]
            EventModel.baby_id = EventData.baby_id
            EventModel.event_id = EventData.event_id
        }
        
        EventModel.editEventInfo()
        self.updateGalleryImages(event_id: EventModel.event_id!)
        
        
    }
    
    func updateGalleryImages(event_id:Int64) {
        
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
        
        self.showSnackBarAlert(messageStr: "EVENT UPDATED SUCCESSFULLY")
        isEditEvent = false
        
        viw1.isHidden = true
        backblur_View.isHidden = true
        addnewevent.isHidden = false
        self.tabBarController?.tabBar.isHidden = false
        getEventData()
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
        
        
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == eventTable {
            
            return arrEvent.count

        }
        else if tableView == table1 {
            return 3
        }
        else if tableView == table2 {
            return 4
        }
//        else if tableView == table3 {
//            return 4
//        }
        return Int(CGFloat())
    }
    
    func getImageFromDir(_ imageName: String) -> UIImage? {

        if let documentsUrl = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first {
            let fileURL = documentsUrl.appendingPathComponent(imageName)
            do {
                let imageData = try Data(contentsOf: fileURL)
                return UIImage(data: imageData)
            } catch {
                print("Not able to load image")
            }
        }
        return nil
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
    
    
    @objc func videoTapped(sender: UIButton) {
        
        print("button tapped")
        
        if let videoURL = arrEvent[sender.tag].event_Video{
            
            let player = AVPlayer(url: URL(string: videoURL)! as URL)
            
            let playerViewController = AVPlayerViewController()
            playerViewController.player = player
            
            present(playerViewController, animated: true){
                playerViewController.player!.play()
            }
        }

        
    }
    
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView == eventTable {

            let cell1 = tableView.dequeueReusableCell(withIdentifier: "EventCell", for: indexPath) as! EventCell

            //cell1.imageview.image = #imageLiteral(resourceName: "Image-2")
            cell1.event_Title.text = arrEvent[indexPath.row].event_Title
            cell1.event_Date.text = arrEvent[indexPath.row].event_Date
            
            let isVideoEvent = arrEvent[indexPath.row].isVideoEvent
            if isVideoEvent {
                cell1.playVideoBtn.isHidden = false
                cell1.playVideoBtn.isUserInteractionEnabled = false
//                cell1.playVideoBtn.tag = indexPath.row
//                cell1.playVideoBtn.addTarget(self, action: #selector(videoTapped), for: .touchUpInside)
                let videoURL = arrEvent[indexPath.row].event_Video
                cell1.imageview_Event.image = self.previewImageFromVideo(url: URL(string: videoURL!)! as NSURL)
            }else{
                cell1.playVideoBtn.isHidden = true
                cell1.playVideoBtn.tag = indexPath.row
                let imagePath = arrEvent[indexPath.row].event_Image
                //cell1.imageview_Event.image = getImageFromDir(imagePath!)
                cell1.imageview_Event.kf.setImage(with: URL(string: imagePath!))
                cell1.selectionStyle = .none
                print("imagePath-",imagePath!)
            }
            
            cell1.editEventBtn.tag = indexPath.row
            cell1.editEventBtn.addTarget(self, action: #selector(buttonEditEventPressed), for: .touchUpInside)
            
            return cell1
        }
        
        else if tableView == table1 {
            
            let cell = tableView.dequeueReusableCell(withIdentifier: "empty_imageCell")

            if indexPath.row == 0 {
                let cell1 = tableView.dequeueReusableCell(withIdentifier: "empty_imageCell", for: indexPath) as! empty_imageCell
                cell1.choose_Btn.addTarget(self, action: #selector(newView), for: .touchUpInside)
                cell1.imagebtn.addTarget(self, action: #selector(OpenGallery), for: .touchUpInside)
                
               return cell1

            }
            else if indexPath.row == 1 {
                let cell2 = tableView.dequeueReusableCell(withIdentifier: "DateCell", for: indexPath) as! DateCell
                let formatter = DateFormatter()
                formatter.dateStyle = .medium
                formatter.timeStyle = .none
                formatter.dateFormat = "MMMM dd, yyyy"
                //datefld.text = formatter.string(from: sender.date)
                cell2.datefld.text = formatter.string(from: NSDate() as Date)
               return cell2

            }
            else if indexPath.row == 2 {
                let cell3 = tableView.dequeueReusableCell(withIdentifier: "TimeCell", for: indexPath) as! TimeCell
                //cell3.time_fld.text = ""
                let Timeformatter = DateFormatter()
                Timeformatter.dateFormat = "hh:mm a"
                cell3.time_fld.text = Timeformatter.string(from: NSDate() as Date)
               return cell3

            }
            


            return cell!


        }
        else if tableView == table2 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "photosCell")
            
            if indexPath.row == 0 {
                
                let cell1 = tableView.dequeueReusableCell(withIdentifier: "photosCell") as! photosCell

                return cell1

            }
            else if indexPath.row == 1 {
                let cell2 = tableView.dequeueReusableCell(withIdentifier: "GenderCell") as! GenderCell
                return cell2

            }
            else if indexPath.row == 2 {
                let cell3 = tableView.dequeueReusableCell(withIdentifier: "BabyShowerCell") as! BabyShowerCell
                
                return cell3

            }
            else if indexPath.row == 3 {
                let cell4 = tableView.dequeueReusableCell(withIdentifier: "Sip_SeePartyCell") as! Sip_SeePartyCell
                
                return cell4

            }
            
            return cell!

        }
//        else if tableView == table3 {
//            let cell = tableView.dequeueReusableCell(withIdentifier: "imageCell")
//
//            if indexPath.row == 0 {
//
//                let cell1 = tableView.dequeueReusableCell(withIdentifier: "imageCell") as! imageCell
//                cell1.imagebtn.addTarget(self, action: #selector(action1), for: .touchUpInside)
//
//                return cell1
//
//            }
//            else if indexPath.row == 1 {
//                let cell2 = tableView.dequeueReusableCell(withIdentifier: "DateCell") as! DateCell
//                return cell2
//
//            }
//            else if indexPath.row == 2 {
//                let cell3 = tableView.dequeueReusableCell(withIdentifier: "TimeCell") as! TimeCell
//
//                return cell3
//
//            }
//            else if indexPath.row == 3 {
//                let cell4 = tableView.dequeueReusableCell(withIdentifier: "SaveInfoCell") as! SaveInfoCell
//                cell4.save.addTarget(self, action: #selector(buttonClick), for: .touchUpInside)
//                return cell4
//
//            }
//
//            return cell!
//
//        }
        
        return UITableViewCell()
    }
    
    
    @objc func buttonClick() {
        addnewevent.isHidden = false
        view2.isHidden = true
       // container.isHidden = true
        backblur_View.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    
    @IBAction func cross(_ sender: Any) {
        backblur_View.isHidden = true
       // container.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

    }
    @IBAction func cross_list(_ sender: Any) {
        
        
        if isFromTimeLine {
            addnewevent.isHidden = true
            view2.isHidden = true
            viw1.isHidden = false
            self.tabBarController?.tabBar.isHidden = false
        }else{
            addnewevent.isHidden = false

            view2.isHidden = true
            backblur_View.isHidden = true
            self.tabBarController?.tabBar.isHidden = false
        }
        

    }
    @IBAction func cross_Action(_ sender: Any) {
        
        self.view.endEditing(true)
        self.isEditEvent = false
       // container.isHidden = true
        addnewevent.isHidden = false
        viw1.isHidden = true
        backblur_View.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }

    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        if tableView == eventTable {
            return 327

        }
        else if tableView == table1 {
            if indexPath.row == 0 {
                return 231

            }
            else {
                return 49
            }

        }
        else if tableView == table2 {
            return 50
        }
//        else if tableView == table3 {
//
//            if indexPath.row == 0 {
//                return 231
//
//            }
//            else if indexPath.row == 3 {
//                return 190
//            }
//            else {
//                return 49
//            }
//
//        }
        
        return CGFloat()
        
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if tableView == eventTable {
           // buttonEditEventPressed(event_id: arrEvent[indexPath.row].event_id, index: indexPath.row)
            
//            let isVideoEvent = arrEvent[indexPath.row].isVideoEvent
//            if !isVideoEvent {
//                let fullImageVC = self.storyboard?.instantiateViewController(identifier: "FullScreenImageVC") as! FullScreenImageVC
//                fullImageVC.ImagePathUrl = arrEvent[indexPath.row].event_Image
//                self.present(fullImageVC, animated: true, completion: nil)
//            }
            
            let event_id = arrEvent[indexPath.row].event_id
            let VC = self.storyboard?.instantiateViewController(identifier: "EventCollectionVC") as! EventCollectionVC
            VC.event_id = event_id
            self.present(VC, animated: true, completion: nil)
        
//            let event_id = arrEvent[indexPath.row].event_id
//            let eventGallery = DatabaseHelper.shareInstance.getEventGallery(event_id: event_id)
//
//            if eventGallery.count>0 {
//                let VC = self.storyboard?.instantiateViewController(identifier: "EventCollectionVC") as! EventCollectionVC
//                VC.event_id = event_id
//                self.present(VC, animated: true, completion: nil)
//            }
            
            
           
            
        }
        else if tableView == table2 {
            addnewevent.isHidden = true
            view2.isHidden = true
            viw1.isHidden = false
            
            let cell1 = table1.cellForRow(at: NSIndexPath(row: 0, section: 0) as IndexPath) as! empty_imageCell
           cell1.eventTitleTxt.text = chooseEventArray[indexPath.row]
           print("select event-",cell1.eventTitleTxt.text!)
        }
        
    }
    
    @objc func newView() {
        addnewevent.isHidden = true
        view2.isHidden = false
        viw1.isHidden = true
    }
    
    
    @objc func ActionSave(){
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

        let VC = storyBoard.instantiateViewController(withIdentifier: "InfoVC") as! InfoVC
//        self.navigationController?.pushViewController(VC, animated: true)
        transitionVc2(vc: VC, duration: 0.3, type: .fromRight)

    }
    
    func deleteItemFromPath(fileUrl:URL) {
        do {
            try FileManager.default.removeItem(at: fileUrl)
            print("deleted file:",fileUrl)
        } catch {
            print("Could not delete file: \(error)")
        }
    }
    
    @objc func buttonEditEventPressed(sender:UIButton){
        
        //event_id:Int64,index:Int) arrEvent[indexPath.row].event_Date
        let event_id = arrEvent[sender.tag].event_id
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
                let EventModel = EventViewModel()
                EventModel.event_id =  event_id
                
                let isVideoEvent = self.arrEvent[index].isVideoEvent
                if isVideoEvent {
                    let Url = URL(string: self.arrEvent[index].event_Video!)
                    self.deleteItemFromPath(fileUrl: Url!)
                }else{
                    let Url = URL(string: self.arrEvent[index].event_Image!)
                    self.deleteItemFromPath(fileUrl: Url!)
                }
                EventModel.deleteEvent()
                self.showSnackBarAlert(messageStr: "EVENT DELETED SUCCESSFULLY")
                self.getEventData()
                
            }))

            self.present(alertmessage, animated: true, completion: nil)
            
            

        })
        saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")
       let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
        {
            (alert: UIAlertAction!) -> Void in
            print("Edit")
            
            self.isEditEvent = true
            self.addEvent(self.addnewevent!)
            self.setEditEvetLayout(index: index)
//            self.backblur_View.isHidden = false
//            self.container.isHidden = false
//            self.tabBarController?.tabBar.isHidden = true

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

    func setEditEvetLayout(index: Int)  {
        
        EditIndexValue = index
        let EventData = arrEvent[index]
        
        let indexpathForPass = NSIndexPath(row: 0, section: 0)
        let passCell =  table1.cellForRow(at: indexpathForPass as IndexPath)! as! empty_imageCell
    
        passCell.eventTitleTxt.text = EventData.event_Title
        
        
        let indexpathForDateCell = NSIndexPath(row: 1, section: 0)
        let DateCell =  table1.cellForRow(at: indexpathForDateCell as IndexPath)! as! DateCell
        
        DateCell.datefld.text = EventData.event_Date
        
        
        let indexpathForTimeCell = NSIndexPath(row: 2, section: 0)
        let TimeCell =  table1.cellForRow(at: indexpathForTimeCell as IndexPath)! as! TimeCell
        
        TimeCell.time_fld.text = EventData.event_Time
        
        let indexpathForEvent = NSIndexPath(row: index, section: 0)
        let EventPassCell =  eventTable.cellForRow(at: indexpathForEvent as IndexPath)! as! EventCell
        passCell.selected_image.image = EventPassCell.imageview_Event.image
        
        let isVideoEvent = EventData.isVideoEvent
        if isVideoEvent {
            passCell.playVideoBtn.isHidden = false
            videoPathUrl = URL(string: EventData.event_Video!) as NSURL?
            self.isVideoEvent = isVideoEvent
//            let videoURL = EventData.event_Video
//            passCell.imageview_Event.image = self.previewImageFromVideo(url: URL(string: videoURL!)! as NSURL)
        }else{
            passCell.playVideoBtn.isHidden = true
            imagePathUrl = URL(string: EventData.event_Image!)
            self.isVideoEvent = isVideoEvent
            passCell.imagebtn.backgroundColor = UIColor.clear
            passCell.imagebtn.setImage(nil, for: .normal)
//            let imagePath = arrEvent[indexPath.row].event_Image
//            passCell.imageview_Event.kf.setImage(with: URL(string: imagePath!))
//
//            print("imagePath-",imagePath!)
        }
    }
    

    @IBAction func addEvent(_ sender: Any) {
        
        if isEditEvent {
            editEventLable.text = "Edit Event  "
            
        }else{
            editEventLable.text = "New Event  "

            table1.reloadData()
            
        }
        addnewevent.isHidden = true
        self.view2.isHidden = true
        self.backblur_View.isHidden = false
        self.viw1.isHidden = false
        
        self.tabBarController?.tabBar.isHidden = true
//        viewcontroller.container.isHidden = true
        
    }
    
//    @IBAction func action(_ sender: UIPanGestureRecognizer) {
//
//        let translation = sender.translation(in: self.container).y
//
//            if sender.state == .began || sender.state == .changed{
//                if translation < 0{
//
//                    if height.constant >= 90 && height.constant < 654 {
//
//                        UIView.animate(withDuration: 0.2) {
//                        self.height.constant -= translation/20
//                        self.container.layoutIfNeeded()
//                       }
//                    }
//                }
//                else {
//                    if height.constant >= 90 && height.constant <= 654{
//
//                    UIView.animate(withDuration: 0.2){
//                        self.height.constant -= translation/20
//                        self.container.layoutIfNeeded()
//                    }
//
//                }
//              }
//            }
//            if sender.state == .ended {
//                if translation < 0{
//                    UIView.animate(withDuration: 0.2) {
//                    self.height.constant = 654
//                    self.container.layoutIfNeeded()
//                   }
//
//                }
//                else {
//                    UIView.animate(withDuration: 0.2){
//                        self.height.constant = 90
//                        self.container.layoutIfNeeded()
//                    }
//
//                }
//                if height.constant < 90 {
//                    height.constant = 90
//                }
//                else if height.constant > 654{
//                    height.constant = 654
//                }
//
//            }
//
//    }
    
    
    @objc func action1() {
        OpenGallery()
    }
    
    @objc func OpenGallery() {

        imagePicker.delegate = self
        let optionMenu = UIAlertController(title: nil, message: "Add Photo or Video", preferredStyle: .actionSheet)

        let galleryAction = UIAlertAction(title: "Gallery", style: .default, handler:{
            (alert: UIAlertAction!) -> Void in
           // self.addImageOnTapped()
            self.pickPhotos()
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
            imagePicker.mediaTypes = ["public.image", "public.movie"]
            imagePicker.allowsEditing = true

            self.present(imagePicker, animated: true, completion: nil)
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
            
            let cell = table1.cellForRow(at: NSIndexPath(row: 0, section: 0) as IndexPath) as! empty_imageCell
             cell.selected_image.image = userPickedImage
             cell.playVideoBtn.isHidden = true
          
                cell.imagebtn.isHidden = true
                cell.selected_image.backgroundColor = UIColor.clear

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
            let cell = table1.cellForRow(at: NSIndexPath(row: 0, section: 0) as IndexPath) as! empty_imageCell
            cell.selected_image.image = self.previewImageFromVideo(url: videoURL)

            cell.playVideoBtn.isHidden = false
            cell.selected_image.backgroundColor = UIColor.clear

            cell.imagebtn.isHidden = true
            cell.selected_image.backgroundColor = UIColor.clear
//            cell.imagebtn.isHidden = true
        }
        picker.dismiss(animated: true, completion: nil)
    }

    

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {

        imagePicker.dismiss(animated: true, completion: nil)

    }


}

extension EventVC:PHPickerViewControllerDelegate {
    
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
                                        let cell = self.table1.cellForRow(at: NSIndexPath(row: 0, section: 0) as IndexPath) as! empty_imageCell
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
                                        let cell = self.table1.cellForRow(at: NSIndexPath(row: 0, section: 0) as IndexPath) as! empty_imageCell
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
    

