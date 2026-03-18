//
//  ReminderView.swift
//  Academehub
//
//  Created by Pramukh on 02/07/19.
//  Copyright © 2019 Pramukh. All rights reserved.
//

import UIKit
import UserNotifications
import GoogleMobileAds

class ReminderView: UIViewController,UNUserNotificationCenterDelegate  {

      @IBOutlet weak var bannerView: GADBannerView!
    @IBOutlet weak var timePicker: UIDatePicker!
    @IBOutlet weak var setReminder: UISwitch!
    @IBOutlet weak var day1: UIButton!
    @IBOutlet weak var day2: UIButton!
    @IBOutlet weak var day3: UIButton!
    @IBOutlet weak var day4: UIButton!
    @IBOutlet weak var day5: UIButton!
    @IBOutlet weak var day6: UIButton!
    @IBOutlet weak var day7: UIButton!
    @IBOutlet weak var VwScroll:UIScrollView!
    @IBOutlet weak var VwInner:UIView!
    
    var arrDay: [Int] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    
        self.title = "Reminder"
        setReminder.isOn = true
        let addButton =  UIBarButtonItem(image: UIImage(named: "Menu"), style: .plain, target: self, action: #selector(insertNewObject(_:)))
       
        navigationItem.leftBarButtonItem = addButton
        
        
            let reminder = UserDefaults.standard.bool(forKey: "Reminder")

            if reminder
            {
                setReminder.isOn = true
            }else
            {
                setReminder.isOn = false
                 day1.setImage(UIImage(named: "uncheck"), for: .normal)
                 day2.setImage(UIImage(named: "uncheck"), for: .normal)
                 day3.setImage(UIImage(named: "uncheck"), for: .normal)
                 day4.setImage(UIImage(named: "uncheck"), for: .normal)
                 day5.setImage(UIImage(named: "uncheck"), for: .normal)
                 day6.setImage(UIImage(named: "uncheck"), for: .normal)
                 day7.setImage(UIImage(named: "uncheck"), for: .normal)
            }
        
        let Sunday = UserDefaults.standard.bool(forKey: "Sunday")
        
        if Sunday
        {
             day1.setImage(UIImage(named: "check"), for: .normal)
             arrDay.append(0)
        }else
        {
            day1.setImage(UIImage(named: "uncheck"), for: .normal)
        }
        
        let Monday = UserDefaults.standard.bool(forKey: "Monday")
        
        if Monday
        {
            day2.setImage(UIImage(named: "check"), for: .normal)
            arrDay.append(1)
        }else
        {
            day2.setImage(UIImage(named: "uncheck"), for: .normal)
        }
        
        
        let Tuesday = UserDefaults.standard.bool(forKey: "Tuesday")
        
        if Tuesday
        {
            day3.setImage(UIImage(named: "check"), for: .normal)
            arrDay.append(2)
        }else
        {
            day3.setImage(UIImage(named: "uncheck"), for: .normal)
        }
        
        let Wednesday = UserDefaults.standard.bool(forKey: "Wednesday")
        
        if Wednesday
        {
            day4.setImage(UIImage(named: "check"), for: .normal)
            arrDay.append(3)
        }else
        {
            day4.setImage(UIImage(named: "uncheck"), for: .normal)
        }
        
        let Thursday = UserDefaults.standard.bool(forKey: "Thursday")
        
        if Thursday
        {
            day5.setImage(UIImage(named: "check"), for: .normal)
            arrDay.append(4)
        }else
        {
            day5.setImage(UIImage(named: "uncheck"), for: .normal)
        }
        
        
        let Friday = UserDefaults.standard.bool(forKey: "Friday")
        
        if Friday
        {
            day6.setImage(UIImage(named: "check"), for: .normal)
            arrDay.append(5)
        }else
        {
            day6.setImage(UIImage(named: "uncheck"), for: .normal)
        }
        
        let Saturday = UserDefaults.standard.bool(forKey: "Saturday")
        
        if Saturday
        {
            day7.setImage(UIImage(named: "check"), for: .normal)
            arrDay.append(6)
        }else
        {
            day7.setImage(UIImage(named: "uncheck"), for: .normal)
        }
        
        if UserDefaults.standard.bool(forKey: "isPurchased") == false
        {
            print("Days Array:",arrDay)
            bannerView.adUnitID = AdBannerID.shared.BannerAd
            bannerView.rootViewController = self
            let request:GADRequest = GADRequest()
            //  request.testDevices = ["b22909a8cff7e74302a9ae28e833c261",kGADSimulatorID]
            bannerView?.load(request)
            
        }
    }
    
    
    override func viewDidLayoutSubviews() {
         VwScroll.contentSize = CGSize(width: self.view.frame.width, height: 756)
    }
    
