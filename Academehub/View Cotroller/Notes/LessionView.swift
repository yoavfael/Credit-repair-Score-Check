//
//  LessionView.swift
//  Academehub
//
//  Created by Pramukh on 29/06/19.
//  Copyright © 2019 Pramukh. All rights reserved.
//
import UIKit
import GoogleMobileAds



class LessionView: UIViewController,UITableViewDelegate,UITableViewDataSource {

    @IBOutlet weak var tblView:UITableView!
    @IBOutlet weak var bannerView: GADBannerView!
    
    @IBOutlet weak var height: NSLayoutConstraint!
    var arrLessionTitle: [String] = []
    var arrURL : [String] = []
    
    var interstitial: GADInterstitialAd!

    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        // White non-transucent navigatio bar, supports dark appearance
        if #available(iOS 15, *) {
            let appearance = UINavigationBarAppearance()
            appearance.configureWithOpaqueBackground()
            UINavigationBar.appearance().standardAppearance = appearance
            UINavigationBar.appearance().scrollEdgeAppearance = appearance
        }

        
        
        if UserDefaults.standard.bool(forKey: "isPurchased") == false
        {
            
            let request = GADRequest()
            GADInterstitialAd.load(withAdUnitID:AdBannerID.shared.InterstitialAd,
                                   request: request,
                                   completionHandler: { [self] ad, error in
                if let error = error {
                    print("Failed to load interstitial ad with error: \(error.localizedDescription)")
                    return
                }
                interstitial = ad
            }
            )
        }else
        {
            height.constant = 0
        }
      

         arrLessionTitle = [
        "Credit Score Estimation",
        "Debt Payoff Planner",
        "Personal Credit repair Roadmap",
        "Dispute Letter Generator",
        "Smart Loan Simulator",
        "Credit Score and Repair Checklist",

        "How to Calculate a Credit Score",
        "History’s Impact",
        "The Big Three",
        "Handling Adverse Credit",
        "The Immigrant’s Guide",
        "Free Legal Access",
        "Real-World Consequences",
        "The Repair Process",
        "Interactive Checklist",
        "The Estimator Tool"
        ]
    
        if UserDefaults.standard.bool(forKey: "isPurchased") == false {

            arrURL = [

            "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/CreditScoreCalculate.html",
            "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/DebtPayoffPlanner.html",
            "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/CreditScoreCalculate.html",
            "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/CreditDisputeGenerator.html",
            "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/loan_calculator.html",
            "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/Checklist.html",

            "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/how-to-calculate-a-credit-score/",
            "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/credit-history-affect-on-credit-score/",
            "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/acquiring-and-understanding-credit-reports-and-scores-experian-equifax-transunion/",
            "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/adverse-credit-sub-prime-credit/",
            "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/credit-score-and-credit-history-of-immigrants/",
            "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/free-annual-credit-report-3-bureau-credit-report/",
            "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/your-credit-score-and-credit-report-consequences/",
            "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/credit-repair/",
            "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/Checklist.html",
            "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/CreditScoreCalculate.html"

            ]
        }
            else {

                arrURL = [

                "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/CreditScoreCalculate.html",
                "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/DebtPayoffPlanner.html",
                "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/CreditScoreCalculate.html",
                "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/CreditDisputeGenerator.html",
                "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/loan_calculator.html",
                "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/Checklist.html",

                "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/how-to-calculate-a-credit-score/",
                "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/credit-history-affect-on-credit-score/",
                "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/acquiring-and-understanding-credit-reports-and-scores-experian-equifax-transunion/",
                "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/adverse-credit-sub-prime-credit/",
                "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/credit-score-and-credit-history-of-immigrants/",
                "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/free-annual-credit-report-3-bureau-credit-report/",
                "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/your-credit-score-and-credit-report-consequences/",
                "http://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/credit-repair/",
                "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/Checklist.html",
                "https://free-credit-report-and-score-credit-repair.nairapreneurs.com/noads/CreditScoreCalculate.html"

                ]
            }
        
        
        self.title  = "Tools & Lessons"
        
            tblView.tableFooterView = UIView()
        
        tblView.estimatedRowHeight = 60
        tblView.rowHeight = UITableView.automaticDimension
        
        
        let addButton =  UIBarButtonItem(image: UIImage(named: "Menu"), style: .plain, target: self, action: #selector(insertNewObject(_:)))
        //  let addButton = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(insertNewObject(_:)))
        //
        navigationItem.leftBarButtonItem = addButton
        
        if UserDefaults.standard.bool(forKey: "isPurchased") == false
        {
            bannerView.adUnitID = AdBannerID.shared.BannerAd
            bannerView.rootViewController = self
            let requestbanner:GADRequest = GADRequest()
            //  request.testDevices = ["b22909a8cff7e74302a9ae28e833c261"]
            bannerView?.load(requestbanner)
            
        }
        
        self.perform(#selector(loadadd), with: self, afterDelay: 5)
        
        
    }

    @objc
    func loadadd()
    {
        
        if interstitial != nil {
            interstitial.present(fromRootViewController: self)
          } else {
            print("Ad wasn't ready")
          }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
      
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    
    @objc
    func insertNewObject(_ sender: Any) {
        self.sideMenuController?.showLeftView(animated: true, completionHandler: nil)
    }
    
     func numberOfSections(in tableView: UITableView) -> Int {
        return arrLessionTitle.count
        
    }
    
    private func tableView(tableView: UITableView, estimatedHeightForRowAtIndexPath indexPath: NSIndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    private func tableView(tableView: UITableView, heightForRowAtIndexPath indexPath: NSIndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
            tblView.deselectRow(at: indexPath, animated: true)
        let vc = storyboard?.instantiateViewController(withIdentifier: "LessionDetail") as! LessionDetail
    
        vc.titlestr = arrLessionTitle[indexPath.section]
        vc.Url = arrURL[indexPath.section]
            
        navigationController?.pushViewController(vc, animated: true)
        
//        let object = ReallySimpleNoteStorage.storage.readNote(at: indexPath.row)
//        let controller = storyboard?.instantiateViewController(withIdentifier: "Update") as! ReallySimpleNoteCreateChangeViewController
//        controller.setChangingReallySimpleNote(
//            changingReallySimpleNote: object!)
//
//        //  controller.detailItem = object
//        //     controller.navigationItem.leftBarButtonItem = splitViewController?.displayModeButtonItem
//        controller.navigationItem.leftItemsSupplementBackButton = true
//
//        self.navigationController?.pushViewController(controller, animated: true)
        
        
    }
     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        //return objects.count
        return 1
    }
    
   func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath) as! LessionViewCell
        
        cell.lblTitle.text = "\(arrLessionTitle[indexPath.section])"
       cell.lblTitle.numberOfLines = 0   // important
        return cell
    }
}
