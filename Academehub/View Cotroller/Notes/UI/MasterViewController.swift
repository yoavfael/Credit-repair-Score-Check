//
//  MasterViewController.swift
//  rsnt-really-simple-note-taking-ios
//
//  Created by Németh László Harri on 2019. 01. 21..
//  Copyright © 2019. Németh László Harri. All rights reserved.
//

import UIKit
import GoogleMobileAds

class MasterViewController: UIViewController,UITableViewDelegate,UITableViewDataSource {

    var detailViewController: DetailViewController? = nil
    var btn = UIButton(type: .custom)
    @IBOutlet weak var tblView:UITableView!
    @IBOutlet weak var bannerView:GADBannerView!
    
    lazy var faButton: UIButton = {
        let button = UIButton(frame: .zero)
        button.setImage(UIImage(named: "pencil"), for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
       // button.backgroundColor = .darkGray
        button.addTarget(self, action: #selector(fabTapped(_:)), for: .touchUpInside)
        return button
    }()


    
    override func viewDidAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if let view = UIApplication.shared.keyWindow {
            view.addSubview(faButton)
            setupButton()
        }
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
      tblView.tableFooterView = UIView()
        navigationItem.title = "Notes"
        
        
        if UserDefaults.standard.bool(forKey: "isPurchased") == false
        {
            
            self.bannerView?.adUnitID = AdBannerID.shared.BannerAd
            self.bannerView?.rootViewController = self
            bannerView?.delegate = self as? GADBannerViewDelegate
            //Request the ad
            let request: GADRequest = GADRequest()
            //  request.testDevices = ["b22909a8cff7e74302a9ae28e833c261",kGADSimulatorID]
            self.bannerView?.load(request)
            
        }
        
        // Core data initialization
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else {
            // create alert
            let alert = UIAlertController(
                title: "Could note get app delegate",
                message: "Could note get app delegate, unexpected error occurred. Try again later.",
                preferredStyle: .alert)
            
            // add OK action
            alert.addAction(UIAlertAction(title: "OK",
                                          style: .default))
            // show alert
            self.present(alert, animated: true)

            return
        }
        
        // As we know that container is set up in the AppDelegates so we need to refer that container.
        // We need to create a context from this container
        let managedContext = appDelegate.persistentContainer.viewContext
        
        // set context in the storage
        ReallySimpleNoteStorage.storage.setManagedContext(managedObjectContext: managedContext)
        
        // Do any additional setup after loading the view, typically from a nib.
     //   navigationItem.leftBarButtonItem = editButtonItem

       let addButton =  UIBarButtonItem(image: UIImage(named: "Menu"), style: .plain, target: self, action: #selector(insertNewObject(_:)))
      //  let addButton = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(insertNewObject(_:)))
        print("Counttt:",ReallySimpleNoteStorage.storage.count())
        
        if(ReallySimpleNoteStorage.storage.count() == 0){
            tblView.isHidden = true
            print("IF Called")
        }
        else{
            print("ELSE Called")
            tblView.isHidden = false
            
        }
        navigationItem.leftBarButtonItem = addButton
        if let split = splitViewController {
            let controllers = split.viewControllers
            detailViewController = (controllers[controllers.count-1] as! UINavigationController).topViewController as? DetailViewController
           
        }
    }
    
    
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

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        if let view = UIApplication.shared.keyWindow, faButton.isDescendant(of: view) {
            faButton.removeFromSuperview()
        }
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    
    
    
    func setupButton() {
        NSLayoutConstraint.activate([
            faButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -36),
            faButton.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: is_ipad() ? -120 : -95),
            faButton.heightAnchor.constraint(equalToConstant: is_ipad() ? 80 : 60),
            faButton.widthAnchor.constraint(equalToConstant: is_ipad() ? 80 : 60)
            ])
      //  faButton.layer.cornerRadius = 30
        faButton.layer.masksToBounds = true
       // faButton.layer.borderColor = UIColor.lightGray.cgColor
      //  faButton.layer.borderWidth = 4
    }
    
    @objc func fabTapped(_ button: UIButton) {
        print("button tapped")
        self.navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: self, action: nil)
        performSegue(withIdentifier: "showCreateNoteSegue", sender: self)
    }

    override func viewWillAppear(_ animated: Bool) {
     
        super.viewWillAppear(animated)
    }

    @objc
    func insertNewObject(_ sender: Any) {
             self.sideMenuController?.showLeftView(animated: true, completionHandler: nil)
    }
    
    // MARK: - Segues

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showDetail" {
            if let indexPath = tblView.indexPathForSelectedRow {
                //let object = objects[indexPath.row]
                let object = ReallySimpleNoteStorage.storage.readNote(at: indexPath.row)
                let controller = (segue.destination as! UINavigationController).topViewController as! DetailViewController
                controller.detailItem = object
                controller.navigationItem.leftBarButtonItem = splitViewController?.displayModeButtonItem
                controller.navigationItem.leftItemsSupplementBackButton = true
            }
        }
    }

    // MARK: - Table View

     func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }

     func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        let object = ReallySimpleNoteStorage.storage.readNote(at: indexPath.row)
        let controller = storyboard?.instantiateViewController(withIdentifier: "Update") as! ReallySimpleNoteCreateChangeViewController
            controller.setChangingReallySimpleNote(
                changingReallySimpleNote: object!)
       
      //  controller.detailItem = object
   //     controller.navigationItem.leftBarButtonItem = splitViewController?.displayModeButtonItem
        controller.navigationItem.leftItemsSupplementBackButton = true
        
        self.navigationController?.pushViewController(controller, animated: true)
    }
     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        //return objects.count
        return ReallySimpleNoteStorage.storage.count()
    }

     func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath) as! ReallySimpleNoteUITableViewCell

        if let object = ReallySimpleNoteStorage.storage.readNote(at: indexPath.row) {
        cell.noteTitleLabel!.text = object.noteTitle
        cell.noteTextLabel!.text = object.noteText
            
            cell.noteDateLabel!.text = ReallySimpleNoteDateHelper.convertDateNo(date: Date.init(seconds: object.noteTimeStamp))
            cell.noteMonthLabel!.text = ReallySimpleNoteDateHelper.convertDateMonth(date: Date.init(seconds: object.noteTimeStamp))
        }
        return cell
    }

     func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        // Return false if you do not want the specified item to be editable.
        return true
    }

    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            //objects.remove(at: indexPath.row)
            ReallySimpleNoteStorage.storage.removeNote(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .fade)
        } else if editingStyle == .insert {
            // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view.
        }
    }
    
   


}