    func switchChanged(mySwitch: UISwitch) {
       
        if !mySwitch.isOn
        {
            UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
        }
        
        // Do something
    }
    
    
    
    
    //Create Date from picker selected value.
    func createDate(weekday: Int, hour: Int, minute: Int, year: Int)->Date{
        
        var components = DateComponents()
        components.hour = hour
        components.minute = minute
        components.year = year
        components.weekday = weekday // sunday = 1 ... saturday = 7
        components.weekdayOrdinal = 10
        components.timeZone = .current
        
        let calendar = Calendar(identifier: .gregorian)
        
        return calendar.date(from: components)!
    }
    
    
    //Schedule Notification with weekly bases.
    func scheduleNotification(at date: Date, body: String, titles:String) {
        
        let triggerWeekly = Calendar.current.dateComponents([.weekday,.hour,.minute,.second,], from: date)
        
        let trigger = UNCalendarNotificationTrigger(dateMatching: triggerWeekly, repeats: true)
        
        let content = UNMutableNotificationContent()
        content.title = titles
        content.body = body
        content.sound = UNNotificationSound.default
        content.categoryIdentifier = "todoList"
        
        let request = UNNotificationRequest(identifier: "textNotification", content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().delegate = self
        //UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
        UNUserNotificationCenter.current().add(request) {(error) in
            if let error = error {
                print("Uh oh! We had an error: \(error)")
            }
        }
    }
    
    @IBAction func  btnReminder(sender:UIButton)
    {
        
         UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
        
        
        if setReminder.isOn
        {
            
            UserDefaults.standard.set(true, forKey: "Reminder")
            
            
            if (day1.currentImage?.isEqual(UIImage(named: "uncheck")))! &&  (day2.currentImage?.isEqual(UIImage(named: "uncheck")))! &&
               (day3.currentImage?.isEqual(UIImage(named: "uncheck")))! &&  (day4.currentImage?.isEqual(UIImage(named: "uncheck")))! &&
                (day5.currentImage?.isEqual(UIImage(named: "uncheck")))! &&  (day6.currentImage?.isEqual(UIImage(named: "uncheck")))! &&
               (day7.currentImage?.isEqual(UIImage(named: "uncheck")))!
            {
                
                let center1 = UNUserNotificationCenter.current()
                let calendar1 = NSCalendar(identifier: .gregorian)!
                
                var dateComponents = DateComponents()
                dateComponents.calendar = Calendar.current
                
                let formater = DateFormatter()
                formater.dateFormat = "HH:mm a"
                formater.locale =  NSLocale(localeIdentifier: "en_US_POSIX") as Locale
                
                
                let strDate =  formater.string(from: timePicker.date)
                
                print("Date Time :",strDate)
                
                let arrTime: NSArray = strDate.components(separatedBy: ":") as NSArray
                dateComponents.hour = (arrTime.object(at: 0) as AnyObject).intValue
                dateComponents.minute = (arrTime.object(at: 1) as AnyObject).intValue
                dateComponents.second = 0
                dateComponents.timeZone = .current
                
                let content = UNMutableNotificationContent()
                content.body = "New lessons are waiting for you, check them out now!"
                content.sound = UNNotificationSound.default
                if #available(iOS 12.0, *) { }else {
                    content.setValue("YES", forKeyPath: "shouldAlwaysAlertWhileAppIsForeground")
                }
                
                let trigger1 = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
                let request1 = UNNotificationRequest(identifier: "\(0)", content: content, trigger: trigger1)
                center1.add(request1)
            }
            

            
            
            if (day1.currentImage?.isEqual(UIImage(named: "check")))!
            {
                UserDefaults.standard.set(true, forKey: "Sunday")
                
                
                let center1 = UNUserNotificationCenter.current()
                let calendar1 = NSCalendar(identifier: .gregorian)!
                
                var dateComponents = DateComponents()
                dateComponents.calendar = Calendar.current
                
                let formater = DateFormatter()
                formater.dateFormat = "HH:mm a"
                formater.locale =  NSLocale(localeIdentifier: "en_US_POSIX") as Locale
                
                
                let strDate =  formater.string(from: timePicker.date)
                
                print("Date Time :",strDate)
                
                let arrTime: NSArray = strDate.components(separatedBy: ":") as NSArray
                dateComponents.hour = (arrTime.object(at: 0) as AnyObject).intValue
                dateComponents.minute = (arrTime.object(at: 1) as AnyObject).intValue
                dateComponents.second = 0
                dateComponents.weekday = 1
                dateComponents.timeZone = .current
                
                let content = UNMutableNotificationContent()
                content.body = "New lessons are waiting for you, check them out now!"
                content.sound = UNNotificationSound.default
                if #available(iOS 12.0, *) { }else {
                    content.setValue("YES", forKeyPath: "shouldAlwaysAlertWhileAppIsForeground")
                }
                
                let trigger1 = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
                let request1 = UNNotificationRequest(identifier: "\(1)", content: content, trigger: trigger1)
                center1.add(request1)
            }else
            {
                 UserDefaults.standard.set(false, forKey: "Sunday")
            }
            
            
     
            if (day2.currentImage?.isEqual(UIImage(named: "check")))!
            {
                
                 UserDefaults.standard.set(true, forKey: "Monday")
                
                let center1 = UNUserNotificationCenter.current()
                let calendar1 = NSCalendar(identifier: .gregorian)!
                
                var dateComponents = DateComponents()
                dateComponents.calendar = Calendar.current
                
                let formater = DateFormatter()
                formater.dateFormat = "HH:mm a"
                formater.locale =  NSLocale(localeIdentifier: "en_US_POSIX") as Locale
                
                
                let strDate =  formater.string(from: timePicker.date)
                
                print("Date Time :",strDate)
                
                let arrTime: NSArray = strDate.components(separatedBy: ":") as NSArray
                dateComponents.hour = (arrTime.object(at: 0) as AnyObject).intValue
                dateComponents.minute = (arrTime.object(at: 1) as AnyObject).intValue
                dateComponents.second = 0
                dateComponents.weekday = 2
                dateComponents.timeZone = .current
                
                let content = UNMutableNotificationContent()
                content.body = "New lessons are waiting for you, check them out now!"
                content.sound = UNNotificationSound.default
                if #available(iOS 12.0, *) { }else {
                    content.setValue("YES", forKeyPath: "shouldAlwaysAlertWhileAppIsForeground")
                }
                
                let trigger1 = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
                let request1 = UNNotificationRequest(identifier: "\(2)", content: content, trigger: trigger1)
                center1.add(request1)
            }else
            {
                 UserDefaults.standard.set(false, forKey: "Monday")
            }
            
        
            
            
            if (day3.currentImage?.isEqual(UIImage(named: "check")))!
            {
                
                 UserDefaults.standard.set(true, forKey: "Tuesday")
                
                
                let center1 = UNUserNotificationCenter.current()
                let calendar1 = NSCalendar(identifier: .gregorian)!
                
                var dateComponents = DateComponents()
                dateComponents.calendar = Calendar.current
                
                let formater = DateFormatter()
                formater.dateFormat = "HH:mm a"
                formater.locale =  NSLocale(localeIdentifier: "en_US_POSIX") as Locale
                
                
                let strDate =  formater.string(from: timePicker.date)
                
                print("Date Time :",strDate)
                
                let arrTime: NSArray = strDate.components(separatedBy: ":") as NSArray
                dateComponents.hour = (arrTime.object(at: 0) as AnyObject).intValue
                dateComponents.minute = (arrTime.object(at: 1) as AnyObject).intValue
                dateComponents.second = 0
                dateComponents.weekday = 3
                dateComponents.timeZone = .current
                
                let content = UNMutableNotificationContent()
                content.body = "New lessons are waiting for you, check them out now!"
                content.sound = UNNotificationSound.default
                if #available(iOS 12.0, *) { }else {
                    content.setValue("YES", forKeyPath: "shouldAlwaysAlertWhileAppIsForeground")
                }
                
