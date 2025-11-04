//
//  LoginViewModel.swift
//  Baby_JournalApp
//
//  Created by Silstone on 17/03/21.
//

import Foundation
import CoreData

struct LoginViewModel:Codable {
    
   
    var email: String?
    var user_image: String?
    //------------------
}
extension LoginViewModel {
    
    func saveLoginInfo() {
        DatabaseHelper.shareInstance.saveLoginData(LoginModelDict: ["email":email ?? "", "user_image":user_image ?? ""])
    }
//    func updateUserInfo(blockCompletedWithStatus: @escaping blockCompletedWithStatus) {
//        _firebase.updateUserProfileInfo(alias: alias ?? "", jobTitle: jobTitle ?? "", address: address ?? "", myMantra: myMantra ?? "", cityState: cityState ?? "", zipcode: zipcode ?? "", imageUrl: profilePicUrl ?? "") { (isSuccess) in
//            blockCompletedWithStatus(isSuccess)
//        }
//    }
//
//    func updateUserPost(blockCompletedWithStatus: @escaping blockCompletedWithStatus) {
//        _firebase.updateUserLikedPost(likedPost: likedPost) { (isSuccess) in
//            blockCompletedWithStatus(isSuccess)
//        }
//    }
    
    
}
