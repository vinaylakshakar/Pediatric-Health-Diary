//
//  SearchLocationVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 26/05/21.
//

import UIKit
import MapKit

protocol PassdataDelegate {
  func passdata(address: String)
}

@available(iOS 13.0, *)

class SearchLocationVC: UIViewController, UISearchBarDelegate {
    
    var searchCompleter = MKLocalSearchCompleter()
    var searchResults = [MKLocalSearchCompletion]()
    var text:String = ""
    var mainViewController: InformationCell1?
    let data = ""
    var commonFunctions = commonClass()
    var delegate: PassdataDelegate!

    @IBOutlet weak var searchBar: UISearchBar!
    @IBOutlet weak var searchLocationTable: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        searchBar.delegate = self
        searchCompleter.delegate = self
        searchLocationTable.isHidden = true
        
        searchBar.becomeFirstResponder()

        // Do any additional setup after loading the view.
    }
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        searchCompleter.queryFragment = searchText
        searchLocationTable.isHidden = false
        searchLocationTable.reloadData()
    }
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searchLocationTable.isHidden = true
        searchLocationTable.reloadData()
    }
    
    func searchBarTextDidEndEditing(_ searchBar: UISearchBar) {
        searchLocationTable.reloadData()
    }
   

    @IBAction func backAction(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)

    }
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}

@available(iOS 13.0, *)
extension SearchLocationVC: MKLocalSearchCompleterDelegate {

    func completerDidUpdateResults(_ completer: MKLocalSearchCompleter) {
        searchResults = completer.results
        searchLocationTable.reloadData()
    }

    func completer(_ completer: MKLocalSearchCompleter, didFailWithError error: Error) {
        // handle error
    }
    
}

@available(iOS 13.0, *)
extension SearchLocationVC: UITableViewDataSource,UITableViewDelegate {

    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return searchResults.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let searchResult = searchResults[indexPath.row]
        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: nil)
        cell.textLabel?.text = searchResult.title
        cell.detailTextLabel?.text = searchResult.subtitle
     
        return cell
    }

   func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)

        let completion = searchResults[indexPath.row]

        let searchRequest = MKLocalSearch.Request(completion: completion)
        let search = MKLocalSearch(request: searchRequest)
        search.start { (response, error) in
            let latitude  = response?.mapItems[0].placemark.coordinate.latitude
            let longitude  = response?.mapItems[0].placemark.coordinate.longitude
          
            let coordinate = response?.mapItems[0].placemark.coordinate
            let Address = "\(response?.mapItems[0].placemark.name ?? "")" + " ,\(response?.mapItems[0].placemark.administrativeArea ?? "")"
            
            print(String(describing: Address))
            
            self.searchLocationTable.isHidden = true
            
            self.mainViewController?.onUserAction(data: "gfjhgjh")
            self.delegate.passdata(address: "\(Address)")

            //self.navigationController?.popViewController(animated: true)
             self.dismiss(animated: true, completion: nil)
          
        }
    }
}


