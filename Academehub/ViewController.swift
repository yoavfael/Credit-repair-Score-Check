//
//  ViewController.swift
//  Academehub
//
//  Created by Pramukh on 22/06/19.
//  Copyright © 2019 Pramukh. All rights reserved.
//

import UIKit
import WebKit
import MBProgressHUD
import GoogleMobileAds
import SafariServices
import LGSideMenuController

protocol IntroViewControllerDelegate: AnyObject {
    func didCloseIntro()
}


class ViewController: UIViewController,UITextViewDelegate, SFSafariViewControllerDelegate,LGSideMenuDelegate,IntroViewControllerDelegate {

    @IBOutlet weak var bannerView: GADBannerView!
    @IBOutlet weak var VwScroll:UIScrollView!
    @IBOutlet weak var VwInner:UIView!
    @IBOutlet weak var txtView:UITextView!
    
    var boxView = UIView()
    var progressbar:MBProgressHUD = MBProgressHUD()
    
    var iMinSessions = 3
    var iTryAgainSessions = 6
    
    var iMinShareSessions = 2
    @IBOutlet weak var height: NSLayoutConstraint!
    
    
    
    func is_ipad() -> Bool {
        
        if (UIDevice.current.userInterfaceIdiom == UIUserInterfaceIdiom.pad)
        {
        return true
        }
        else
        {
        return false
        }
    }
    
