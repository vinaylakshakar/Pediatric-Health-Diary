//
//  EventCollectionVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 28/05/21.
//

import UIKit
import AVFoundation
import AVKit

class EventCollectionVC: UIViewController, UICollectionViewDelegate, UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {

    @IBOutlet weak var collectionView: UICollectionView!
    var event_id: Int64?
    var arrEventGallery = [Event_Gallery]()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    override func viewWillAppear(_ animated: Bool) {
        getEventGalley()
    }
    func getEventGalley() {
        
        self.arrEventGallery = DatabaseHelper.shareInstance.getEventGallery(event_id: event_id!)
        print("self.arrEventGallery -",self.arrEventGallery)
        collectionView.reloadData()
        
    }
    
    @IBAction func cancel_View(_ sender: Any) {
        
        self.dismiss(animated: true, completion: nil)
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
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.arrEventGallery.count
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CollectionCell", for: indexPath) as! CollectionCell
        
        let isVideoEvent = arrEventGallery[indexPath.row].isVideoSelected
        if isVideoEvent {
            cell.videothumbnail.isHidden = false
//            cell.playVideoBtn.tag = indexPath.row
//            cell.playVideoBtn.addTarget(self, action: #selector(videoTapped), for: .touchUpInside)
            let videoURL = arrEventGallery[indexPath.row].gallery_Video
            cell.imageview.image = self.previewImageFromVideo(url: URL(string: videoURL!)! as NSURL)
            print("videoURL-",videoURL!)
            //cell!.imageview.image = #imageLiteral(resourceName: "ic_launcher")
            cell.deleteBtn.tag = indexPath.row
            cell.deleteBtn.addTarget(self, action: #selector(buttonEditEventPressed), for: .touchUpInside)
        }else{
            cell.videothumbnail.isHidden = true
//            cell1.playVideoBtn.tag = indexPath.row
            let imagePath = arrEventGallery[indexPath.row].gallery_Image
            //cell1.imageview_Event.image = getImageFromDir(imagePath!)
            cell.imageview.kf.setImage(with: URL(string: imagePath!))
    //cell.selectionStyle = .none
            print("imagePath-",imagePath!)
            //cell!.imageview.image = #imageLiteral(resourceName: "ic_launcher")
            cell.deleteBtn.tag = indexPath.row
            cell.deleteBtn.addTarget(self, action: #selector(buttonEditEventPressed), for: .touchUpInside)
        }
        
        
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let isVideoEvent = arrEventGallery[indexPath.row].isVideoSelected
        if isVideoEvent {
            if let videoURL = arrEventGallery[indexPath.row].gallery_Video{
                
                let player = AVPlayer(url: URL(string: videoURL)! as URL)
                
                let playerViewController = AVPlayerViewController()
                playerViewController.player = player
                
                present(playerViewController, animated: true){
                    playerViewController.player!.play()
                }
            }
        }else{
                            let fullImageVC = self.storyboard?.instantiateViewController(identifier: "FullScreenImageVC") as! FullScreenImageVC
                            fullImageVC.ImagePathUrl = arrEventGallery[indexPath.row].gallery_Image
                            self.present(fullImageVC, animated: true, completion: nil)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
//        let layout = collectionViewLayout as! UICollectionViewFlowLayout
//        let numberOfItemsPerRow: CGFloat = 2.0; print("")
//
//        if view.frame.width == 414 && view.frame.height == 896 {
//
//            let itemWidthtop = (collectionView.bounds.width - layout.minimumLineSpacing) / numberOfItemsPerRow
//            let itemWidthdown = (collectionView.bounds.width - layout.minimumLineSpacing) / numberOfItemsPerRow
//
//            return CGSize(width: 136, height: 136)
//
//        }
//        //iphone 8
//        else if view.frame.width == 375 && view.frame.height == 667  {
//
//            let itemWidthtop = (collectionView.bounds.width - layout.minimumLineSpacing) / numberOfItemsPerRow
//            let itemWidthdown = (collectionView.bounds.width - layout.minimumLineSpacing) / numberOfItemsPerRow
//
//            return CGSize(width: 125, height: 125)
//
//        }
//        //iphone 11 pro
//
//        else if view.frame.width == 375 && view.frame.height == 812  {
//
//            let itemWidthtop = (collectionView.bounds.width - layout.minimumLineSpacing) / numberOfItemsPerRow
//            let itemWidthdown = (collectionView.bounds.width - layout.minimumLineSpacing) / numberOfItemsPerRow
//
//            return CGSize(width: 125, height: 125)
//
//        }
//
//        //iphone 8 plus
//        else if view.frame.width == 414 && view.frame.height == 736  {
//
//            let itemWidthtop = (collectionView.bounds.width - layout.minimumLineSpacing) / numberOfItemsPerRow
//            let itemWidthdown = (collectionView.bounds.width - layout.minimumLineSpacing) / numberOfItemsPerRow
//
//            return CGSize(width: 136, height: 136)
//
//        }

        
        return CGSize(width: collectionView.bounds.width/3, height: collectionView.bounds.width/3)
    }
    
    @objc func buttonEditEventPressed(sender:UIButton){
        
        //event_id:Int64,index:Int) arrEvent[indexPath.row].event_Date
        print("index-",sender.tag)
        let gallery_id = arrEventGallery[sender.tag].gallery_id
       // let index = sender.tag
        
        let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this Item?", preferredStyle: .alert)
        alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
        alertmessage.addAction(UIAlertAction(title: "Delete", style: .destructive, handler: {
            
            (alert: UIAlertAction!) -> Void in
            print("Delete Item")
            let Event_GalleryModel = Event_GalleryViewModel()
            Event_GalleryModel.gallery_id =  gallery_id
            Event_GalleryModel.event_id = self.event_id
            Event_GalleryModel.deleteEventGallery()
            self.showSnackBarAlert(messageStr: "Item Removed from gallery.")
            self.getEventGalley()
            
        }))

        self.present(alertmessage, animated: true, completion: nil)

    }

}
