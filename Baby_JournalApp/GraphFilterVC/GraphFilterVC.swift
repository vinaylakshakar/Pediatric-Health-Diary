//
//  GraphFilterVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 22/10/21.
//

import UIKit

protocol GraphFilterDelegate {
    func selectedOption(month: String)
}


class GraphFilterVC: UIViewController {

    var delegate : GraphFilterDelegate!
    var filterOptionsArray = [String]()
    var filterSet = Set<String>()
    @IBOutlet weak var filterTable: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
    }

    override func viewDidAppear(_ animated: Bool) {
        //create an empty array of dates
        var datesFormated = [Date]()

        let initialDateFormatter = DateFormatter()
        initialDateFormatter.dateFormat = "MMMM dd, yyyy"

        for i in filterOptionsArray {
            let date = initialDateFormatter.date(from: i)
            //but you have to make sure that the date format of the strings match the date formatter, otherwise it will crash
            
            datesFormated.append(date!)
        }

        //then change the format to the one you need
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "MMMM, yyyy"

        for date in datesFormated {
            
            let date = dateFormatter.string(from: date)
            
            print(date)
            filterSet.insert(date)
        }
        
        filterOptionsArray.removeAll()
        filterOptionsArray.append("Week")
        filterOptionsArray.append(contentsOf: filterSet)
        filterTable.reloadData()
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

extension GraphFilterVC: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        filterOptionsArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell",
                                                 for: indexPath)
        cell.textLabel?.text = filterOptionsArray[indexPath.row]
        cell.textLabel?.font = UIFont(name: "Poppins-Regular", size: 16)
    
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        self.delegate?.selectedOption(month: filterOptionsArray[indexPath.row])
        self.view.removeFromSuperview()
        filterTable.reloadData()
    }
    
    
}

