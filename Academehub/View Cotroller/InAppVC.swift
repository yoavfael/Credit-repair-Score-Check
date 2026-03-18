//
//  InAppVC.swift
// Kaaf
//
//  Created by iGeniusDev Hiren Tank 2021 on 12/09/22.
//  Copyright © 2022 iGeniusDev Hiren Tank. All rights reserved.
//

import UIKit

import StoreKit

import SafariServices
import IAPurchaseManager



class InAppVC: UIViewController {
    
    var onSubscribe : ((Bool) -> Void)?
    
  @IBOutlet weak var lblFullPrice: UILabel!
  @IBOutlet weak var lblYearPrice: UILabel!
  @IBOutlet weak var yearRound: UILabel!
  @IBOutlet weak var monthRound: UILabel!
  @IBOutlet weak var nofee: UILabel!
    @IBOutlet weak var lblnofee: UILabel!
  
  @IBOutlet weak var lblMonthPrice: UILabel!
  var btnTag = 0


    var item = SKProduct()


    //MARK: - viewDidLoad
    override func viewDidLoad()
  {
        super.viewDidLoad()

      let btnBack = UIBarButtonItem(image: UIImage(named: "cancel"), style: .plain, target: self, action: #selector(btnCancelTapped))
      navigationItem.rightBarButtonItem = btnBack


    lblYearPrice.superview?.layer.borderColor = kAppColor.cgColor
    lblYearPrice.superview?.layer.borderWidth = 3

    lblMonthPrice.superview?.layer.borderColor = kAppColor.cgColor
    lblMonthPrice.superview?.layer.borderWidth = 3

    monthRound.layer.borderColor = kAppColor.cgColor
    monthRound.layer.borderWidth = 3

    yearRound.layer.borderColor = kAppColor.cgColor
    yearRound.layer.borderWidth = 3

    monthRound.clipsToBounds = true
    monthRound.layer.masksToBounds = true

    yearRound.clipsToBounds = true
    yearRound.layer.masksToBounds = true
      
      lblnofee.superview?.layer.borderColor = kAppColor.cgColor
      lblnofee.superview?.layer.borderWidth = 3

      
      nofee.layer.borderColor = kAppColor.cgColor
      nofee.layer.borderWidth = 3
      nofee.clipsToBounds = true
      nofee.layer.masksToBounds = true
    

    btnTag = 1
    yearRound.backgroundColor = kAppColor
    monthRound.backgroundColor = UIColor.clear
      nofee.backgroundColor = UIColor.clear
    
      print("ProductsStore :",ProductsStore.shared.products)

    for i in ProductsStore.shared.products {
        
        print("ProductsStore i:",i.price)

        if i.productIdentifier == ProductsStore.shared.lifetime
        {
            lblYearPrice.text = "\(i.localizedPrice ?? "") lifetime"
        }
        if i.productIdentifier == ProductsStore.shared.monthly
        {
          lblMonthPrice.text = "\(i.localizedPrice ?? "") /month"
        }
        }
    }
    
    

  @IBAction func btnCancel(_ sender: Any)
  {
    self.dismiss(animated: true)
  }

 

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)

    }

    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
    
    }
    
  //MARK: btnBackTapped

  @objc func btnCancelTapped()
  {
    self.dismiss(animated: true)
  }

  @IBAction func btnYearTapped(_ sender: Any) 
  {
    btnTag = 1
    yearRound.backgroundColor = kAppColor
    monthRound.backgroundColor = UIColor.clear
      nofee.backgroundColor = UIColor.clear
  }
  
  @IBAction func btnMonthTapped(_ sender: Any)
  {
    btnTag = 0
    yearRound.backgroundColor = UIColor.clear
    monthRound.backgroundColor = kAppColor
      nofee.backgroundColor = UIColor.clear

  }
    
    @IBAction func btnNoFeeTapped(_ sender: Any)
    {
      btnTag = 2
        yearRound.backgroundColor = UIColor.clear
        monthRound.backgroundColor = UIColor.clear
        nofee.backgroundColor = kAppColor

    }
    
    @IBAction func btnTermOfUseTapped(_ sender: Any)
    {
        self.openWeb(contentLink: "http://better-courses.com/terms-of-service/")
    }
    
    @IBAction func btnPrivacyPolicyTapped(_ sender: Any)
    {
        self.openWeb(contentLink: "http://better-courses.com/privacypolicy/")
    }
    
    
    
    @IBAction func btnRestoreTapped(_ sender: Any)
  {

    DispatchQueue.main.async { [unowned self] in

      if NetStatus.shared.isConnected
      {


        let receiptPath = Bundle.main.appStoreReceiptURL?.path
        if FileManager.default.fileExists(atPath: receiptPath!){

          ProgressClass.shared.ShowLoading(TitleText:"Restoring")

          IAPManager.shared.restoreCompletedTransactions { (queue,error) -> Void in

            if error == nil   
            {

              print("Transactions Restore Sucessfully")
              ProductsStore.shared.handleUpdateStore()
              UserDefaults.standard.set(true, forKey: "isPurchased")
              ProgressClass.shared.Dismiss()

              ProgressClass.shared.OneButtonAlt(btnTitleCancel: "Ok", title: "", message: "Your purchases restored successfuly") { isDismiss in
                Utils.shared.receiptValidation()
                self.onSubscribe?(true)
                self.dismiss(animated: true, completion: nil)
              }
            }
            else
            {
              ProgressClass.shared.Dismiss()

              ProgressClass.shared.OneButtonAlt(btnTitleCancel: "Ok", title: "", message: "Sorry, you haven’t made any purchases in the past or your subscriptions has expired") { isDismiss in

                self.dismiss(animated: true, completion: nil)
              }
            }
          }

        }else
        {
          ProgressClass.shared.OneButtonAlt(btnTitleCancel: "Ok", title: "", message: "Sorry, you haven’t made any purchases in the past or your subscriptions has expired") { isDismiss in

            self.dismiss(animated: true, completion: nil)
          }
        }
      }else
      {

        ProgressClass.shared.ShowError(TitleText: "Connection failed, check your Internet.")
      }

    }
  }

    
    @IBAction func btnSubscribeTapped(_ sender: Any)
    {
        
        DispatchQueue.main.async { [unowned self] in
            
//            if NetStatus.shared.isConnected
//            {
               
               
              if btnTag == 0
              {
                  
                  ProgressClass.shared.ShowLoading(TitleText: "")
                  if let index = ProductsStore.shared.products.firstIndex(where: { $0.productIdentifier == ProductsStore.shared.monthly })
                    {
                        print("gratt")
                        self.purchaseProduct(skproduct: ProductsStore.shared.products[index])
                    }
              }
              else if btnTag == 1
              {
                  ProgressClass.shared.ShowLoading(TitleText: "")
                  
                  if let index = ProductsStore.shared.products.firstIndex(where: { $0.productIdentifier == ProductsStore.shared.lifetime })
                    {
                        print("gratt")
                        self.purchaseProduct(skproduct: ProductsStore.shared.products[index])
                    }
              }else if btnTag == 2
               {
                  self.dismiss(animated: true)
               }
//            }
//            else
//            {
//                
//                ProgressClass.shared.ShowError(TitleText: "Connection failed, check your Internet.")
//            }
        }
    }
    

    
    
    func purchaseProduct(skproduct : SKProduct)
    {
       
        ProgressClass.shared.ShowLoading(TitleText:"")
        
        IAPManager.shared.purchaseProduct(product: skproduct) { (error) -> Void in
            if error == nil
            {
                
                ProductsStore.shared.handleUpdateStore()
                UserDefaults.standard.set(true, forKey: "isPurchased")
                ProgressClass.shared.Dismiss()
                
                
                print("IDD :",ProductsStore.shared.lifetime)
                print("monthly :",ProductsStore.shared.monthly)
                print("SkPRo :",skproduct.productIdentifier)
                if skproduct.productIdentifier == ProductsStore.shared.lifetime
                {
                    ProgressClass.shared.OneButtonAlt(btnTitleCancel: "Ok", title: "Purchase Successful", message: "You’ve successfully purchase for lifetime access.") { isDismiss in
                        Utils.shared.receiptValidation()
                      self.dismiss(animated: true, completion: {
                        self.onSubscribe?(true)
                      })
                    }
                }
                if skproduct.productIdentifier == ProductsStore.shared.monthly
                {
                    
                   
                  ProgressClass.shared.OneButtonAlt(btnTitleCancel: "Ok", title: "Subscription Successful", message: "You’ve successfully Subscribed for Monthly") { isDismiss in

                      Utils.shared.receiptValidation()
                      self.dismiss(animated: true, completion: {
                      self.onSubscribe?(true)
                    })
                  }
                }

                
            } else
            {
                ProgressClass.shared.Dismiss()
                ProductsStore.shared.handleUpdateStore()
            }
        }
    }
    
    

    
    

    func openWeb(contentLink : String){
        let url = URL(string: contentLink)!
        let controller = SFSafariViewController(url: url)
        //   controller.preferredBarTintColor = UIColor.lightGray
        //  controller.preferredControlTintColor = UIColor.systemGroupedBackground
        controller.dismissButtonStyle = .close
        controller.configuration.barCollapsingEnabled = true
        self.present(controller, animated: true, completion: nil)
        controller.delegate = self
    }
    
}



extension InAppVC: SFSafariViewControllerDelegate
{
    func safariViewControllerDidFinish(_ controller: SFSafariViewController) {
        controller.dismiss(animated: true, completion: nil)
    }
}


