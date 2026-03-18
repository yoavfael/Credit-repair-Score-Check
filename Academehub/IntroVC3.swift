//
//  IntroVC3.swift
//  Academehub
//
//  Created by Hiren Tank on 21/02/23.
//  Copyright © 2023 Pramukh. All rights reserved.
//

import UIKit
import WebKit
import MBProgressHUD
import GoogleMobileAds
import SafariServices
import SDWebImage


class IntroVC3: UIViewController  {

  @IBOutlet weak var gifImage: UIImageView!
  @IBOutlet weak var vwTop: UIView!
    weak var delegate: IntroViewControllerDelegate?


  override func viewDidLoad() {
      super.viewDidLoad()

    let jeremyGif = UIImage.gifImageWithName("Page3")
//
    gifImage.image = jeremyGif


//    let jeremyGif = UIImage.gifImageWithName("Page2")
//    let imageView = UIImageView(image: jeremyGif)
//    imageView.frame = CGRect(x: 0, y: 0, width: gifImage.frame.width, height: gifImage.frame.height)
//
//    gifImage = imageView
//  //  view.addSubview(imageView)





  }


  @IBAction func btnNext(_ sender:UIButton)
  {

    if sender.tag == 0
    {
      let vc = storyboard?.instantiateViewController(withIdentifier: "IntroReminder") as! IntroReminder
        vc.delegate = delegate
      self.navigationController?.pushViewController(vc, animated: true)

    }else
    {
      let vc = storyboard?.instantiateViewController(withIdentifier: "IntroVC4") as! IntroVC4
        vc.delegate = delegate
      self.navigationController?.pushViewController(vc, animated: true)


    }

  }

  @IBAction func btnSkipTapped(_ sender: Any)
  {
      
      self.dismiss(animated: true)
      delegate?.didCloseIntro()
  }



}
