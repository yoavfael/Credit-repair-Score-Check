//
//  LessionDetail.swift
//  Academehub
//
//  Created by Pramukh on 02/07/19.
//  Copyright © 2019 Pramukh. All rights reserved.
//
import UIKit
import WebKit
import MBProgressHUD


class LessionDetail: UIViewController,WKUIDelegate  {
    
  
    @IBOutlet weak var vwweb:UIView!
    @IBOutlet var webView: WKWebView!
    var boxView = UIView()
    var titlestr: String?
    var Url: String?
     var progressbar:MBProgressHUD = MBProgressHUD()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        
        let url = URL(string: Url!)!
        
        print("url",url)
     //   webView.load(URLRequest(url: url))
        webView.allowsBackForwardNavigationGestures = true
        
        DispatchQueue.main.async {
            guard let url = URL(string: self.Url!) else { return }
            self.webView.load(URLRequest(url: url))
        }
        
        self.title = titlestr
        
        progressbar = MBProgressHUD.init(view: view)
        view.addSubview(progressbar)
        
//        let addButton =  UIBarButtonItem(image: UIImage(named: "Menu"), style: .plain, target: self, action: #selector(insertNewObject(_:)))
//        //  let addButton = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(insertNewObject(_:)))
//        //
//        navigationItem.leftBarButtonItem = addButton
        //
        //
        //        view.backgroundColor = UIColor.black
        //        addSavingPhotoView()
        //
        //        //Custom button to test this app
        //        let button = UIButton(frame: CGRect(x: 20, y: 20, width: 20, height: 20))
        //        button.backgroundColor = UIColor.red
        //        button.addTarget(self, action: Selector(("buttonAction:")), for: UIControl.Event.touchUpInside)
        //
        //        view.addSubview(button)
        
        
     
//        bannerView.adUnitID = AdBannerID.shared.BannerAd
//        bannerView.rootViewController = self
//        let request:GADRequest = GADRequest()
//      //  request.testDevices = ["b22909a8cff7e74302a9ae28e833c261",kGADSimulatorID]
//        bannerView?.load(request)
        
    }
    
    
    
    @objc
    func insertNewObject(_ sender: Any) {
        self.sideMenuController?.showLeftView(animated: true, completionHandler: nil)
    }
    
    func webView(_ webView: WKWebView, didCommit navigation: WKNavigation!) {
        print("Start loading")
        
        progressbar.show(animated: true)
        
    }
    
    
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        print("End loading")
        progressbar.hide(animated: true)
        
        
    }
    
    override func loadView() {
        
        
        let webConfiguration = WKWebViewConfiguration()
        webView = WKWebView(frame: .zero, configuration: webConfiguration)
        webView.uiDelegate = self
        view = webView
        
        
       // webView = WKWebView()
       // webView.navigationDelegate = self
       // view = webView
    }
    
}

