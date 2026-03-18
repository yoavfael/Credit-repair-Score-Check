//
//  AppDelegate.swift
//  Academehub
//
//  Created by Pramukh on 22/06/19.
//  Copyright © 2019 Pramukh. All rights reserved.
//

import UIKit
import CoreData
import UserNotifications
import GoogleMobileAds

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate,UNUserNotificationCenterDelegate {

    var window: UIWindow?
    var storyboard: UIStoryboard?

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Override point for customization after application launch.
      
        UserDefaults.standard.set(false, forKey: "hasFunctionBeenCalled")
        ProductsStore.shared.initializeProducts()

        Utils.shared.isMenu = false
        NetStatus.shared.startMonitoring()

        NetStatus.shared.netStatusChangeHandler = {

          DispatchQueue.main.async {

            if !NetStatus.shared.isConnected
            {
//              ProgressClass.shared.ShowBottomToast(TitleText: "Connection failed; please check your Internet connection.")
//              ProgressClass.shared.Dismiss()
            }
          }
        }

        
        // White non-transucent navigatio bar, supports dark appearance
        if #available(iOS 15, *) {
            let appearance = UINavigationBarAppearance()
            appearance.configureWithOpaqueBackground()
            UINavigationBar.appearance().standardAppearance = appearance
            UINavigationBar.appearance().scrollEdgeAppearance = appearance
        }
        
        
        UINavigationBar.appearance().tintColor = UIColor.black
        
        
        UNUserNotificationCenter.current().delegate = self
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge], completionHandler: {didAllow, error in
            //  print("Notification....")
            //  print("Error:",error)
             UserDefaults.standard.set(true, forKey: "Reminder")
            
            
              let formater1 = DateFormatter()
              formater1.dateFormat = "EEEE"
              let dayname = formater1.string(from: Date())
            
            print("day Name :",dayname)
            
              UserDefaults.standard.set(true, forKey: dayname)
            
            let center1 = UNUserNotificationCenter.current()
          
            var dateComponents = DateComponents()
            dateComponents.calendar = Calendar.current
            
            let formater = DateFormatter()
            formater.dateFormat = "HH:mm a"
            formater.locale =  NSLocale(localeIdentifier: "en_US_POSIX") as Locale
            
            
            let strDate =  formater.string(from: Date())
            
            print("Date Time :",strDate)
            
            let arrTime: NSArray = strDate.components(separatedBy: ":") as NSArray
            dateComponents.hour = (arrTime.object(at: 0) as AnyObject).intValue
            dateComponents.minute = (arrTime.object(at: 1) as AnyObject).intValue
            dateComponents.second = 0
            dateComponents.weekday = Date().dayNumberOfWeek()
            dateComponents.timeZone = .current
            
            let content = UNMutableNotificationContent()
            content.body = "New lessons are waiting for you, check them out now!"
            content.sound = UNNotificationSound.default
            if #available(iOS 12.0, *) { }else {
                content.setValue("YES", forKeyPath: "shouldAlwaysAlertWhileAppIsForeground")
            }
            
            let trigger1 = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
            let request1 = UNNotificationRequest(identifier: "\(7)", content: content, trigger: trigger1)
            center1.add(request1)
            
        })
        
     //   GADMobileAds.configure(withApplicationID: "ca-app-pub-2464178949346037~4373034366")
        
        
        GADMobileAds.sharedInstance().start(completionHandler: nil)
       AppOpenAdManager.shared.loadAd()
       //   GADMobileAds.configure(withApplicationID: AdBannerID.shared.AdId)
//        var navigationBarAppearace = UINavigationBar.appearance()
//
//        navigationBarAppearace.tintColor = uicolorFromHex(0xffffff)
//        navigationBarAppearace.barTintColor = uicolorFromHex(0x034517)
//
//        // change navigation item title color
//        navigationBarAppearace.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.white]
        
           if (UIDevice.current.userInterfaceIdiom == UIUserInterfaceIdiom.pad)
           {
               storyboard = UIStoryboard.init(name: "Main_iPad", bundle: nil)
            }else
           {
              storyboard = UIStoryboard.init(name: "Main", bundle: nil)
            }
        
        
   
        let navigationController = storyboard?.instantiateViewController(withIdentifier: "NavigationController") as! NavigationController
        navigationController.viewControllers = [(storyboard?.instantiateViewController(withIdentifier: "ViewController"))!]
        let mainViewController = storyboard?.instantiateInitialViewController() as! MainViewController
        mainViewController.rootViewController = navigationController
        mainViewController.setup(type: 1)
        self.window?.rootViewController = mainViewController
        
        return true
    }
    
    
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
        
    }
    
    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        completionHandler([.alert, .badge, .sound])
    }
    
    

    func applicationWillResignActive(_ application: UIApplication) {
        // Sent when the application is about to move from active to inactive state. This can occur for certain types of temporary interruptions (such as an incoming phone call or SMS message) or when the user quits the application and it begins the transition to the background state.
        // Use this method to pause ongoing tasks, disable timers, and invalidate graphics rendering callbacks. Games should use this method to pause the game.
    }

    func applicationDidEnterBackground(_ application: UIApplication) {
        // Use this method to release shared resources, save user data, invalidate timers, and store enough application state information to restore your application to its current state in case it is terminated later.
        // If your application supports background execution, this method is called instead of applicationWillTerminate: when the user quits.
    }

    func applicationWillEnterForeground(_ application: UIApplication) {
        // Called as part of the transition from the background to the active state; here you can undo many of the changes made on entering the background.
    }

    func applicationDidBecomeActive(_ application: UIApplication) {
        // Restart any tasks that were paused (or not yet started) while the application was inactive. If the application was previously in the background, optionally refresh the user interface.
        if UserDefaults.standard.bool(forKey: "isPurchased") == false
        {
            let rootViewController = application.windows.first(
                where: { $0.isKeyWindow })?.rootViewController
            if let rootViewController = rootViewController {
                // Do not show app open ad if the current view controller is SplashViewController.
                //          if rootViewController is SplashViewController {
                //            return
                //          }
                AppOpenAdManager.shared.showAdIfAvailable(viewController: rootViewController)
            }
        }
      
    }

    func applicationWillTerminate(_ application: UIApplication) {
        // Called when the application is about to terminate. Save data if appropriate. See also applicationDidEnterBackground:.
    }

    
    // MARK: - Core Data stack
    
    lazy var persistentContainer: NSPersistentContainer = {
        /*
         The persistent container for the application. This implementation
         creates and returns a container, having loaded the store for the
         application to it. This property is optional since there are legitimate
         error conditions that could cause the creation of the store to fail.
         */
        let container = NSPersistentContainer(name: "ReallySimpleNotesData")
        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
                
                /*
                 Typical reasons for an error here include:
                 * The parent directory does not exist, cannot be created, or disallows writing.
                 * The persistent store is not accessible, due to permissions or data protection when the device is locked.
                 * The device is out of space.
                 * The store could not be migrated to the current model version.
                 Check the error message to determine what the actual problem was.
                 */
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        return container
    }()
    
    // MARK: - Core Data Saving support
    
    func saveContext () {
        let context = persistentContainer.viewContext
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
                let nserror = error as NSError
                fatalError("Unresolved error \(nserror), \(nserror.userInfo)")
            }
        }
    }

}

