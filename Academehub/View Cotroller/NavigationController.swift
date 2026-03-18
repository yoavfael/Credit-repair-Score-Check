//
//  NavigationController.swift
//  OmniBoard
//
//  Created by ShriHari on 11/5/18.
//  Copyright © 2018 iGeniusDev. All rights reserved.
//

import UIKit

class NavigationController : UINavigationController{
    
    override var shouldAutorotate : Bool {
        return true
    }
    
    override var prefersStatusBarHidden : Bool {
        
        return UIApplication.shared.statusBarOrientation.isLandscape && UI_USER_INTERFACE_IDIOM() == .phone
    }
    
    override var preferredStatusBarStyle : UIStatusBarStyle {
        return .default
    }
    
    override var preferredStatusBarUpdateAnimation : UIStatusBarAnimation {
        return sideMenuController!.isRightViewVisible ? .slide : .fade
    }
}
