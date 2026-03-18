//
//  LeftViewController.swift
//  OmniBoard
//
//  Created by ShriHari on 11/5/18.
//  Copyright © 2018 iGeniusDev. All rights reserved.
//

import UIKit

class LeftViewController:UITableViewController{
    var ImageArr:[String] = []
    var DetailArr:[String] = []

    
    override func viewDidLoad() {
        super.viewDidLoad()
        
      //  ImageArr = ["menu_home","F.png","E.png","D.png","C.png","B.png","A.png","menu_logout"]
        DetailArr = [
        "Home",
        "Course Lessons",
        "Notes",
        "Reminder",
        "News Feed",
        "Privacy Policy",
        "Share App",
        "Rate Us"
        ]
        
//        tableView.contentInset = UIEdgeInsets(top: 44.0, left: 0.0, bottom: 44.0, right: 0.0)
    }
    
    override var prefersStatusBarHidden: Bool {
        return true
    }
    
    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .default
    }
    
    override var preferredStatusBarUpdateAnimation: UIStatusBarAnimation {
        return .fade
    }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 9
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.row == 0{
           let cell = tableView.dequeueReusableCell(withIdentifier: "HeaderCell", for: indexPath) as! CustomCell
            cell.lblLeftTitle.text = "WELCOME"
            return cell
        }
        else{
        let cell = tableView.dequeueReusableCell(withIdentifier: "DetailCell", for: indexPath) as! CustomCell
           
            cell.lblLeftDetail.text = DetailArr[indexPath.row-1]
//            if indexPath.row == 8{
//                if(UserDefaults.standard.string(forKey: "Roles") == ""){
//                    cell.isHidden = true
//            }
//                else{
//                    cell.isHidden = false
//                }
//            }
        return cell
        }
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if(UIDevice.current.userInterfaceIdiom == UIUserInterfaceIdiom.pad){
            return indexPath.row == 0 ? 100:70
        }
        else{
         return indexPath.row == 0 ? 70:50
        }
        
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let mainViewController = self.sideMenuController as! MainViewController
        Utils.shared.isMenu = true
        
        if indexPath.row == 1 {
             let navigationController = mainViewController.rootViewController as!UINavigationController
            let vc0 = self.storyboard?.instantiateViewController(withIdentifier: "ViewController") as! ViewController
            navigationController.pushViewController(vc0, animated: true)
        mainViewController.hideLeftView(animated: true, delay: 0.0, completionHandler: nil)
      }
        else if indexPath.row == 2 {
            let navigationController = mainViewController.rootViewController as!UINavigationController
            let vc0 = self.storyboard?.instantiateViewController(withIdentifier: "LessionView") as! LessionView
            navigationController.pushViewController(vc0, animated: true)
            mainViewController.hideLeftView(animated: true, delay: 0.0, completionHandler: nil)
        }
            
         else if indexPath.row == 3 {
            let navigationController = mainViewController.rootViewController as!UINavigationController
            let vc0 = self.storyboard?.instantiateViewController(withIdentifier: "MasterViewController") as! MasterViewController
            navigationController.pushViewController(vc0, animated: true)
            mainViewController.hideLeftView(animated: true, delay: 0.0, completionHandler: nil)
        }
        
        else if indexPath.row == 4 {
            let navigationController = mainViewController.rootViewController as!UINavigationController
            let vc0 = self.storyboard?.instantiateViewController(withIdentifier: "ReminderView") as! ReminderView
            navigationController.pushViewController(vc0, animated: true)
            mainViewController.hideLeftView(animated: true, delay: 0.0, completionHandler: nil)
        }else if indexPath.row == 5{
            let navigationController = mainViewController.rootViewController as!UINavigationController
            let vc0 = self.storyboard?.instantiateViewController(withIdentifier: "NewsFeed") as! NewsFeed
            navigationController.pushViewController(vc0, animated: true)
            mainViewController.hideLeftView(animated: true, delay: 0.0, completionHandler: nil)
        }
        else if indexPath.row == 6{
            if let url = URL(string: "https://academehub.com/privacy-policy/") {
                UIApplication.shared.open(url)
            }
        }
        else if indexPath.row == 7 {

            let appURL = "https://apps.apple.com/app/id\(AdBannerID.shared.APPId)"
            let text = "Check out this amazing app!"

            let activityVC = UIActivityViewController(
                activityItems: [text, appURL],
                applicationActivities: nil
            )

            if let popoverController = activityVC.popoverPresentationController {
                popoverController.sourceView = self.view
            }

            present(activityVC, animated: true)
        }
        else if(indexPath.row == 8){
            if let url = URL(string: "itms-apps://ax.itunes.apple.com/WebObjects/MZStore.woa/wa/viewContentsUserReviews?type=Purple+Software&id=\(AdBannerID.shared.APPId)"){
                UIApplication.shared.open(url)
            }
        }
            
       /*    else if indexPath.row == 2 {
            let navigationController = mainViewController.rootViewController as!UINavigationController
            let vc0 = self.storyboard?.instantiateViewController(withIdentifier: "WorkVC") as! WorkVC
            navigationController.pushViewController(vc0, animated: true)
            mainViewController.hideLeftView(animated: true, delay: 0.0, completionHandler: nil)
        }
            
        else if indexPath.row == 3 {
             let navigationController = mainViewController.rootViewController as!UINavigationController
            let vc1 = self.storyboard?.instantiateViewController(withIdentifier: "LiveCampaignVC") as! LiveCampaignVC
            navigationController.pushViewController(vc1, animated: true)
             mainViewController.hideLeftView(animated: true, delay: 0.0, completionHandler: nil)
        }
        else if indexPath.row == 4{
             let navigationController = mainViewController.rootViewController as!UINavigationController
            let vc2 = self.storyboard?.instantiateViewController(withIdentifier: "CompaignProfileVC") as! CompaignProfileVC
            navigationController.pushViewController(vc2, animated: true)
            mainViewController.hideLeftView(animated: true, delay: 0.0, completionHandler: nil)
        }
        else if  indexPath.row == 5{
             let navigationController = mainViewController.rootViewController as!UINavigationController
            let vc3 = self.storyboard?.instantiateViewController(withIdentifier: "CampaignPerformanceVC") as! CampaignPerformanceVC
            navigationController.pushViewController(vc3, animated: true)
            mainViewController.hideLeftView(animated: true, delay: 0.0, completionHandler: nil)
        }
        else if indexPath.row == 6{
             let navigationController = mainViewController.rootViewController as!UINavigationController
            let vc4 = self.storyboard?.instantiateViewController(withIdentifier: "ContentApprovalVC") as! ContentApprovalVC
            navigationController.pushViewController(vc4, animated: true)
            mainViewController.hideLeftView(animated: true, delay: 0.0, completionHandler: nil)
        }
        else if indexPath.row == 7{
             let navigationController = mainViewController.rootViewController as!UINavigationController
            let vc5 = self.storyboard?.instantiateViewController(withIdentifier: "CheckListVC") as! CheckListVC
            navigationController.pushViewController(vc5, animated: true)
            mainViewController.hideLeftView(animated: true, delay: 0.0, completionHandler: nil)
        }
        else if indexPath.row == 8{
            UserDefaults.standard.removeObject(forKey: "Key1")
            UserDefaults.standard.removeObject(forKey: "Key2")
            let navigationController = mainViewController.rootViewController as! UINavigationController
           // let vc6 = self.storyboard?.instantiateViewController(withIdentifier: "LoginViewController") as! LoginViewController
            //navigationController.popToViewController(vc6, animated: true)
            navigationController.popToRootViewController(animated: true)
            mainViewController.hideLeftView(animated: true, delay: 0.0, completionHandler: nil)
        }
        */
    }

}
