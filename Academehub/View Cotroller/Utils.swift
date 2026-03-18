//
//  Utils.swift
//  QRCode
//
//  Created by iGeniusDev Hiren Tank 2021 on 19/10/22.
//
import UIKit
import SCLAlertView
import MobileCoreServices


//#if DEBUG
//let verifyReceiptURL = "https://sandbox.itunes.apple.com/verifyReceipt"
//#else
let verifyReceiptURL = "https://buy.itunes.apple.com/verifyReceipt"
//#endif

class Utils: NSObject {
     static let shared = Utils()

  var  bearerToken = ""

    var isMenu :Bool = false

    let Appearance = SCLAlertView.SCLAppearance(
        kIconBgColor: kAppColor,
        kCircleHeight: 40,
        kCircleIconHeight: 40,
        kWindowWidth: UIDevice.current.userInterfaceIdiom == .phone ? 300 : 350,
        kWindowHeight: UIDevice.current.userInterfaceIdiom == .phone ? 250 : 280,
        kButtonHeight: UIDevice.current.userInterfaceIdiom == .phone ? 50 : 60,
        kTitleFont: UIFont(name: "ProximaNova-Bold", size: UIDevice.current.userInterfaceIdiom == .phone ? 20 : 28) ?? UIFont.boldSystemFont(ofSize: UIDevice.current.userInterfaceIdiom == .phone ? 20 : 28),
        kTextFont: UIFont(name: "ProximaNova-Semibold", size: UIDevice.current.userInterfaceIdiom == .phone ? 16 : 24) ?? UIFont.systemFont(ofSize: UIDevice.current.userInterfaceIdiom == .phone ? 16 : 24),
        kButtonFont: UIFont(name: "ProximaNova-Bold", size: UIDevice.current.userInterfaceIdiom == .phone ? 16 : 24) ?? UIFont.boldSystemFont(ofSize: UIDevice.current.userInterfaceIdiom == .phone ? 16 : 24),
        showCloseButton: false,
        contentViewCornerRadius: 14,
        circleBackgroundColor: .white,
        contentViewBorderColor: kAppColor,
        titleColor: UIColor.black,
        buttonsLayout: SCLAlertButtonLayout.horizontal
    )


  func getExpirationDateFromResponse(_ jsonResponse: NSDictionary) -> Date? {

      if let receiptInfo: NSArray = jsonResponse["latest_receipt_info"] as? NSArray {

          let lastReceipt = receiptInfo.firstObject as! NSDictionary
          let formatter = DateFormatter()
          formatter.dateFormat = "yyyy-MM-dd HH:mm:ss VV"

          if let expiresDate = lastReceipt["expires_date"] as? String {
              return formatter.date(from: expiresDate)
          }

          return nil
      }
      else {
          return nil
      }
  }


  func receiptValidation() {
    let SUBSCRIPTION_SECRET =  ProductsStore.shared.shared_secret
      let receiptPath = Bundle.main.appStoreReceiptURL?.path
      if FileManager.default.fileExists(atPath: receiptPath!){
          var receiptData:NSData?
          do{
              receiptData = try NSData(contentsOf: Bundle.main.appStoreReceiptURL!, options: NSData.ReadingOptions.alwaysMapped)
          }
          catch{
              print("ERROR: " + error.localizedDescription)
          }
          //let receiptString = receiptData?.base64EncodedString(options: NSData.Base64EncodingOptions(rawValue: 0))
          let base64encodedReceipt = receiptData?.base64EncodedString(options: NSData.Base64EncodingOptions.endLineWithCarriageReturn)

          let requestDictionary = ["receipt-data":base64encodedReceipt!,"password":SUBSCRIPTION_SECRET]

          guard JSONSerialization.isValidJSONObject(requestDictionary) else {  print("requestDictionary is not valid JSON");  return }
          do {
              let requestData = try JSONSerialization.data(withJSONObject: requestDictionary)
              let validationURLString = verifyReceiptURL  // this works but as noted above it's best to use your own trusted server
              guard let validationURL = URL(string: validationURLString) else { print("the validation url could not be created, unlikely error"); return }
              let session = URLSession(configuration: URLSessionConfiguration.default)
              var request = URLRequest(url: validationURL)
              request.httpMethod = "POST"
              request.cachePolicy = URLRequest.CachePolicy.reloadIgnoringCacheData
              let task = session.uploadTask(with: request, from: requestData) { (data, response, error) in


                  if let data = data , error == nil {
                      do {
                          // let appReceiptJSON = try JSONSerialization.jsonObject(with: data)

                          let appReceiptJSON = try JSONSerialization.jsonObject(with: data, options: [.fragmentsAllowed])


                          if let expdate = self.getExpirationDateFromResponse(appReceiptJSON as! NSDictionary)
                          {
                              let formatter = DateFormatter()
                              formatter.dateFormat = "yyyy-MM-dd HH:mm:ss VV"
                              formatter.timeZone = TimeZone(secondsFromGMT: 0)

                              let date = Date()
                              let todayDate = formatter.string(from: date)
                              let newdate = formatter.date(from: todayDate)

                              if (newdate! > expdate )
                              {
                                  UserDefaults.standard.set(false, forKey: "isPurchased")

                              }
                              else
                              {


                                  let jsonResponse = appReceiptJSON as! NSDictionary

                                  if let receiptInfo: NSArray = jsonResponse["latest_receipt_info"] as? NSArray {

                                      let lastReceipt = receiptInfo.firstObject as! NSDictionary

                                      let productId = lastReceipt["product_id"] as? String

                                      

                                  }


                                  UserDefaults.standard.set(true, forKey: "isPurchased")
                              }

                          }

                      } catch let error as NSError {
                          print("json serialization failed with error: \(error)")
                      }
                  } else {
                      print("the upload task returned an error: \(String(describing: error))")
                  }
              }
              task.resume()
          } catch let error as NSError {
              print("json serialization failed with error: \(error)")
          }

      }
  }

}