    func didCloseIntro() {
        
        if UserDefaults.standard.bool(forKey: "isPurchased") == false
        {
          let vc = storyboard?.instantiateViewController(withIdentifier: "InAppVC") as! InAppVC
          vc.modalPresentationStyle = .fullScreen
          self.present(vc, animated: true, completion: nil)
          vc.onSubscribe = { onSubscribe in
              
              if onSubscribe
              {
                  self.bannerView.isHidden = true
                  
                  self.viewDidLoad()
                  
              }
          }
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    
        txtView.isScrollEnabled = false
        txtView.textContainerInset = .zero
        txtView.textContainer.lineFragmentPadding = 0
     
        txtView.isScrollEnabled = false
        txtView.delegate = self
        
        if !UserDefaults.standard.bool(forKey: "hasFunctionBeenCalled") {
            rateMe()
            shareIt()
             
                    UserDefaults.standard.set(true, forKey: "hasFunctionBeenCalled")
                }

    
       // ShowActivityView()
        
     //    let url = URL(string: "https://online-voice-recorder.com/")!
       // let url = URL(string: "http://how-to-make-money-working-from-home.nairapreneurs.com/")!
       // webView.load(URLRequest(url: url))
      //  webView.allowsBackForwardNavigationGestures = true
      
        
//        let font = UIFont(name: "Helvetica", size: 30)!
//        UINavigationBar.appearance().titleTextAttributes = [NSAttributedString.Key.font: font]
//
        
        self.title = "Home"
        
        let addButton =  UIBarButtonItem(image: UIImage(named: "Menu"), style: .plain, target: self, action: #selector(insertNewObject(_:)))
        //  let addButton = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(insertNewObject(_:)))
//
      navigationItem.leftBarButtonItem = addButton
        
   
        
        let btnInApp = UIBarButtonItem(image:UIImage(named:"buy"), style: .plain, target: self, action: #selector(btnInAppTapped))
        navigationItem.rightBarButtonItem = btnInApp
      
     
      
      // adjustUITextViewHeight(arg: txtView)
       
        
        //VwScroll.contentSize = CGSize(width: VwScroll.frame.width, height: 2000)
//        if #available(iOS 11.0, *) {
//            VwScroll.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentBehavior.never
//        } else {
//            // Fallback on earlier versions
//        }
    
//        var frame:CGRect = self.txtView.frame;
//        frame.size.height = self.txtView.contentSize.height;
//        txtView.sizeToFit()
//        self.txtView.frame = frame;
        
      //  if #available(iOS 11.0, *) {
       //     VwScroll.contentInsetAdjustmentBehavior = .never//
      //  }
        
//        let screenHeight = UIScreen.main.bounds.height
//        bannerView.frame = CGRect(x: 0, y: screenHeight - 50,width: UIScreen.main.bounds.width , height: 50)
//
//         bannerView.adUnitID = "ca-app-pub-9899053840432642/2336051744"
     
//        var frame = self.txtView.frame
//        frame.size.height = self.txtView.contentSize.height
//
//        self.txtView.frame = frame
        
         //  VwScroll.isUserInteractionEnabled = true
      
        
        loadContent()
        
      
        if UserDefaults.standard.bool(forKey: "isPurchased") == false
        {
            bannerView.isHidden = false
            bannerView.adUnitID = AdBannerID.shared.BannerAd
          bannerView.rootViewController = self
            let request:GADRequest = GADRequest()
            //   request.testDevices = ["b22909a8cff7e74302a9ae28e833c261",kGADSimulatorID]
           bannerView?.load(request)
        }else
        {
            bannerView.isHidden = true
            height.constant = 0
        }
        
    

      if UserDefaults.standard.bool(forKey: "FirstLaunch") == false
      {

          let vc = storyboard?.instantiateViewController(withIdentifier: "IntroVC1") as! IntroVC1
          vc.delegate = self
         // self.navigationController?.present(vc, animated: true)
          let navController = UINavigationController(rootViewController: vc) //Add navigation controller
          navController.modalPresentationStyle = .fullScreen
      navController.navigationBar.isHidden = true
         
          self.present(navController, animated: true, completion: nil)
          UserDefaults.standard.set(true, forKey: "FirstLaunch")

      }else{
          
          if UserDefaults.standard.bool(forKey: "isPurchased") == false && Utils.shared.isMenu == false
          {
              
              DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                  
                  let vc = self.storyboard?.instantiateViewController(withIdentifier: "InAppVC") as! InAppVC
                  vc.modalPresentationStyle = .fullScreen
                  self.present(vc, animated: true, completion: nil)
                  vc.onSubscribe = { onSubscribe in
                      
                      if onSubscribe
                      {
                          self.bannerView.isHidden = true
                          self.height.constant = 0
                          self.viewDidLoad()
                          
                      }
                  }
              }
          }
      }
    }
    
    
    @objc func btnInAppTapped()
    {

      let vc = storyboard?.instantiateViewController(withIdentifier: "InAppVC") as! InAppVC
      vc.modalPresentationStyle = .fullScreen
      self.present(vc, animated: true, completion: nil)

    }
    
    func loadContent()
    {
        
      txtView.text = "Credit rating, Credit score and 3 bureau credit report \n\nWelcome to the Credit score and Credit repair Full Guide. This course is designed to be your roadmap to financial freedom. Think of your credit score as your “financial passport”—it determines where you can live, what you can drive, and how much you will pay for your dreams. \n\nCredit Score:  It is a 3-digit number (300-850) that tells lenders how likely you are to pay them back. (not to be confused with Credit Rating, which is an assessment for businesses or governments)\n\nBeyond Lessons: Your Interactive Toolkit \n\nThis is more than just a reading course. To give you the highest possible value, we have integrated a suite of professional tools you can use immediately:\n\nCredit Score Estimation: Simulate your score to see where you stand right now. \n\nDebt Payoff Planner: Don’t guess your way out of debt. Use our Debt Payoff Planner to input your balances and interest rates. \n\nPersonal Credit repair Roadmap: A customized plan based on your unique financial situation, based on the credit score calculation. \n\nDispute Letter Generator: Automatically create professional, legal letters to fix errors on your report. \n\nSmart Loan Simulator: See exactly how much a better score will save you on your next car or home. \n\nCredit Score and Repair Checklist: A step-by-step tracker to ensure you never miss a critical task. \n\nIn this course, we won’t just talk about theories, we will give you the exact tools to take action. \n\nWhat You Will Learn \n\nEach lesson is short and optimized for your mobile screen. Here is what we will cover: \n\nHow to Calculate a credit score: We will break down the “Secret Formula” (FICO) and the five factors that control your score. \n\nHistory’s Impact: You will see exactly how your past financial actions move your score up or down. \n\nThe Big Three: We will introduce you to Experian, Equifax, and TransUnion, the companies that hold your data. \n\nHandling Adverse Credit: We will cover strategies for rebuilding when your credit is “subprime” or damaged. \n\nThe Immigrant’s Guide: You will learn how to build a credit history from scratch if you are new to the country. \n\nFree Legal Access: We will show you how to get your official credit reports for free by law (Free annual credit reports). \n\nReal-World Consequences: We will calculate the thousands of dollars you can save by moving from a “Poor” to a “Good” score. \n\nThe Repair Process: We will teach you how to find errors and use professional dispute techniques to clean your report. \n\nInteractive Checklist: You will receive a step-by-step guide to keep your progress on track. \n\nThe Estimator Tool: You will use our simulation tool to see where your score stands today."
        
        
        
       // var attributedText: NSMutableAttributedString = NSMutableAttributedString(string: txtView.text)

        let normalFont = UIFont(name: "HelveticaNeue", size: is_ipad() ? 23 : 17)!
        let attributedText = NSMutableAttributedString(
            string: txtView.text,
            attributes: [.font: normalFont]
        )
        
        let boldFont = UIFont(name: "HelveticaNeue-Bold", size: is_ipad() ? 23 : 17)!
        
        // 🔹 Text you want to make bold
        let boldString = "Credit rating, Credit score and 3 bureau credit report"

        // 🔹 Find range
        let range = (txtView.text as NSString).range(of: boldString)

        if range.location != NSNotFound {
            attributedText.addAttribute(.font, value: boldFont, range: range)
        }

       
        let boldString1 = "Beyond Lessons: Your Interactive Toolkit"

        // 🔹 Find range
        let range1 = (txtView.text as NSString).range(of: boldString1)

        if range1.location != NSNotFound {
            attributedText.addAttribute(.font, value: boldFont, range: range1)
        }
       

        let boldString2 = "What You Will Learn"

        // 🔹 Find range
        let range2 = (txtView.text as NSString).range(of: boldString2)

        if range2.location != NSNotFound {
            attributedText.addAttribute(.font, value: boldFont, range: range2)
        }
       
        
        if UserDefaults.standard.bool(forKey: "isPurchased") == false
        {
            
            let toolkitLinks: [(String,String)] = [
            ("Credit Score Estimation", "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/CreditScoreCalculate.html"),
            ("Debt Payoff Planner", "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/DebtPayoffPlanner.html"),
            ("Personal Credit repair Roadmap", "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/CreditScoreCalculate.html"),
            ("Dispute Letter Generator", "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/CreditDisputeGenerator.html"),
            ("Smart Loan Simulator", "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/loan_calculator.html"),
            ("Credit Score and Repair Checklist", "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/Checklist.html")
            ]

            for item in toolkitLinks {
                let range = (attributedText.string as NSString).range(of: item.0)
                if range.location != NSNotFound {
                    attributedText.addAttributes([
                        .font: boldFont,
                        .link: URL(string: item.1)!
                    ], range: range)
                }
            }
            
            
            let font = UIFont(name: "HelveticaNeue-Bold", size: is_ipad() ? 25 : 17)!

            attributedText.addAttributes([
                .font: font,
                .link: URL(string: "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/how-to-calculate-a-credit-score/")!
            ], range: (txtView.text as NSString).range(of: "How to Calculate a Credit Score"))

            attributedText.addAttributes([
                .font: font,
                .link: URL(string: "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/credit-history-affect-on-credit-score/")!
            ], range: (txtView.text as NSString).range(of: "History’s Impact"))

            attributedText.addAttributes([
                .font: font,
                .link: URL(string: "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/acquiring-and-understanding-credit-reports-and-scores-experian-equifax-transunion/")!
            ], range: (txtView.text as NSString).range(of: "The Big Three"))

            attributedText.addAttributes([
                .font: font,
                .link: URL(string: "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/adverse-credit-sub-prime-credit/")!
            ], range: (txtView.text as NSString).range(of: "Handling Adverse Credit"))

            attributedText.addAttributes([
                .font: font,
                .link: URL(string: "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/credit-score-and-credit-history-of-immigrants/")!
            ], range: (txtView.text as NSString).range(of: "The Immigrant’s Guide"))

            attributedText.addAttributes([
                .font: font,
                .link: URL(string: "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/free-annual-credit-report-3-bureau-credit-report/")!
            ], range: (txtView.text as NSString).range(of: "Free Legal Access"))

            attributedText.addAttributes([
                .font: font,
                .link: URL(string: "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/your-credit-score-and-credit-report-consequences/")!
            ], range: (txtView.text as NSString).range(of: "Real-World Consequences"))

            attributedText.addAttributes([
                .font: font,
                .link: URL(string: "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/credit-repair/")!
            ], range: (txtView.text as NSString).range(of: "The Repair Process"))

            attributedText.addAttributes([
                .font: font,
                .link: URL(string: "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/Checklist.html")!
            ], range: (txtView.text as NSString).range(of: "Interactive Checklist"))
            
            attributedText.addAttributes([
                .font: font,
                .link: URL(string: "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/CreditScoreCalculate.html")!
            ], range: (txtView.text as NSString).range(of: "The Estimator Tool"))
        }
        else
        {
            
            
            let toolkitLinks: [(String,String)] = [
            ("Credit Score Estimation", "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/CreditScoreCalculate.html"),
            ("Debt Payoff Planner", "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/DebtPayoffPlanner.html"),
            ("Personal Credit repair Roadmap", "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/CreditScoreCalculate.html"),
            ("Dispute Letter Generator", "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/CreditDisputeGenerator.html"),
            ("Smart Loan Simulator", "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/loan_calculator.html"),
            ("Credit Score and Repair Checklist", "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/Checklist.html")
            ]

            for item in toolkitLinks {
                let range = (attributedText.string as NSString).range(of: item.0)
                if range.location != NSNotFound {
                    attributedText.addAttributes([
                        .font: boldFont,
                        .link: URL(string: item.1)!
                    ], range: range)
                }
            }
            let font = UIFont(name: "HelveticaNeue-Bold", size: is_ipad() ? 25 : 17)!

            attributedText.addAttributes([
                .font: font,
                .link: URL(string: "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/how-to-calculate-a-credit-score/")!
            ], range: (txtView.text as NSString).range(of: "How to Calculate a Credit Score"))

            attributedText.addAttributes([
                .font: font,
                .link: URL(string: "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/credit-history-affect-on-credit-score/")!
            ], range: (txtView.text as NSString).range(of: "History’s Impact"))

            attributedText.addAttributes([
                .font: font,
                .link: URL(string: "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/acquiring-and-understanding-credit-reports-and-scores-experian-equifax-transunion/")!
            ], range: (txtView.text as NSString).range(of: "The Big Three"))

            attributedText.addAttributes([
                .font: font,
                .link: URL(string: "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/adverse-credit-sub-prime-credit/")!
            ], range: (txtView.text as NSString).range(of: "Handling Adverse Credit"))

            attributedText.addAttributes([
                .font: font,
                .link: URL(string: "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/credit-score-and-credit-history-of-immigrants/")!
            ], range: (txtView.text as NSString).range(of: "The Immigrant’s Guide"))

            attributedText.addAttributes([
                .font: font,
                .link: URL(string: "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/free-annual-credit-report-3-bureau-credit-report/")!
            ], range: (txtView.text as NSString).range(of: "Free Legal Access"))

            attributedText.addAttributes([
                .font: font,
                .link: URL(string: "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/your-credit-score-and-credit-report-consequences/")!
            ], range: (txtView.text as NSString).range(of: "Real-World Consequences"))

            attributedText.addAttributes([
                .font: font,
                .link: URL(string: "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/credit-repair/")!
            ], range: (txtView.text as NSString).range(of: "The Repair Process"))

            attributedText.addAttributes([
                .font: font,
                .link: URL(string: "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/Checklist.html")!
            ], range: (txtView.text as NSString).range(of: "Interactive Checklist"))
            
            attributedText.addAttributes([
                .font: font,
                .link: URL(string: "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/CreditScoreCalculate.html")!
            ], range: (txtView.text as NSString).range(of: "The Estimator Tool"))
        }

       txtView.attributedText = attributedText
        
        
        txtView.sizeToFit()
        txtView.layoutIfNeeded()
        
        var frame = txtView.frame
        frame.size.height = frame.size.height + 50
        txtView.frame = frame

        VwScroll.contentSize = CGSize(width: VwScroll.frame.width, height: txtView.frame.maxY + 50)
        VwInner.frame.size.height = txtView.frame.maxY + 50
        VwScroll.contentSize = CGSize(width: VwScroll.frame.width, height: VwInner.frame.height)
    }

    

  func willHideLeftView(_ leftView: UIView, sideMenuController: LGSideMenuController) {
    self.bannerView.isHidden = false
  }

  func didHideLeftView(_ leftView: UIView, sideMenuController: LGSideMenuController) {
    self.bannerView.isHidden = false
  }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
      
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    
    func safariViewControllerDidFinish(_ controller: SFSafariViewController) {
        controller.dismiss(animated: true, completion: nil)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        
        loadContent()
        
     //   VwScroll.contentSize = CGSize(width: VwScroll.frame.width, height: is_ipad() ? 1800 : 1700)
        
        VwScroll.isUserInteractionEnabled = true
        
        if UserDefaults.standard.bool(forKey: "isPurchased") == true
        {
            bannerView.isHidden = true
            height.constant = 0
        }
        
        
        
      var music = UserDefaults.standard.bool(forKey: "Music")

       if music
       {
         AdBannerID.shared.startBackgroundMusic()
       }
    }
    
    func textView(_ textView: UITextView, shouldInteractWith URL: URL, in characterRange: NSRange, interaction: UITextItemInteraction) -> Bool {
        
        
        print("greare")
        DispatchQueue.main.asyncAfter(deadline: .now()) {
                
//                 let controller = SFSafariViewController(url: URL)
//                 self.present(controller, animated: true, completion: nil)
//                 controller.delegate = self
            
         //   print("dd :",characterRange.startIndex)
               
             
            let vc = self.storyboard?.instantiateViewController(withIdentifier: "LessionDetail") as! LessionDetail
            let strString = ((textView.text)! as NSString).lineRange(for: characterRange)
            var str = textView.text
            vc.titlestr = str![characterRange]
            vc.Url = URL.absoluteString
            self.navigationController?.pushViewController(vc, animated: true)
            
             }
        
       // UIApplication.shared.open(URL)
        return false
    }
    
    override func viewDidLayoutSubviews() {
        print("ViewDid Layout Subviews Called")
      //  VwScroll.contentSize = CGSize(width: 400, height: 2000)
        
      //  VwScroll.contentSize = CGSize(width: VwScroll.frame.width, height: is_ipad() ? 1800 : 1600)
    }
    
    func rateMe() {
        var neverRate = UserDefaults.standard.bool(forKey: "neverRate")
        var numLaunches = UserDefaults.standard.integer(forKey: "numLaunches") + 1
        print("Number Launch:",numLaunches)
        if (!neverRate && (numLaunches == iMinSessions || numLaunches >= (iMinSessions + 1)))
        {
           print("If Called")
            showRateMe()
            numLaunches = iMinSessions + 1
        }
        UserDefaults.standard.set(numLaunches, forKey: "numLaunches")
    }
    
    func showRateMe() {
        let alert = UIAlertController(title: "Rate Us", message: "It’s great to see you here, using our free app again and again! Would you please help us with a 5 star rating?", preferredStyle: UIAlertController.Style.alert)
        alert.addAction(UIAlertAction(title: "Rate ", style: UIAlertAction.Style.default, handler: { alertAction in
            UIApplication.shared.openURL(NSURL(string : "itms-apps://ax.itunes.apple.com/WebObjects/MZStore.woa/wa/viewContentsUserReviews?type=Purple+Software&id=\(AdBannerID.shared.APPId)")! as URL)
            UserDefaults.standard.set(true, forKey: "neverRate")
            alert.dismiss(animated: true, completion: nil)
        }))
        alert.addAction(UIAlertAction(title: "No Thanks", style: UIAlertAction.Style.default, handler: { alertAction in
            UserDefaults.standard.set(true, forKey: "neverRate")
            alert.dismiss(animated: true, completion: nil)
            self.didCloseIntro()
        }))
        alert.addAction(UIAlertAction(title: "Maybe Later", style: UIAlertAction.Style.default, handler: { alertAction in
            UserDefaults.standard.set(true, forKey: "neverRate")
            alert.dismiss(animated: true, completion: nil)
            self.didCloseIntro()
        }))
        self.present(alert, animated: true, completion: nil)
    }
    
    func shareIt(){
        var neverRate = UserDefaults.standard.bool(forKey: "neverRateShare")
        var numLaunches = UserDefaults.standard.integer(forKey: "numLaunchesShare") + 1
        print("Number Launch:",numLaunches)
        if (!neverRate && (numLaunches == iMinShareSessions || numLaunches >= (iMinShareSessions + 1)))
        {
            print("If Called")
            ShowShareIt()
            numLaunches = iMinShareSessions + 1
        }
        UserDefaults.standard.set(numLaunches, forKey: "numLaunchesShare")
    }
    
    
    func ShowShareIt(){
        let alert = UIAlertController(title: "Share app ", message: "Thanks for using our free app, can you think of one of your friends that will like it too?", preferredStyle: UIAlertController.Style.alert)
        
        alert.addAction(UIAlertAction(title: "Ok", style: UIAlertAction.Style.default, handler: { alertAction in
            alert.dismiss(animated: true, completion: nil)
            self.ShowActivityView()
            
        }))
        
        alert.addAction(UIAlertAction(title: "Close", style: UIAlertAction.Style.default, handler: { alertAction in
            alert.dismiss(animated: true, completion: nil)
            self.didCloseIntro()
        }))
        self.present(alert, animated: true, completion: nil)
    }
    
    func ShowActivityView(){
        // text to share
        let text = "http://itunes.apple.com/app/id\(AdBannerID.shared.APPId)"
        
        // set up activity view controller
        let textToShare = [ text ]
        let activityViewController = UIActivityViewController(activityItems: textToShare, applicationActivities: nil)
        activityViewController.popoverPresentationController?.sourceView = self.view // so that iPads won't crash
        
        // exclude some activity types from the list (optional)
        activityViewController.excludedActivityTypes = [ UIActivity.ActivityType.airDrop, UIActivity.ActivityType.postToFacebook ]
        UserDefaults.standard.set(true, forKey: "neverRateShare")
        // present the view controller
        self.present(activityViewController, animated: true, completion: nil)
    }
    
    func adjustUITextViewHeight(arg : UITextView)
    {
        
        print("Adjust TextView Height")
       arg.translatesAutoresizingMaskIntoConstraints = true
        arg.sizeToFit()
        arg.isScrollEnabled = false
        arg.textAlignment = NSTextAlignment.justified
    }
    
    

    @objc
    func insertNewObject(_ sender: Any) {
      self.bannerView.isHidden = true
      self.sideMenuController?.delegate = self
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
    
    
    
   
}

extension String {
    subscript(_ range: NSRange) -> String {
        let start = self.index(self.startIndex, offsetBy: range.lowerBound)
        let end = self.index(self.startIndex, offsetBy: range.upperBound)
        let subString = self[start..<end]
        return String(subString)
    }
    
   
}
