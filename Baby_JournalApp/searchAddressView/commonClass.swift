//
//  commonClass.swift
//  Baby_JournalApp
//
//  Created by Silstone on 26/05/21.
//

import Foundation
import UIKit
import CoreLocation

class commonClass: NSObject, CLLocationManagerDelegate {
    static let sharedInstance = commonClass()
    
    let locationManager : CLLocationManager
    var CurrentUserlat: CLLocationDegrees! = 0.0
    var CurrentUserlong: CLLocationDegrees! = 0.0
    
    override init() {
        
        locationManager = CLLocationManager()
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
        super.init()
        locationManager.delegate = self
        // do initial setup or establish an initial connection
    }
}
