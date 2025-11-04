//
//  AppConstants.swift
//  JoyPlus
//
//  Created by Silstone on 22/09/20.
//  Copyright © 2020 SilstoneGroup. All rights reserved.
//

import UIKit

typealias blockCompletedWithStatus = (Bool) -> Void
typealias blockCompletedWith = (Bool, String) -> Void
typealias completionHandlerWithResponseData = (Bool, Any?, String) -> Void

let _APP_DELEGATE   =   UIApplication.shared.delegate as! AppDelegate
let _SCENE_DELEGATE = UIApplication.shared.connectedScenes.first!.delegate as! SceneDelegate
let _APP_MANAGER    =   AppManager.shared

var _isSelfAssesmentTakenBeforeRegister = false
var selectedTab = 0
let _Grow_and_Learn = "Grow and Learn"
let _Terms_Conditions = "TermsConditions"
