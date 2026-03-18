//
//  IntroVC4.swift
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


class IntroVC4: UIViewController  {

  @IBOutlet weak var gifImage: UIImageView!
  @IBOutlet weak var vwTop: UIView!
    weak var delegate: IntroViewControllerDelegate?

  override func viewDidLoad() {
      super.viewDidLoad()

    let jeremyGif = UIImage.gifImageWithName("Page4")
//
    gifImage.image = jeremyGif


//    let jeremyGif = UIImage.gifImageWithName("Page2")
//    let imageView = UIImageView(image: jeremyGif)
//    imageView.frame = CGRect(x: 0, y: 0, width: gifImage.frame.width, height: gifImage.frame.height)
//
//    gifImage = imageView
//  //  view.addSubview(imageView)





  }

  @IBAction func btnNext(_ sender:Any)
  {
    self.dismiss(animated: true)
      delegate?.didCloseIntro()

  }

  @IBAction func btnSkipTapped(_ sender: Any)
  {
      
      self.dismiss(animated: true)
      delegate?.didCloseIntro()
  }


}
