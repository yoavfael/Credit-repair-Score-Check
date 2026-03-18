//
//  NewsFeed.swift
//  Academehub
//
//  Created by Pramukh on 22/10/19.
//  Copyright © 2019 Pramukh. All rights reserved.
//

import UIKit


class NewsFeed: UIViewController  {

    @IBOutlet weak var tvFeed:UITextView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        self.title = "News Feed"
     
        let addButton =  UIBarButtonItem(image: UIImage(named: "Menu"), style: .plain, target: self, action: #selector(insertNewObject(_:)))
        
        navigationItem.leftBarButtonItem = addButton
        
        if let url = URL(string:AdBannerID.shared.FeedUrl) {
        do {
            let contents = try String(contentsOf: url)
            print(contents)
            
           // let richText = try NSAttributedString(url: url, options: [:], documentAttributes: nil)
           tvFeed.text = contents
        } catch {
            // contents could not be loaded
        }
    } else {
    // the URL was bad!
    }
        
    }
    
    @objc
    func insertNewObject(_ sender: Any) {
        self.sideMenuController?.showLeftView(animated: true, completionHandler: nil)
    }
}
