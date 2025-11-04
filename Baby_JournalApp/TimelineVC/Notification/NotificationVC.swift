//
//  NotificationVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 17/02/21.
//

import UIKit
import AVFoundation
import AVKit

class NotificationVC: UIViewController {
    

    @IBOutlet weak var table: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        table.delegate = self
        table.dataSource = self
    }
    
    override func viewDidAppear(_ animated: Bool) {
//        playVideoWithNavigation()
    }

    @IBAction func back_View(_ sender: Any) {
        
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)

        let VC = storyBoard.instantiateViewController(withIdentifier: "NotificationVC") as! NotificationVC
        self.navigationController?.popViewController(animated: true)

    }
    

}

extension NotificationVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 2
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        return 294
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        playVideoWithNavigation()
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "NotificationCell", for: indexPath) as! NotificationCell
        
         return cell
    }
    
    func playVideoWithNavigation(){
        let targetTime:CMTime = CMTimeMake(value: 10, timescale: 1)////Video start

         let path = Bundle.main.path(forResource: "video", ofType:"m4v")
        let player = AVPlayer(url: URL(fileURLWithPath: path!))
        let playerController = AVPlayerViewController()
        playerController.player = player
        present(playerController, animated: true) {
            player.seek(to: targetTime)
            player.currentItem?.forwardPlaybackEndTime = CMTimeMake(value: 15, timescale: 1)//Video stop
            player.play()


    
    
       }

   }

}
