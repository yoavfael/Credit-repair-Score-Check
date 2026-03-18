//
//  ProgressClass.swift
//  Auditionsadda
//
//  Created by iGeniusDev Mac on 05/06/21.
//
import Foundation
import SwiftUI
import UIKit
import SCLAlertView

class ProgressClass
{
    static let shared = ProgressClass()
     
    func Dismiss()
    {
        ProgressHUD.dismiss()
    }
     func ShowLoading(TitleText:String)
    {
        var TitleText = TitleText
        TitleText =  NSLocalizedString(TitleText, comment: TitleText)
        ProgressHUD.animationType = .circleStrokeSpin
        ProgressHUD.colorStatus = kAppColor
        ProgressHUD.colorAnimation = kAppColor
        ProgressHUD.colorHUD = UIColor.white
        ProgressHUD.fontStatus = UIFont(name: "ProximaNova-SemiBold", size: 24) ??  UIFont.boldSystemFont(ofSize: UIDevice.current.userInterfaceIdiom == .phone ? 16 : 24)
        ProgressHUD.show(TitleText, interaction: false)
    }
     
     
    func ShowSuccess(TitleText:String)
    {
        ProgressHUD.animationType = .circleStrokeSpin
        ProgressHUD.colorStatus = kAppColor
        ProgressHUD.colorAnimation = kAppColor
        ProgressHUD.colorHUD = UIColor.white
        ProgressHUD.fontStatus = UIFont(name: "ProximaNova-SemiBold", size: 24) ??  UIFont.boldSystemFont(ofSize: UIDevice.current.userInterfaceIdiom == .phone ? 16 : 24)
        ProgressHUD.showSucceed(TitleText, interaction: false)
        
    }
     
     func ShowError(TitleText:String)
    {
        self.Dismiss()
        let alertView = SCLAlertView(appearance: Utils.shared.Appearance)
        alertView.iconTintColor = UIColor.white
        
        alertView.addButton(NSLocalizedString("Ok", comment: "Ok"), backgroundColor: kAppColor, textColor: UIColor.white) {
            }
        DispatchQueue.main.async {
            alertView.showError("", subTitle: NSLocalizedString(TitleText, comment: TitleText) ,colorStyle: 0x113983) // Warning
            }
    }
     func ShowProgress(Progress:Float)
    {
        // view.endEditing(true)
        ProgressHUD.animationType = .circleStrokeSpin
        ProgressHUD.colorStatus =  kAppColor
        ProgressHUD.colorAnimation =  kAppColor
        ProgressHUD.colorProgress = kAppColor
        ProgressHUD.colorHUD = UIColor.white
        ProgressHUD.fontStatus = UIFont(name: "ProximaNova-SemiBold", size: 24) ??  UIFont.boldSystemFont(ofSize: UIDevice.current.userInterfaceIdiom == .phone ? 16 : 24)
        //ProgressHUD.showProgress(CGFloat(Progress), interaction: false)
        ProgressHUD.showProgress("", CGFloat(Progress), interaction: false)
        
    }
   func ShowProgress(Progress:Float,title:String)
  {
      // view.endEditing(true)
      ProgressHUD.animationType = .circleStrokeSpin
      ProgressHUD.colorStatus =  kAppColor
      ProgressHUD.colorAnimation =  kAppColor
      ProgressHUD.colorProgress =  kAppColor
      ProgressHUD.colorHUD = UIColor.white
      ProgressHUD.fontStatus = UIFont(name: "ProximaNova-SemiBold", size: 24) ?? UIFont.boldSystemFont(ofSize: UIDevice.current.userInterfaceIdiom == .phone ? 16 : 24)
      //ProgressHUD.showProgress(CGFloat(Progress), interaction: false)
      ProgressHUD.showProgress(title, CGFloat(Progress), interaction: false)
   }
     

     func ShowBottomToast(TitleText:String)
    {       
        
        let toast = ToastView(
            title: TitleText,
            titleFont: UIFont(name: "ProximaNova-SemiBold", size: 15) ??  UIFont.boldSystemFont(ofSize: UIDevice.current.userInterfaceIdiom == .phone ? 16 : 24),
            position: .bottom,
            onTap: {
            }
        )
      toast.titleTextColor = kAppColor
        toast.displayTime = 2
        toast.layer.borderWidth = 1
        toast.layer.borderColor = kAppColor.cgColor
        DispatchQueue.main.async {
            toast.show()
            }
        
    }
     func ShowTopToast(TitleText:String)
    {
      let toast = ToastView(
            title: TitleText,
            titleFont: UIFont(name: "ProximaNova-SemiBold", size: 15) ??  UIFont.boldSystemFont(ofSize: UIDevice.current.userInterfaceIdiom == .phone ? 16 : 24),
            position: .top,
            onTap: {
            }
        )
        toast.titleTextColor = kAppColor
        toast.displayTime = 2
        toast.layer.borderWidth = 1
        toast.layer.borderColor = kAppColor.cgColor
        DispatchQueue.main.async {
            toast.show()
            }
    }


    func showAlertView(title: String, message: String)
    {
        ProgressClass.shared.Dismiss()
        let alertView = SCLAlertView(appearance: Utils.shared.Appearance)
        alertView.iconTintColor = UIColor.white
      alertView.addButton("Ok", backgroundColor: kAppColor, textColor: UIColor.white) {
            }
        DispatchQueue.main.async {
            alertView.showWarning(title, subTitle: message,colorStyle: 0x113983) // Warning
        }
    }
     
    func confirmationPopup(btnTitleCancel: String,btntitle2: String,title: String, message: String,onCompletion:@escaping(Bool) -> Void)
    {
        let alertView = SCLAlertView(appearance: Utils.shared.Appearance)
        alertView.iconTintColor = UIColor.white
        alertView.addButton(btnTitleCancel, backgroundColor: kAppColor, textColor: UIColor.white)
        {
            onCompletion(false)
        }
        alertView.addButton(btntitle2, backgroundColor: kAppColor, textColor: UIColor.white)
        {
            onCompletion(true)
        }
        DispatchQueue.main.async {
            alertView.showWarning(title, subTitle: message,colorStyle: 0x113983) // Warning
        }
    }
     func OneButtonAlt(btnTitleCancel: String,title: String, message: String,onCompletion:@escaping(Bool) -> Void)
    {
        let alertView = SCLAlertView(appearance: Utils.shared.Appearance)
        alertView.iconTintColor = UIColor.white
        alertView.addButton(btnTitleCancel, backgroundColor: kAppColor, textColor: UIColor.white)
        {
            onCompletion(true)
        }
        DispatchQueue.main.async {
            alertView.showSuccess(title, subTitle: message,colorStyle: 0x113983) // Warning
        }
    }
}
