//
//  AppManager.swift
// 
//

import UIKit
import Foundation
import CoreData
//import CryptoKit

class AppManager {
    
    static let shared = AppManager()
    
    let userDefaults = UserDefaults.standard
    
    // MARK: App level variables
    var deviceUniqueKey: String!
    
    var isUserLoggedIn: Bool { return UserDefaults.standard.bool(forKey: _isUserLoggedIn) }
    var isUserTutorialViewed: Bool { return UserDefaults.standard.bool(forKey: _TutorialViewed) }
    var isUserOnboarded: Bool { return UserDefaults.standard.bool(forKey: _UserOnboarded) }
    var isEventPosted: Bool { return UserDefaults.standard.bool(forKey: _EventPosted) }
    var isUserEnableNotification: Bool { return UserDefaults.standard.bool(forKey: _UserEnabledNotificatin) }
    
    var currentUserLoginType: String { return UserDefaults.standard.string(forKey: _loginType) ?? "" }
//    var TERMS_OF_USE_URL: String { return AppInfoViewModel.termsAndConditionsUrl ?? "" }
//    var PRIMVACY_POLICY_URL: String { return AppInfoViewModel.privacyPolicyUrl ?? "" }
    //vinay here-
    var ZoneAnimationCount: Int { return UserDefaults.standard.integer(forKey: _ZoneAnimationCount) }
    var savedMessage:String{ return UserDefaults.standard.string(forKey: _savedMessageDraft) ?? "" }
    var savedfcmToken:String{ return UserDefaults.standard.string(forKey: _fcmToken) ?? "" }
    var userEmail: String { return UserDefaults.standard.string(forKey: _userEmail) ?? ""}
    // Unhashed nonce.
    var currentNonce: String?
    var babycount = Int()
    
    //MARK: BABY BIRTH INFO
    var savedbayBirthdate:String{ return UserDefaults.standard.string(forKey: _savedbayBirthdate) ?? "" }
    var savedBabyHeightcm:Float{ return UserDefaults.standard.float(forKey: _savedBabyHeightcm) }
    var savedBabyHeightInc:Float{ return UserDefaults.standard.float(forKey: _savedBabyHeightInc) }
    var savedBabyWeightKg:Float{ return UserDefaults.standard.float(forKey: _savedBabyWeightKg) }
    var savedBabyWeightLbs:Float{ return UserDefaults.standard.float(forKey: _savedBabyWeightLbs) }
    var savedBabyHeadGrowthCm:Float{ return UserDefaults.standard.float(forKey: _savedBabyHeadGrowthCm) }
    var savedBabyHeadGrowthInc:Float{ return UserDefaults.standard.float(forKey: _savedBabyHeadGrowthInc) }
    //
    var selectedBabyid: Int64 { return Int64(UserDefaults.standard.double(forKey: _selectedBabyid)) }
    
    // MARK:
    // MARK: Login
    func loginUser() {
//        guard !UserInfoViewModel.isBlocked else {
//            ErrorHandler.alertWithError(message: "ID_USER_BLOCKED_MSG".localized)
//            return
//        }
//
//        setUserLogin(state: true)
//        AppLaunch.presentTabBarView()
    }
    func setUserOnboarded(state: Bool) {
        UserDefaults.standard.set(state, forKey: _UserOnboarded)
        UserDefaults.standard.synchronize()
    }
    
    func setTutorialViewed(state: Bool) {
        UserDefaults.standard.set(state, forKey: _TutorialViewed)
        UserDefaults.standard.synchronize()
    }
    
    func setUserLogin(state: Bool) {
        UserDefaults.standard.set(state, forKey: _isUserLoggedIn)
        UserDefaults.standard.synchronize()
    }
    
    func setUserNotofication(state: Bool) {
        UserDefaults.standard.set(state, forKey: _UserEnabledNotificatin)
        UserDefaults.standard.synchronize()
    }
    
    func setLoginType(_ type: String) {
        UserDefaults.standard.set(type, forKey: _loginType)
        UserDefaults.standard.synchronize()
    }
    
    func setEventPosted(state: Bool) {
        UserDefaults.standard.setValue(state, forKey: _EventPosted)
        UserDefaults.standard.synchronize()
    }
    
    func setZoneAnimationCount(count:Int) {
        UserDefaults.standard.set(count, forKey: _ZoneAnimationCount)
        UserDefaults.standard.synchronize()
    }
    
    func setfcmToken(token:String) {
        UserDefaults.standard.set(token, forKey: _fcmToken)
        UserDefaults.standard.synchronize()
    }
    
    func saveUserEmail(email:String) {
        UserDefaults.standard.set(email, forKey: _userEmail)
        UserDefaults.standard.synchronize()
    }
    
    //Save baby info
    
