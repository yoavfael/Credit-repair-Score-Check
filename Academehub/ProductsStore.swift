//
//  ProductsStore.swift
//  https://apphud.com
//
//  Created by Apphud on 22/06/2019.
//  Copyright © 2022 apphud. All rights reserved.
//

import Foundation
import SwiftUI
import Combine
import StoreKit
import IAPurchaseManager


class ProductsStore : ObservableObject {
    

  var monthly = "CreditrepairCheckScoreguide.monthly" //Get it from iTunes connect
  var lifetime = "CreditrepairCheckScoreguide.lifetime"

    let shared_secret = "e7f58d1dcaac4a139e4855c27d31a2b4"

    static let shared = ProductsStore()
    
    @Published var products: [SKProduct] = []
    @Published var anyString = "123" // little trick to force reload ContentView from PurchaseView by just changing any Published value
    
    func handleUpdateStore(){
        anyString = UUID().uuidString
    }
    
    
    func initializeProducts(){
      
        IAPManager.shared.loadProducts(productIds: [monthly,lifetime]) { products, error in
            
            print("PROD :",products?.count)
            
          if (products != nil)
            {
              self.products = products!
              Utils.shared.receiptValidation()
            }

        }
        
    }
   
}
extension SKProduct {
    
    private static let formatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        return formatter
        
    }()
    var isFree: Bool
    {
        price == 0.00
        
    }
    var localizedPrice: String?
    {
        guard !isFree else {
            return nil
            
        }
        let formatter = SKProduct.formatter
        formatter.locale = priceLocale
        return formatter.string(from: price)
        
    }
    
}
