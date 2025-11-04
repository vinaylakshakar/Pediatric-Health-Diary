//
//  InformationCell1.swift
//  Baby_JournalApp
//
//  Created by Silstone on 16/03/21.
//

import UIKit
import CoreLocation
import MapKit

protocol SubjectTableViewCellDelegate {
    func didSelectSegmentControlCell(cell: InformationCell1)
}

class InformationCell1: UITableViewCell, UITextFieldDelegate {
    

    @IBOutlet weak var segment1: UISegmentedControl!
    let manager = CLLocationManager()
    var Lat:Double = 0.0
    var Long:Double = 0.0
    var delegate: SubjectTableViewCellDelegate?

    @IBOutlet weak var bloodtype_select: UIButton!
    @IBOutlet weak var searchLocation_Btn: UIButton!
    @IBOutlet weak var searchHospital_Btn: UIButton!
    @IBOutlet weak var drop: UIButton!
    @IBOutlet weak var segment3: UISegmentedControl!
    @IBOutlet weak var segment2: UISegmentedControl!
    @IBOutlet weak var bottom_line: UIView!
    @IBOutlet weak var location_Label: UILabel!
    @IBOutlet weak var bottom_view: UIView!
    @IBOutlet weak var topConstraint: NSLayoutConstraint!
    var myPickerView: UIPickerView! = UIPickerView()
    @IBOutlet weak var birthModeField: UITextField!
    var activePickerView: Int = 0
    var deliveryModeArray = ["Sigerian", "Normal"]
    @IBOutlet weak var bornHospitalField: UITextField!
    @IBOutlet weak var babyBloodType: UITextField!
    @IBOutlet weak var bloodBankLocation: UITextField!
    @IBOutlet weak var locationHeight: NSLayoutConstraint!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        bloodBankLocation.delegate = self
        segment1.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.black], for: UIControl.State.selected)
//        segment1.items = ["WEEKLY", "MONTHLY", "YEARLY"]
//        segment1.font = UIFont(name: "Avenir-Black", size: 12)
//        segment1.borderColor = UIColor(white: 1.0, alpha: 0.3)
//        segment1.selectedIndex = 1
//        segment1.padding = 4
//        segment1.addTarget(self, action: #selector(ViewController.segmentValueChanged(_:)), for: .valueChanged)

        segment1.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        segment1.layer.cornerRadius = 15.0
        segment2.layer.cornerRadius = 15.0
        segment3.layer.cornerRadius = 15.0

        segment2.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.black], for: UIControl.State.selected)
        segment2.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1);      segment3.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.black], for: UIControl.State.selected)
        segment3.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        self.setPickerView()

        // Initialization code
    }
    
    func onUserAction(data: String)
    {
        print("Data received: \(data)")
    }
    

    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        let location = locations[0]
        let span:MKCoordinateSpan = MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        let myLocation:CLLocationCoordinate2D = CLLocationCoordinate2DMake(location.coordinate.latitude, location.coordinate.longitude)
        print(location.coordinate.latitude)
        print(location.coordinate.longitude)
        Lat = location.coordinate.latitude
        Long = location.coordinate.longitude
        let region:MKCoordinateRegion = MKCoordinateRegion(center: myLocation, span: span)
        print(location.altitude)
        print(location.speed)
        CLGeocoder().reverseGeocodeLocation(location) { (placemark, error) in
            if error != nil
            {
                print("THERE WAS AN ERROR")
            }
            else
            {
                if let place = placemark?[0]
                {
                    
                    if let checker = place.location
                    {

                        self.bloodBankLocation.text = "\(place.locality!), \(place.country!)"
                        manager.stopUpdatingLocation()
                    }
                }
            }
        }
    }


    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setPickerView()  {
        birthModeField.text = deliveryModeArray[0]
        myPickerView.delegate = self
        myPickerView.dataSource = self
        birthModeField.inputView = myPickerView
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        if birthModeField.text == "" {
            birthModeField.text = deliveryModeArray[0]
        }
            print("done click ")
     }

    @IBAction func segment1_Action(_ sender: Any) {
        
//        delegate?.didSelectSegmentControlCell(cell: self)

        if segment1.selectedSegmentIndex == 0
        {

            searchLocation_Btn.isHidden = false
            location_Label.isHidden = false
            bloodBankLocation.isHidden = false
            location_Label.isHidden = false
            bottom_line.isHidden = false
            locationHeight.constant = 77

        }
        else {
            searchLocation_Btn.isHidden = true
            location_Label.isHidden = true
            bloodBankLocation.isHidden = true
            
            location_Label.isHidden = true
            bottom_line.isHidden = true
            locationHeight.constant = 10

        }
        segment1.layer.cornerRadius = 15.0
        segment1.backgroundColor = #colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 1)
    }
    
    @IBAction func segment2_Action(_ sender: Any) {
        segment2.layer.cornerRadius = 15.0
        segment2.backgroundColor = .clear

    }
    
    
    @IBAction func segment3_Action(_ sender: Any) {
        segment3.layer.cornerRadius = 15.0
        segment3.backgroundColor = #colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 1)

    }
}

extension InformationCell1: UIPickerViewDataSource {
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return 2
    }
}

extension InformationCell1: UIPickerViewDelegate {

    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String?
    {
        return deliveryModeArray[row]
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int)
    {
        birthModeField.text = deliveryModeArray[row]
    }
}
//@available(iOS 13.0, *)
//extension InformationCell1: Passdata{
//    
//    
//    func passdata(str: String) {
//    self.bloodBankLocation.text = str
//    }
//    func latitude(lats: Double) {
//    Lat = lats
//    print(Lat)
//    }
//    func longitude(long: Double) {
//    Long = long
//    print(Long)
//    }
//    //S1lst0ne..14
//}