    func saveBabyBirthDate(_ type: String) {
        UserDefaults.standard.set(type, forKey: _savedbayBirthdate)
        UserDefaults.standard.synchronize()
    }
    
    func saveBabyHeightcm(_ type: Float) {
        UserDefaults.standard.set(type, forKey: _savedBabyHeightcm)
        UserDefaults.standard.synchronize()
    }
    
    func saveBabyHeightInc(_ type: Float) {
        UserDefaults.standard.set(type, forKey: _savedBabyHeightInc)
        UserDefaults.standard.synchronize()
    }
    
    func saveBabyWeightKg(_ type: Float) {
        UserDefaults.standard.set(type, forKey: _savedBabyWeightKg)
        UserDefaults.standard.synchronize()
    }
    
    func saveBabyWeightLbs(_ type: Float) {
        UserDefaults.standard.set(type, forKey: _savedBabyWeightLbs)
        UserDefaults.standard.synchronize()
    }
    
    func saveBabyHeadGrowthCm(_ type: Float) {
        UserDefaults.standard.set(type, forKey: _savedBabyHeadGrowthCm)
        UserDefaults.standard.synchronize()
    }
    
    func saveBabyHeadGrowthInc(_ type: Float) {
        UserDefaults.standard.set(type, forKey: _savedBabyHeadGrowthInc)
        UserDefaults.standard.synchronize()
    }
    
    func setSelectedBabyid(babyid:Int64) {
        UserDefaults.standard.set(babyid, forKey: _selectedBabyid)
        UserDefaults.standard.synchronize()
    }
}

// MARK:
// MARK: Logout
extension AppManager {
    func logoutUser() {
        clearSavedData()
    }
    
    func clearSavedData() {
        _isSelfAssesmentTakenBeforeRegister = false
        setUserLogin(state: false)
        AppLaunch.presentLogin()
    }
}

// MARK:
// MARK: T&C and Privacy Policy
extension AppManager {
    func openTermsOfUseOn(vc: UIViewController) {
        //        let urlStr = _APP_MANAGER.TERMS_OF_USE_URL
        //        guard urlStr.count > 0 else {
        //            return
        //        }
        //
        //        guard URL(string: urlStr) != nil else {
        //            return
        //        }
        //
        //        let onlineFeatureVC = _APP_MANAGER.mainStoryboard.instantiateViewController(withIdentifier: ONLINE_FEATURE_VIEW_CONTROLLER) as! OnlineFeatureViewController
        //        onlineFeatureVC.strTitle = "ID_TERMS_OF_USE_LABEL".localized
        //        onlineFeatureVC.strLoadUrl = urlStr
        //        vc.present(onlineFeatureVC, animated: true, completion: nil)
    }
    
    func openPrivacyPolicyOn(vc: UIViewController) {
        //        let urlStr = _APP_MANAGER.PRIMVACY_POLICY_URL
        //        guard urlStr.count > 0 else {
        //            return
        //        }
        //
        //        guard URL(string: urlStr) != nil else {
        //            return
        //        }
        //
        //        let onlineFeatureVC = _APP_MANAGER.mainStoryboard.instantiateViewController(withIdentifier: ONLINE_FEATURE_VIEW_CONTROLLER) as! OnlineFeatureViewController
        //        onlineFeatureVC.strTitle = "ID_PRIVACY_POLICY_LABEL".localized
        //        onlineFeatureVC.strLoadUrl = urlStr
        //        vc.present(onlineFeatureVC, animated: true, completion: nil)
    }
}

extension AppManager{
    //MARK: FOR CONVERT WEIGHT-
    func convertKgToLbs(kgValue: Float) -> Float {
        
        var lbsValue = Measurement(value:Double(kgValue), unit: UnitMass.kilograms)
        lbsValue.convert(to:UnitMass.pounds)
        let strValue = String(format: "%.2f", lbsValue.value)
        //guard let value = lbsValue.value else { return 0 }
        return Float(strValue) ?? 0.0
    }
    
    func convertLbsToKg(lbsValue: Float) -> Float {
        
        var kgValue = Measurement(value:Double(lbsValue), unit: UnitMass.pounds)
        kgValue.convert(to:UnitMass.kilograms)
        let strValue = String(format: "%.2f", kgValue.value)
       // guard let value = Float(kgValue.description) else { return 0 }
        return Float(strValue) ?? 0.0
    }
    
    //MARK: FOR CONVERT LENGTH-
    
    func convertCmToInch(cmValue: Float) -> Float {
        
        var inchValue = Measurement(value:Double(cmValue), unit: UnitLength.centimeters)
        inchValue.convert(to:UnitLength.inches)
        let strValue = String(format: "%.2f", inchValue.value)
        //guard let value = Float(inchValue.description) else { return 0 }
        return Float(strValue) ?? 0.0
    }
    
