//
//  RegisterVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 01/02/21.
//

import UIKit
import FirebaseAuth
import Firebase
import iProgressHUD
import LocalAuthentication


class RegisterVC: UIViewController {
    
    @IBOutlet weak var continueBtn: UIButton!
    
     //Mark: Variable
    @IBOutlet weak var emailFld: UITextField!
    @IBOutlet weak var checkBoxBtn: UIButton!
    
    //Mark: Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupProgressHud(view: view)
        // Do any additional setup after loading the view.
    }
    
        
    
    
    //Mark: Action
    @IBAction func signin(_ sender: Any) {
        
        let email = self.emailFld.text?.trimmingCharacters(in: .whitespaces).lowercased()
        guard isValidEmail(testStr: email ?? "") else {
            self.showSnackBarAlert(messageStr: "Enter a valid email.")
            return
        }
        
        guard self.checkBoxBtn.isSelected else {
            self.showSnackBarAlert(messageStr: "Please accept Terms & conditions and Privacy policy.")
            return
        }
//
        self.view.showProgress()
        
        self.showSnackBarAlert(messageStr: "EMAIL LOGGED SUCCESSFULLY")

        Auth.auth().createUser(withEmail: emailFld.text!, password: "123456") { [self] authResult, error in
            
                
            

        if error == nil {
            
        //disable email verification-
         Auth.auth().currentUser?.sendEmailVerification(completion: { (errorInfo) in
            
         if errorInfo == nil {
            
               print("verification email send")
            
         }
         
         else {
            
            print("error")
         }
         })
        }

            self.view.dismissProgress()

            _APP_MANAGER.setUserLogin(state: true)
            _APP_MANAGER.setUserNotofication(state: true)
            _APP_MANAGER.saveUserEmail(email: self.emailFld.text ?? "")
            var loginModel = LoginViewModel()
            loginModel.email = _APP_MANAGER.userEmail
            loginModel.user_image = "abc.jpg"
            loginModel.saveLoginInfo()
            

            
            
            if authResult == nil {
                
                authenticationWithTouchID()

                
            }
            else {

                DispatchQueue.main.async{

                    let viewController:UIViewController = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "userLoggedVC") as! userLoggedVC
                    self.present(viewController, animated: true, completion:   {                   Timer.scheduledTimer(withTimeInterval: 3 , repeats: false, block: {_ in
                        viewController.dismiss(animated: true) {
                            
//                            let viewController1: UIViewController = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "AddRecordVC") as! AddRecordVC
//                                                        self.navigationController?.pushViewController(viewController1,animated: true)

                        }

                    })
            

//                            let VC = self.storyboard?.instantiateViewController(withIdentifier: "AddRecordVC") as! AddRecordVC
//                            self.navigationController?.pushViewController(VC,animated: true)

            

        })
        


    }
    }
        }
    }
    //touch id function ///
    func authenticationWithTouchID() {
            let localAuthenticationContext = LAContext()
            localAuthenticationContext.localizedFallbackTitle = "Use Passcode"

            var authError: NSError?
            let reasonString = "To access the secure data"

            if localAuthenticationContext.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &authError) {
                
                localAuthenticationContext.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reasonString) { success, evaluateError in
                    
                    if success {
                        
//                        let VC = self.storyboard?.instantiateViewController(withIdentifier: "AddRecordVC") as! AddRecordVC
//                        self.navigationController?.pushViewController(VC,animated: true)
                        DispatchQueue.main.async{
                        print("Authentication success by the system")
                        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
                        let homeVC = storyBoard.instantiateViewController(withIdentifier: "AddRecordVC") as! AddRecordVC
                        self.navigationController?.pushViewController(homeVC, animated: true)

                        }
                        //TODO: User authenticated successfully, take appropriate action
                        
                    } else {
                        

                        //TODO: User did not authenticate successfully, look at error and take appropriate action
                        guard let error = evaluateError else {
                            return
                        }
                        
                        print(self.evaluateAuthenticationPolicyMessageForLA(errorCode: error._code))
                        
                        //TODO: If you have choosen the 'Fallback authentication mechanism selected' (LAError.userFallback). Handle gracefully
                        
                    }
                }
            } else {
                
                guard let error = authError else {
                    return
                }
                DispatchQueue.main.async{
                print("Authentication success by the system")
                let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
                let homeVC = storyBoard.instantiateViewController(withIdentifier: "AddRecordVC") as! AddRecordVC
                self.navigationController?.pushViewController(homeVC, animated: true)

                }

                //TODO: Show appropriate alert if biometry/TouchID/FaceID is lockout or not enrolled
                print(self.evaluateAuthenticationPolicyMessageForLA(errorCode: error.code))
            }
        }
        
        func evaluatePolicyFailErrorMessageForLA(errorCode: Int) -> String {
            var message = ""
            if #available(iOS 11.0, macOS 10.13, *) {
                switch errorCode {
                    case LAError.biometryNotAvailable.rawValue:
                        message = "Authentication could not start because the device does not support biometric authentication."
                    
                    case LAError.biometryLockout.rawValue:
                        message = "Authentication could not continue because the user has been locked out of biometric authentication, due to failing authentication too many times."
                    
                    case LAError.biometryNotEnrolled.rawValue:
                        message = "Authentication could not start because the user has not enrolled in biometric authentication."
                    
                    default:
                        message = "Did not find error code on LAError object"

                }
            } else {
                switch errorCode {
                    case LAError.touchIDLockout.rawValue:
                        message = "Too many failed attempts."
                    
                    case LAError.touchIDNotAvailable.rawValue:
                        message = "TouchID is not available on the device"
                    
                    case LAError.touchIDNotEnrolled.rawValue:
                        message = "TouchID is not enrolled on the device"
                    
                    default:
                        message = "Did not find error code on LAError object"

                }
            }
            
            return message;
        }
        
        func evaluateAuthenticationPolicyMessageForLA(errorCode: Int) -> String {
            
            var message = ""
            
            switch errorCode {
                
            case LAError.authenticationFailed.rawValue:
                message = "The user failed to provide valid credentials"
                
            case LAError.appCancel.rawValue:
                message = "Authentication was cancelled by application"
                
            case LAError.invalidContext.rawValue:
                message = "The context is invalid"
                
            case LAError.notInteractive.rawValue:
                message = "Not interactive"
                
            case LAError.passcodeNotSet.rawValue:
                message = "Passcode is not set on the device"
                
            case LAError.systemCancel.rawValue:
                message = "Authentication was cancelled by the system"
                
            case LAError.userCancel.rawValue:
                message = "The user did cancel"
                
            case LAError.userFallback.rawValue:
                message = "The user chose to use the fallback"

            default:
                message = evaluatePolicyFailErrorMessageForLA(errorCode: errorCode)

            }
            
            return message
        }
    

    
    @IBAction func checkBoxBtnTapped(_ sender: Any) {
        
        if (checkBoxBtn.isSelected == true)
        {
            checkBoxBtn.setBackgroundImage(UIImage(named: "blank-check-box"), for: UIControl.State.normal)

            checkBoxBtn.isSelected = false;
        }
        else
        {
            checkBoxBtn.setBackgroundImage(UIImage(named: "checkbox"), for: UIControl.State.normal)

            checkBoxBtn.isSelected = true;
        }
        
    
    

   }
    @IBAction func termsConditionsAction(_ sender: UIButton) {
        
        let vc = self.storyboard?.instantiateViewController(identifier: "TermsConditionsVC") as! TermsConditionsVC
        self.present(vc, animated: true, completion: nil)
    }
    @IBAction func privacyPolicyAction(_ sender: UIButton) {
        
        let vc = self.storyboard?.instantiateViewController(identifier: "PrivacyPolicyVC") as! PrivacyPolicyVC
        self.present(vc, animated: true, completion: nil)
    }
    
}
