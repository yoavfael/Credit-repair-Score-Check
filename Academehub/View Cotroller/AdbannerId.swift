//
//  AdbannerId.swift
//  Academehub
//
//  Created by Pramukh on 21/05/20.
//  Copyright © 2020 Pramukh. All rights reserved.
//

import Foundation
import AVKit

class AdBannerID
{
    static let shared = AdBannerID()
     var BannerAd = "ca-app-pub-2464178949346037/3933045612"
     var InterstitialAd = "ca-app-pub-2464178949346037/2545061882"
     var FeedUrl = "https://academehub.com/NewsFeedIOS/creditRepair_check_NewsFeed.txt"
    var AdId = "ca-app-pub-2464178949346037~4017925653"
    var AppOpenId = "ca-app-pub-2464178949346037/8918898542"
    var APPId = "1658269626"
     private init() {}
    
    var player = AVAudioPlayer()

    func startBackgroundMusic() {

      let url = Bundle.main.url(forResource: "Learning", withExtension: "mp3")
      player = try! AVAudioPlayer(contentsOf: url!)
             player.numberOfLoops =  -1 // set your count here
             player.play()

        }

     func stopBacngroundMusic()
    {
      player.stop()
    }
    
}