    func convertInchToCm(inchValue: Float) -> Float {
        
        var cmValue = Measurement(value:Double(inchValue), unit: UnitLength.inches)
        cmValue.convert(to:UnitLength.centimeters)
        let strValue = String(format: "%.2f", cmValue.value)
        //guard let value = Float(cmValue.description) else { return 0 }
        return Float(strValue) ?? 0.0
    }
    
    //MARK: FOR CONVERT DATE FORMATE-
    func convertDateFormater(_ date: String) -> String
        {
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "MMMM dd, yyyy"
            let date = dateFormatter.date(from: date)
            dateFormatter.dateFormat = "dd/MM/yyyy"
            return  dateFormatter.string(from: date!)

        }
    
    func convertDateTimeFormater(_ date: String) -> String
        {
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "MMMM dd, yyyy hh:mm a"
            let date = dateFormatter.date(from: date)
            dateFormatter.dateFormat = "dd/MM/yyyy"
            return  dateFormatter.string(from: date!)

        }
    
    func convertDatetotimeFormater(_ date: String) -> String
        {
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "MMMM dd, yyyy hh:mm a"
            let date = dateFormatter.date(from: date)
            dateFormatter.dateFormat = "hh:mm a"
            return  dateFormatter.string(from: date!)

        }
    
    //Core data — Convert NSManagedObject array to json array
    func convertToJSONArray(moArray: [NSManagedObject]) -> Any {
        var jsonArray: [[String: Any]] = []
        for item in moArray {
            var dict: [String: Any] = [:]
            for attribute in item.entity.attributesByName {
                //check if value is present, then add key to dictionary so as to avoid the nil value crash
                if let value = item.value(forKey: attribute.key) {
                    dict[attribute.key] = value
                }
            }
            jsonArray.append(dict)
        }
        return jsonArray
    }
    
    func SaveBabyProfileForApp() {
        let arrOnboarding = DatabaseHelper.shareInstance.getOnboardingData()
        let selectedBabyid = UserDefaults.standard.integer(forKey: _selectedBabyid)
        if let indexValue = arrOnboarding.firstIndex(where: { $0.baby_id == selectedBabyid }){
            print("indexValue-",indexValue)
            
            let selectedBabyDict = arrOnboarding[indexValue]
            let babyBirthdate = selectedBabyDict.birth_date
            _APP_MANAGER.saveBabyBirthDate(babyBirthdate ?? "-")
            
            let BabyHeightcm = selectedBabyDict.baby_length_cm
            _APP_MANAGER.saveBabyHeightcm(BabyHeightcm)
            
            let BabyHeightInc = selectedBabyDict.baby_length_inch
            _APP_MANAGER.saveBabyHeightInc(BabyHeightInc)
            
            let BabyWeightKg = selectedBabyDict.birth_weight_kg
            _APP_MANAGER.saveBabyWeightKg(BabyWeightKg)
            
            let BabyWeightLbs = selectedBabyDict.birth_weight_lbs
            _APP_MANAGER.saveBabyWeightLbs(BabyWeightLbs)
            
            let BabyHeadGrowthCm = selectedBabyDict.baby_Circumference_cm
            _APP_MANAGER.saveBabyHeadGrowthCm(BabyHeadGrowthCm)
            
            let BabyHeadGrowthInc = selectedBabyDict.baby_Circumference_inc
            _APP_MANAGER.saveBabyHeadGrowthInc(BabyHeadGrowthInc)
        }else{
            
            let selectedBabyDict = arrOnboarding[0]
            let babyBirthdate = selectedBabyDict.birth_date
            _APP_MANAGER.saveBabyBirthDate(babyBirthdate ?? "-")
            
            let BabyHeightcm = selectedBabyDict.baby_length_cm
            _APP_MANAGER.saveBabyHeightcm(BabyHeightcm)
            
            let BabyHeightInc = selectedBabyDict.baby_length_inch
            _APP_MANAGER.saveBabyHeightInc(BabyHeightInc)
            
            let BabyWeightKg = selectedBabyDict.birth_weight_kg
            _APP_MANAGER.saveBabyWeightKg(BabyWeightKg)
            
            let BabyWeightLbs = selectedBabyDict.birth_weight_lbs
            _APP_MANAGER.saveBabyWeightLbs(BabyWeightLbs)
            
            let BabyHeadGrowthCm = selectedBabyDict.baby_Circumference_cm
            _APP_MANAGER.saveBabyHeadGrowthCm(BabyHeadGrowthCm)
            
            let BabyHeadGrowthInc = selectedBabyDict.baby_Circumference_inc
            _APP_MANAGER.saveBabyHeadGrowthInc(BabyHeadGrowthInc)
            
            let baby_id = selectedBabyDict.baby_id
            _APP_MANAGER.setSelectedBabyid(babyid: baby_id)
        }
        
        
    }
    
}