                let trigger1 = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
                let request1 = UNNotificationRequest(identifier: "\(3)", content: content, trigger: trigger1)
                center1.add(request1)
            }else
            {
                 UserDefaults.standard.set(false, forKey: "Tuesday")
            }
            
            
            
            if (day4.currentImage?.isEqual(UIImage(named: "check")))!
            {
                
                 UserDefaults.standard.set(true, forKey: "Wednesday")
                
                let center1 = UNUserNotificationCenter.current()
                let calendar1 = NSCalendar(identifier: .gregorian)!
                
                var dateComponents = DateComponents()
                dateComponents.calendar = Calendar.current
                
                let formater = DateFormatter()
                formater.dateFormat = "HH:mm a"
                formater.locale =  NSLocale(localeIdentifier: "en_US_POSIX") as Locale
                
                
                let strDate =  formater.string(from: timePicker.date)
                
                print("Date Time :",strDate)
                
                let arrTime: NSArray = strDate.components(separatedBy: ":") as NSArray
                dateComponents.hour = (arrTime.object(at: 0) as AnyObject).intValue
                dateComponents.minute = (arrTime.object(at: 1) as AnyObject).intValue
                dateComponents.second = 0
                dateComponents.weekday = 4
                dateComponents.timeZone = .current
                
                let content = UNMutableNotificationContent()
                content.body = "New lessons are waiting for you, check them out now!"
                content.sound = UNNotificationSound.default
                if #available(iOS 12.0, *) { }else {
                    content.setValue("YES", forKeyPath: "shouldAlwaysAlertWhileAppIsForeground")
                }
                
                let trigger1 = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
                let request1 = UNNotificationRequest(identifier: "\(4)", content: content, trigger: trigger1)
                center1.add(request1)
            }else
            {
                UserDefaults.standard.set(false, forKey: "Wednesday")
            }
            
            
            if (day5.currentImage?.isEqual(UIImage(named: "check")))!
            {
                
                 UserDefaults.standard.set(true, forKey: "Thursday")
                
                let center1 = UNUserNotificationCenter.current()
                let calendar1 = NSCalendar(identifier: .gregorian)!
                
                var dateComponents = DateComponents()
                dateComponents.calendar = Calendar.current
                
                let formater = DateFormatter()
                formater.dateFormat = "HH:mm a"
                formater.locale =  NSLocale(localeIdentifier: "en_US_POSIX") as Locale
                
                
                let strDate =  formater.string(from: timePicker.date)
                
                print("Date Time :",strDate)
                
                let arrTime: NSArray = strDate.components(separatedBy: ":") as NSArray
                dateComponents.hour = (arrTime.object(at: 0) as AnyObject).intValue
                dateComponents.minute = (arrTime.object(at: 1) as AnyObject).intValue
                dateComponents.second = 0
                dateComponents.weekday = 5
                dateComponents.timeZone = .current
                
                let content = UNMutableNotificationContent()
                content.body = "New lessons are waiting for you, check them out now!"
                content.sound = UNNotificationSound.default
                if #available(iOS 12.0, *) { }else {
                    content.setValue("YES", forKeyPath: "shouldAlwaysAlertWhileAppIsForeground")
                }
                
                let trigger1 = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
                let request1 = UNNotificationRequest(identifier: "\(5)", content: content, trigger: trigger1)
                center1.add(request1)
            }else
            {
                UserDefaults.standard.set(false, forKey: "Thursday")
                
            }
            
            
            
            if (day6.currentImage?.isEqual(UIImage(named: "check")))!
            {
                UserDefaults.standard.set(true, forKey: "Friday")
                
                let center1 = UNUserNotificationCenter.current()
                let calendar1 = NSCalendar(identifier: .gregorian)!
                
                var dateComponents = DateComponents()
                dateComponents.calendar = Calendar.current
                
                let formater = DateFormatter()
                formater.dateFormat = "HH:mm a"
                formater.locale =  NSLocale(localeIdentifier: "en_US_POSIX") as Locale
                
                
                let strDate =  formater.string(from: timePicker.date)
                
                print("Date Time :",strDate)
                
                let arrTime: NSArray = strDate.components(separatedBy: ":") as NSArray
                dateComponents.hour = (arrTime.object(at: 0) as AnyObject).intValue
                dateComponents.minute = (arrTime.object(at: 1) as AnyObject).intValue
                dateComponents.second = 0
                dateComponents.weekday = 6
                dateComponents.timeZone = .current
                
                let content = UNMutableNotificationContent()
                content.body = "New lessons are waiting for you, check them out now!"
                content.sound = UNNotificationSound.default
                if #available(iOS 12.0, *) { }else {
                    content.setValue("YES", forKeyPath: "shouldAlwaysAlertWhileAppIsForeground")
                }
                
                let trigger1 = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
                let request1 = UNNotificationRequest(identifier: "\(6)", content: content, trigger: trigger1)
                center1.add(request1)
            }else
            {
                 UserDefaults.standard.set(false, forKey: "Friday")
            }
            
            if (day7.currentImage?.isEqual(UIImage(named: "check")))!
            {
                
                 UserDefaults.standard.set(true, forKey: "Saturday")
                let center1 = UNUserNotificationCenter.current()
                let calendar1 = NSCalendar(identifier: .gregorian)!
                
                var dateComponents = DateComponents()
                dateComponents.calendar = Calendar.current
                
                let formater = DateFormatter()
                formater.dateFormat = "HH:mm a"
                formater.locale =  NSLocale(localeIdentifier: "en_US_POSIX") as Locale
                
                
                let strDate =  formater.string(from: timePicker.date)
                
                print("Date Time :",strDate)
                
                let arrTime: NSArray = strDate.components(separatedBy: ":") as NSArray
                dateComponents.hour = (arrTime.object(at: 0) as AnyObject).intValue
                dateComponents.minute = (arrTime.object(at: 1) as AnyObject).intValue
                dateComponents.second = 0
                dateComponents.weekday = 7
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
            }else
            {
                 UserDefaults.standard.set(false, forKey: "Saturday")
            }
            
            
          
            
 

            print("Day Week : ",Date().dayNumberOfWeek()!)
            
            
        }else
        {
             UserDefaults.standard.set(false, forKey: "Reminder")
           
        }
        
        
        
    }
    
   
    
    @IBAction func  btnCancel(sender:UIButton)
    {
        self.navigationController?.popViewController(animated: true)
    }
    
    
    @IBAction func  btnSelect(sender:UIButton)
    {
        
        if sender.tag == 0
        {
            if (sender.currentImage?.isEqual(UIImage(named: "uncheck")))!
            {
                sender.setImage(UIImage(named: "check"), for: .normal)
                
                arrDay.append(sender.tag)
            }else
            {
                 sender.setImage(UIImage(named: "uncheck"), for: .normal)
                arrDay.remove(at: arrDay.index(of: sender.tag)!)
                print("Selected Array1:",arrDay)
            }
            
        }
        
        
        if sender.tag == 1
        {
            if (sender.currentImage?.isEqual(UIImage(named: "uncheck")))!
            {
                sender.setImage(UIImage(named: "check"), for: .normal)
                 arrDay.append(sender.tag)
            }else
            {
                sender.setImage(UIImage(named: "uncheck"), for: .normal)
         
                 arrDay.remove(at: arrDay.index(of: sender.tag)!)
                       print("Selected Array2:",arrDay)
            }
            
        }
        
        
        if sender.tag == 2
        {
            if (sender.currentImage?.isEqual(UIImage(named: "uncheck")))!
            {
                sender.setImage(UIImage(named: "check"), for: .normal)
                 arrDay.append(sender.tag)
            }else
            {
                sender.setImage(UIImage(named: "uncheck"), for: .normal)
                 arrDay.remove(at: arrDay.index(of: sender.tag)!)
                       print("Selected Array3:",arrDay)
            }
            
        }
        
        
        if sender.tag == 3
        {
            if (sender.currentImage?.isEqual(UIImage(named: "uncheck")))!
            {
                sender.setImage(UIImage(named: "check"), for: .normal)
                  arrDay.append(sender.tag)
            }else
            {
                sender.setImage(UIImage(named: "uncheck"), for: .normal)
                 arrDay.remove(at: arrDay.index(of: sender.tag)!)
                       print("Selected Array4:",arrDay)
            }
            
        }
        
        
        if sender.tag == 4
        {
            if (sender.currentImage?.isEqual(UIImage(named: "uncheck")))!
            {
                sender.setImage(UIImage(named: "check"), for: .normal)
                 arrDay.append(sender.tag)
            }else
            {
                sender.setImage(UIImage(named: "uncheck"), for: .normal)
                 arrDay.remove(at: arrDay.index(of: sender.tag)!)
                       print("Selected Array5:",arrDay)
            }
            
        }
        
        
        if sender.tag == 5
        {
            if (sender.currentImage?.isEqual(UIImage(named: "uncheck")))!
            {
                sender.setImage(UIImage(named: "check"), for: .normal)
                arrDay.append(sender.tag)
            }else
            {
                sender.setImage(UIImage(named: "uncheck"), for: .normal)
                  arrDay.remove(at: arrDay.index(of: sender.tag)!)
                       print("Selected Array6:",arrDay)
            }
            
        }
        
        
        if sender.tag == 6
        {
            if (sender.currentImage?.isEqual(UIImage(named: "uncheck")))!
            {
                sender.setImage(UIImage(named: "check"), for: .normal)
                 arrDay.append(sender.tag)
            }else
            {
                sender.setImage(UIImage(named: "uncheck"), for: .normal)
                arrDay.remove(at: arrDay.index(of: sender.tag)!)
                       print("Selected Array7:",arrDay)
            }
            
        }
        
        
    }

    
    @objc
    func insertNewObject(_ sender: Any) {
        self.sideMenuController?.showLeftView(animated: true, completionHandler: nil)
    }
}

extension Date
{

func toGlobalTime() -> Date {
    let timezone = TimeZone.current
    let seconds = -TimeInterval(timezone.secondsFromGMT(for: self))
    return Date(timeInterval: seconds, since: self)
}

// Convert UTC (or GMT) to local time
func toLocalTime() -> Date {
    let timezone = TimeZone.current
    let seconds = TimeInterval(timezone.secondsFromGMT(for: self))
    return Date(timeInterval: seconds, since: self)
}
    
    func dayNumberOfWeek() -> Int? {
        return Calendar.current.dateComponents([.weekday], from: self).weekday
    }

}
