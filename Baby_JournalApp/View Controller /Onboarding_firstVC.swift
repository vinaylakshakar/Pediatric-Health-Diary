//
//  Onboarding_firstVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 05/02/21.
//

import UIKit
import AVKit
import AVFoundation
import CoreData

class Onboarding_firstVC: UIViewController {
    
    @IBOutlet weak var label: UILabel!
    @IBOutlet weak var view2: UIView!
    var playerlayer = AVPlayerLayer()
    var asset: AVAsset!
    @IBOutlet weak var playVideoBtn: UIButton!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        label.text = "Welcome to the\nexciting journey\ncall Motherhood!"
        label.textColor = UIColor.systemPink
        //vinay here-
        //label.layer.shadowColor = UIColor.systemPink.cgColor
//        label.layer.shadowRadius = 3.0
//        label.layer.shadowOpacity = 1.0
//        label.layer.shadowOffset = CGSize(width: 4, height: 4)
        label.layer.masksToBounds = false
        // Do any additional setup after loading the view.
        NotificationCenter.default.addObserver(self, selector: #selector(videoDidEnd), name:
        NSNotification.Name.AVPlayerItemDidPlayToEndTime, object: nil)
    }
    override func viewDidAppear(_ animated: Bool) {
//        playVideoWithNavigation()
        //vinay here-
       // playVideo()
    }

    func playVideo() {
        
        self.playVideoBtn.isHidden = true
        label.isHidden = true
        let targetTime:CMTime = CMTimeMake(value: 10, timescale: 1)////Video start

        let player = AVPlayer(url: URL(fileURLWithPath: Bundle.main.path(forResource: "video_new", ofType: "mp4")!))
        playerlayer = AVPlayerLayer(player: player)
        playerlayer.frame = self.view.bounds
        playerlayer.videoGravity = .resizeAspect
        view2.layer.addSublayer(playerlayer)
        player.play()


//        player.seek(to: targetTime)
//        player.currentItem?.forwardPlaybackEndTime = CMTimeMake(value: 15, timescale: 1)//Video stop

        
   }
    
    override func viewWillTransition(to size: CGSize, with coordinator: UIViewControllerTransitionCoordinator) {
        playerlayer.frame = CGRect(x: 0, y: 0, width: size.width, height: size.height)
        print("viewWillTransition")
    }
    func playVideoWithNavigation(){
        let targetTime:CMTime = CMTimeMake(value: 10, timescale: 1)////Video start

        guard let path = Bundle.main.path(forResource: "video_new", ofType:"mp4") else {
            return
        }
        let player = AVPlayer(url: URL(fileURLWithPath: path))
        let playerController = AVPlayerViewController()
        playerController.player = player
        present(playerController, animated: true) {
            playerController.videoGravity = .resizeAspectFill

            player.seek(to: targetTime)
            player.currentItem?.forwardPlaybackEndTime = CMTimeMake(value: 15, timescale: 1)//Video stop
            player.play()
        }

    }
    
    @IBAction func playAgainBtn(_ sender: UIButton) {
        playerlayer.removeFromSuperlayer()
        playVideo()
        print("video play again")
    }
    
    @objc func videoDidEnd(notification: NSNotification) {
       print("video ended")
        label.isHidden = false
        self.playVideoBtn.isHidden = false
    }
    
    @IBAction func next_view(_ sender: Any) {
        
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

        let VC = storyBoard.instantiateViewController(withIdentifier: "Onboarding_SecondVC") as! Onboarding_SecondVC
//        self.navigationController?.pushViewController(VC, animated: true)
        transitionVc(vc: VC, duration: 0.3, type: .fromRight)
    }
    
}






extension UIViewController {
func transitionVc(vc: UIViewController, duration: CFTimeInterval, type: CATransitionSubtype) {
    let customVcTransition = vc
    let transition = CATransition()
    transition.duration = duration
    transition.type = CATransitionType.push
    transition.subtype = type
    transition.timingFunction = CAMediaTimingFunction(name: CAMediaTimingFunctionName.easeInEaseOut)
    view.window!.layer.add(transition, forKey: kCATransition)
    self.navigationController?.pushViewController(customVcTransition, animated: false)

}}
