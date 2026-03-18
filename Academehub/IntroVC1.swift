//
//  IntroVC1.swift
//  Academehub
//
//  Created by Hiren Tank on 20/02/23.
//  Copyright © 2023 Pramukh. All rights reserved.
//

import UIKit
import WebKit
import MBProgressHUD
import GoogleMobileAds
import SafariServices

import iOSDropDown
class CellClass : UITableViewCell {

}

class IntroVC1: UIViewController,UITextFieldDelegate  {
    
    
    weak var delegate: IntroViewControllerDelegate?


  @IBOutlet weak var btnSelectItem: UIButton!
  @IBOutlet weak var vwTop:UIView!

  @IBOutlet weak var btnNext:UIButton!

  let transparentView = UIView()
  let table = UITableView()

  var btnSelected = UIButton()
  var dataSource = [String]()

  override func viewDidLoad() {
      super.viewDidLoad()

    table.delegate = self
    table.dataSource = self
    table.register(CellClass.self, forCellReuseIdentifier: "Cell")

    btnNext.isEnabled = false
    btnNext.alpha = 0.5

  }

  func addTransparenView(frames:CGRect){
    if #available(iOS 13.0, *) {
      let window = UIApplication
        .shared
        .connectedScenes
        .flatMap { ($0 as? UIWindowScene)?.windows ?? [] }
        .first { $0.isKeyWindow }

      transparentView.frame = window?.frame ?? self.vwTop.frame
    } else {
      // Fallback on earlier versions
    }


    self.view.addSubview(transparentView)

    table.frame = CGRect(x: frames.origin.x , y: frames.origin.y + frames.height, width: frames.width, height: 0)
    self.view.addSubview(table)
    table.layer.cornerRadius = 5

    transparentView.backgroundColor = UIColor.black.withAlphaComponent(0.9)
    table.reloadData()

    let tapgesture = UITapGestureRecognizer(target: self, action: #selector(removeTransparentView))
    transparentView.addGestureRecognizer(tapgesture)
    transparentView.alpha = 0
    UIView.animate(withDuration: 0.4, delay: 0.0, usingSpringWithDamping: 1.0, initialSpringVelocity: 1.0, options: .curveEaseInOut, animations: {
      self.transparentView.alpha = 0.5

      if self.is_ipad()
      {
        self.table.frame = CGRect(x: frames.origin.x + 10, y: frames.origin.y + 60 + frames.height + 5, width: frames.width, height: CGFloat(self.dataSource.count * 80))
      }else
      {
        self.table.frame = CGRect(x: frames.origin.x + 10, y: frames.origin.y + 60 + frames.height + 5, width: frames.width, height: CGFloat(self.dataSource.count * 50))
      }

    }, completion: nil)
  }


  @objc func removeTransparentView(){
    let frames = btnSelected.frame
    UIView.animate(withDuration: 0.4, delay: 0.0, usingSpringWithDamping: 1.0, initialSpringVelocity: 1.0, options: .curveEaseInOut, animations: {
      self.transparentView.alpha = 0.0
      self.table.frame = CGRect(x: frames.origin.x, y: frames.origin.y + frames.height, width: frames.width, height: 0)
    }, completion: nil)
  }


  @IBAction func onclickSelectItem(_ sender: Any) {
    dataSource = ["Learn the basics","Have a good understanding","Learn in-depth"]
    btnSelected = btnSelectItem
    addTransparenView(frames: btnSelectItem.frame)
  }



  @IBAction func btnNext(_ sender:Any)
  {
    let vc = storyboard?.instantiateViewController(withIdentifier: "IntroVC3") as! IntroVC3
      vc.delegate = delegate
    self.navigationController?.pushViewController(vc, animated: true)
    

  }

  @IBAction func btnSkipTapped(_ sender: Any)
  {
    
      self.dismiss(animated: true)
      delegate?.didCloseIntro()
     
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

}


extension IntroVC1: UITableViewDelegate, UITableViewDataSource{
  func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
    return dataSource.count
  }
  func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
    let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)

    if is_ipad()
    {
      cell.textLabel?.font = UIFont(name: "Helvetica Neue", size: 26)
    }else
    {
      cell.textLabel?.font = UIFont(name: "Helvetica Neue", size: 14)
    }

    cell.textLabel?.text = dataSource[indexPath.row]
    return cell
  }
  func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {

    if is_ipad()
    {
      return 80
    }
    return 50
  }
  func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
    btnSelected.setTitle(dataSource[indexPath.row], for: .normal)
    removeTransparentView()
    btnNext.isEnabled = true
    btnNext.alpha = 1
  }

}




