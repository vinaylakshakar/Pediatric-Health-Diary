//
//  breastFeedVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 24/02/21.
//

import UIKit
import Charts

class breastFeedVC: UIViewController, UITableViewDelegate,UITableViewDataSource,ChartViewDelegate,UIPickerViewDataSource, UIPickerViewDelegate, GraphFilterDelegate {
    
    @IBOutlet weak var timePickerView: UIView!
    
    @IBOutlet weak var chartView: UIView!
    var timer = Timer()
    let timeInterval:TimeInterval = 0.5
    let timerEnd:TimeInterval = 0.0
    var timeCount:TimeInterval = 7200.0 // seconds or 2 hours
    //var hour:Int = 0
    var minutes:Int = 0
    //var seconds:Int = 0
    //var endhour:Int = 0
    var endminutes:Int = 0
    //var endseconds:Int = 0
    @IBOutlet weak var endTimepicker: UIPickerView!
    @IBOutlet weak var endTimePickerView: UIView!
    @IBOutlet weak var historyview: UIView!
    @IBOutlet weak var historyLabel: UILabel!
    @IBOutlet weak var rightBtn: UIButton!
    @IBOutlet weak var leftBtn: UIButton!
    @IBOutlet weak var rightLabel: UILabel!
    @IBOutlet weak var leftLabel: UILabel!
    @IBOutlet weak var weekDropBtn: UIButton!
    @IBOutlet weak var weekLabel: UILabel!
    @IBOutlet weak var breast_feedLabel: UILabel!
    @IBOutlet weak var empty_View: UIView!
    var arrbreastFeed = [BreastFeeding]()
    var arrayofArrayBreastFeed = [NSArray]()
    var arrBreastFeedSectionArray = [String]()
    var filterOptionsArray = [String]()
    @IBOutlet weak var PickerView: UIPickerView!
    var xVals = [String]()
    var yVals = [BarChartDataEntry]()
    @IBOutlet weak var graphView: BarChartView!
    @IBOutlet weak var logBreastFeeding: UIButton!
    @IBOutlet weak var backView: UIButton!
    @IBOutlet weak var historyTable: UITableView!
    @IBOutlet weak var table: UITableView!
    @IBOutlet weak var bottomSheet: UIView!
    var days: [String] = []
    //var teacher = ["MONTH","WEEK","DAY","AWARDS"]
    @IBOutlet weak var sideLabel: UILabel!
    @IBOutlet weak var collectionGraphview: UICollectionView!
    
    var monthly = ["JAN","FEB","MAR","APR","MAY","JUNE","JULY","AUG","SEP","OCT","NOV","DEC"]
    var leftFeeding = [0.0]
    var rightFeeding = [0.0]
    
    var isEditBreatFeedData = false
    @IBOutlet weak var editBreastFeedLable: UILabel!
    var EditIndexPathValue:IndexPath?
    //From TimeLine
    var isFromTimeLine = false
    var isEditFromTimeLine = false
    var EditTimeLineDict = [String:Any]()

    override func viewDidLoad() {
        super.viewDidLoad()
        endTimePickerView.isHidden = true
        endTimepicker.delegate = self
        endTimepicker.dataSource = self
        PickerView.delegate = self
        PickerView.dataSource = self
        timePickerView.isHidden = true
        bottomSheet.isHidden = true
        backView.isHidden = true
        historyTable.tableFooterView = UIView(frame: .zero)
        sideLabel.transform = CGAffineTransform(rotationAngle : (270 * CGFloat(2 * Double.pi)) / 360.0)
        chartView.isHidden = false
        historyview.isHidden = true
        historyLabel.isHidden = true
        historyTable.isHidden = true
        
//        historyTable.estimatedRowHeight = 50
//        historyTable.rowHeight = UITableView.automaticDimension

//        graphView.isHidden = true
//        historyLabel.isHidden = true
        let nib = UINib(nibName: "historyHeader", bundle: nil)
        historyTable.register(nib, forHeaderFooterViewReuseIdentifier: "historyHeader")
        graphView.delegate = self
        days = ["mon", "tue", "wed", "thu", "fri", "sat", "sun"]
        
        //print("week dates-",self.getAllDatesofWeek(weekArray: days as NSArray))
        
        //...


        let legend = graphView.legend
        legend.enabled = false
        legend.horizontalAlignment = .right
        legend.verticalAlignment = .top
        legend.orientation = .vertical
        legend.drawInside = true
        legend.yOffset = 3.0;
        legend.xOffset = 10.0;
        legend.yEntrySpace = 0.0;
        legend.font = UIFont(name: "Inter-Medium", size: 10.0)!
        legend.textColor = #colorLiteral(red: 0.4, green: 0.4, blue: 0.4, alpha: 1)


        let xaxis = graphView.xAxis
//        xaxis.valueFormatter = axisFormatDelegate
        xaxis.drawGridLinesEnabled = false
        xaxis.labelPosition = .bottom
        xaxis.centerAxisLabelsEnabled = false
        xaxis.valueFormatter = IndexAxisValueFormatter(values:self.arrBreastFeedSectionArray)
//        xaxis.valueFormatter = IndexAxisValueFormatter(values:self.days)
        xaxis.granularity = 1
//        xaxis.labelCount = arrBreastFeedSectionArray.count
        graphView.xAxis.granularityEnabled = true
        graphView.xAxis.setLabelCount(arrBreastFeedSectionArray.count, force: true)
        graphView.xAxis.labelFont = UIFont(name: "Inter-Medium", size: 10.0)!
        graphView.xAxis.labelTextColor = #colorLiteral(red: 0.4, green: 0.4, blue: 0.4, alpha: 1)
//        graphView.xAxis.labelRotationAngle = 270

        let leftAxisFormatter = NumberFormatter()
        leftAxisFormatter.maximumFractionDigits = 1

        let yaxis = graphView.leftAxis
        yaxis.spaceTop = 0.35
        yaxis.axisMinimum = 0
        yaxis.drawGridLinesEnabled = true
        yaxis.labelFont = UIFont(name: "Inter-Medium", size: 10.0)!
        yaxis.labelTextColor = #colorLiteral(red: 0.4, green: 0.4, blue: 0.4, alpha: 1)

        graphView.rightAxis.enabled = false

       //axisFormatDelegate = self
//        getBreastFeedData()
        //setChart()


        // Do any additional setup after loading the view.
    }
    override func viewWillAppear(_ animated: Bool) {
       // historyTable.reloadData()
        table.reloadData()
        if isFromTimeLine {
            self.showTimeLinePopup()
        }else{
            getBreastFeedData()
        }
       
        
    }
    
    func showTimeLinePopup()  {
        if isEditFromTimeLine {
            setEditLayoutForTimeLine(editDictionary: EditTimeLineDict as NSDictionary)
        }else{
            self.action_OpenSheet(self)
        }
    }
    
    func setEditLayoutForTimeLine(editDictionary:NSDictionary) {
        table.reloadData()
        self.isEditBreatFeedData = true
        self.action_OpenSheet(self)
        
        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = table.cellForRow(at: indexPath as IndexPath)! as! insightFeedCell1
        feedCell.left_BreastFld.text = editDictionary["left_breast_time"] as? String

        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let feed_Cell1 = table.cellForRow(at: indexPath1 as IndexPath)! as! insightFeedCell2
        feed_Cell1.right_BreastFld.text = editDictionary["right_breast_time"] as? String

        let indexPath2 = NSIndexPath(row: 2, section: 0)
        let feed_Cell2 = table.cellForRow(at: indexPath2 as IndexPath)! as! insightFeedCell3
        feed_Cell2.datepicker.text = editDictionary["breastfeed_date"] as? String

        let indexPath3 = NSIndexPath(row: 3, section: 0)
        let feed_Cell3 = table.cellForRow(at: indexPath3 as IndexPath)! as! insightFeedCell4
        feed_Cell3.timeFld.text = editDictionary["breastfeed_time"] as? String
         
        let indexPath4 = NSIndexPath(row: 4, section: 0)
        let feed_Cell4 = table.cellForRow(at: indexPath4 as IndexPath)! as! insightFeedCell5
        feed_Cell4.add_notefld.text = editDictionary["breastfeed_note"] as? String
    }
//    override func viewDidLayoutSubviews() {
//        DispatchQueue.main.async {
//          var frame = self.historyTable.frame
//          frame.size.height = self.historyTable.contentSize.height
//           self.historyTable.frame = frame
//        }
//    }
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        
        if pickerView == PickerView {
        return 1
        }
        else if pickerView == endTimepicker {
            return 1

        }
        else {
            return 1
        }
        
        return Int()
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        
        if pickerView == PickerView {

        switch component {
        case 0:
            return 61

        default:
            return 0
          }
        }
        else if pickerView == endTimepicker {

        switch component {
        case 0:
//            return 25
//        case 1,2:
            return 61

        default:
            return 0
          }
        }
        return 0
    }

    func pickerView(_ pickerView: UIPickerView, widthForComponent component: Int) -> CGFloat {
        if pickerView == PickerView {
            return PickerView.frame.size.width/1

        }
        else if pickerView == endTimepicker {
            
        return PickerView.frame.size.width/1
        }
        else {
            return PickerView.frame.size.width/1

        }
        return PickerView.frame.size.width/1

    }

    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        if pickerView == PickerView {
            return "\(row) Minute"
//        switch component {
//        case 0:
//            return "\(row) Hour"
//        case 1:
//            return "\(row) Minute"
//        case 2:
//            return "\(row) Second"
//        default:
//            return ""
//        }
        }
        else if pickerView == endTimepicker {
            return "\(row) Minute"
//        switch component {
//        case 0:
//            return "\(row) Hour"
//        case 1:
//            return "\(row) Minute"
//        case 2:
//            return "\(row) Second"
//        default:
//            return ""
//        }
        }
        return ""
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        if pickerView == PickerView {
            minutes = row
//        switch component {
//        case 0:
//            hour = row
//        case 1:
//            minutes = row
//        case 2:
//            seconds = row
//        default:
//            break;
//        }
    }
        else if pickerView == endTimepicker {
            
            endminutes = row
//            switch component {
//            case 0:
//                endhour = row
//            case 1:
//                endminutes = row
//            case 2:
//                endseconds = row
//            default:
//                break;
//            }

        }
    }

        
    
    
    @IBAction func showhidechartAction(_ sender: UIButton) {
        if !sender.isSelected {
            historyTable.isHidden = false
            sender.isSelected = true
            historyview.isHidden = false
            chartView.isHidden = true
            historyLabel.isHidden = false

        }else {
            historyTable.isHidden = true
            sender.isSelected = false
            historyview.isHidden = true
            chartView.isHidden = false
            historyLabel.isHidden = true
       }
        
    
    }


    @IBAction func save_View(_ sender: Any) {
        
        if isEditBreatFeedData {
            EditBreastFeedingTable()
        }else{
            SaveBreastFeedingTable()
        }
        

        
    }
    //functions
    @IBAction func addNewtimeTable(_ sender: Any) {
        bottomSheet.isHidden = false
        backView.isHidden = false
        self.tabBarController?.tabBar.isHidden = true

    }
    
    func SaveBreastFeedingTable() {
        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = table.cellForRow(at: indexPath as IndexPath) as? insightFeedCell1
        

        guard let FeedingType = feedCell!.left_BreastFld.text, FeedingType.trimmingCharacters(in: .whitespaces).count > 0  else {
            
            self.showSnackBarAlert(messageStr: "Please Enter Left Breast Feeding Time")
            return
        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let breastfeedCell1 = table.cellForRow(at: indexPath1 as IndexPath)! as? insightFeedCell2
        
        guard let FeedingType1 = breastfeedCell1!.right_BreastFld.text, FeedingType1.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please Enter Right Breast Feeding Source")
            return
        }
        let indexPath2 = NSIndexPath(row: 2, section: 0)
        let breastfeedCell2 = table.cellForRow(at: indexPath2 as IndexPath)! as? insightFeedCell3
        guard let FeedingType2 = breastfeedCell2!.datepicker.text, FeedingType2.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please Enter Breast Feeding Date")
            return
        }
        let indexPath3 = NSIndexPath(row: 3, section: 0)
        let feed_Cell3 = table.cellForRow(at: indexPath3 as IndexPath)! as? insightFeedCell4
        
        guard let FeedingType3 = feed_Cell3!.timeFld.text, FeedingType3.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please Enter Breast Feeding Time")
            return
        }
        
        let indexPathNote = NSIndexPath(row: 4, section: 0)
        let NoteCell = table.cellForRow(at: indexPathNote as IndexPath)! as? insightFeedCell5
        let breastfeed_note = NoteCell!.add_notefld.text
        
             backView.isHidden = true
             bottomSheet.isHidden = true
            self.tabBarController?.tabBar.isHidden = false

        let BreastFeedModel = BreastFeedViewModel()
        BreastFeedModel.left_breast_time = FeedingType
        BreastFeedModel.right_breast_time = FeedingType1
        BreastFeedModel.breastfeed_date = FeedingType2
        BreastFeedModel.breastfeed_time = FeedingType3
        BreastFeedModel.breastfeed_note = breastfeed_note
        BreastFeedModel.baby_id = _APP_MANAGER.selectedBabyid
        BreastFeedModel.breastfeed_id = Int64(Date().timeIntervalSince1970)
        BreastFeedModel.SaveBreastFeedingTable()
        self.showSnackBarAlert(messageStr: "BREASTFEEDING LOGGED SUCCESSFULLY")

      getBreastFeedData()

        // SaveFeedingTable()
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
    }
    
    func EditBreastFeedingTable() {

        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = table.cellForRow(at: indexPath as IndexPath) as? insightFeedCell1
        
        guard let FeedingType = feedCell!.left_BreastFld.text, FeedingType.trimmingCharacters(in: .whitespaces).count > 0  else {
            
            self.showSnackBarAlert(messageStr: "Please Enter Left Breast Feeding Time")
            return
        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let breastfeedCell1 = table.cellForRow(at: indexPath1 as IndexPath)! as? insightFeedCell2
        
        guard let FeedingType1 = breastfeedCell1!.right_BreastFld.text, FeedingType1.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please Enter Right Breast Feeding Source")
            return
        }
        let indexPath2 = NSIndexPath(row: 2, section: 0)
        let breastfeedCell2 = table.cellForRow(at: indexPath2 as IndexPath)! as? insightFeedCell3
        guard let FeedingType2 = breastfeedCell2!.datepicker.text, FeedingType2.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please Enter Breast Feeding Date")
            return
        }
        let indexPath3 = NSIndexPath(row: 3, section: 0)
        let feed_Cell3 = table.cellForRow(at: indexPath3 as IndexPath)! as? insightFeedCell4
        
        guard let FeedingType3 = feed_Cell3!.timeFld.text, FeedingType3.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please Enter Breast Feeding Time")
            return
        }
        
        let indexPathNote = NSIndexPath(row: 4, section: 0)
        let NoteCell = table.cellForRow(at: indexPathNote as IndexPath)! as? insightFeedCell5
        let breastfeed_note = NoteCell!.add_notefld.text
        
             backView.isHidden = true
             bottomSheet.isHidden = true
            self.tabBarController?.tabBar.isHidden = false

        let BreastFeedModel = BreastFeedViewModel()
        BreastFeedModel.left_breast_time = FeedingType
        BreastFeedModel.right_breast_time = FeedingType1
        BreastFeedModel.breastfeed_date = FeedingType2
        BreastFeedModel.breastfeed_time = FeedingType3
        BreastFeedModel.breastfeed_note = breastfeed_note
        
        if isEditFromTimeLine {
            let babyid = EditTimeLineDict["baby_id"] as? Int64
            let breastfeed_id = EditTimeLineDict["breastfeed_id"] as? Int64
            print(babyid!,breastfeed_id!)
            BreastFeedModel.baby_id = babyid
            BreastFeedModel.breastfeed_id = breastfeed_id
        }else{
            let array = arrayofArrayBreastFeed[EditIndexPathValue!.section] as? [BreastFeeding]
            let EditDataDict = array![EditIndexPathValue!.row]
            
            BreastFeedModel.baby_id = EditDataDict.baby_id
            BreastFeedModel.breastfeed_id = EditDataDict.breastfeed_id
        }
        
        BreastFeedModel.editInfo()
        self.showSnackBarAlert(messageStr: "DATA UPDATED SUCCESSFULLY")
        isEditBreatFeedData = false

      getBreastFeedData()

        // SaveFeedingTable()
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
    }
    
    func getBreastFeedData() {
        
        self.arrbreastFeed = DatabaseHelper.shareInstance.getBreastFeedData()
        
        //let array = DatabaseHelper.shareInstance.getBreastFeedData()
        
        arrBreastFeedSectionArray.removeAll()
        arrayofArrayBreastFeed.removeAll()
        leftFeeding.removeAll()
        rightFeeding.removeAll()
        
        if arrbreastFeed.count == 0 {
            print("error")
            self.empty_View.isHidden = false
        }
        else {
            self.empty_View.isHidden = true
            let BreastFeedDataDictionary = Dictionary(grouping: arrbreastFeed, by: { $0.breastfeed_date! })
            for (key, value) in BreastFeedDataDictionary {
                print("\(key) -> \(value)")
                arrBreastFeedSectionArray.append(key)
               // arrayofArrayBreastFeed.append(value as NSArray)
                }
            
            filterOptionsArray = arrBreastFeedSectionArray
            let array:[String] = arrBreastFeedSectionArray
            self.arrBreastFeedSectionArray = array.sorted(by:{ (firstItem, secondItem) -> Bool in
                let dateFormatter = DateFormatter()
                dateFormatter.dateFormat = "MMMM dd, yyyy"

                if let dateAString = firstItem as? String,
                   let dateBString = secondItem as? String,
                    let dateA = dateFormatter.date(from: dateAString),
                    let dateB = dateFormatter.date(from: dateBString){
                    return dateA.compare(dateB) == .orderedAscending
                }
                return false
            } )
            
            for dateStr in arrBreastFeedSectionArray {
                var array = [BreastFeeding]()
                var totalLeft: Double = Double()
                var totalRight: Double = Double()
                
                for Dict in arrbreastFeed {
                    if Dict.breastfeed_date == dateStr {
                        array.append(Dict)
                        totalLeft += Double(Dict.left_breast_time!)!
                        totalRight += Double(Dict.right_breast_time!)!
                    }
                }
                arrayofArrayBreastFeed.append(array as NSArray)
                leftFeeding.append(totalLeft)
                rightFeeding.append(totalRight)


            }
            
           // print("self.arrBreastFeedSectionArray-",self.arrBreastFeedSectionArray)
        
        }
        collectionGraphview.reloadData()
        historyTable.reloadData()
//        setChart()
    }
    
//    func getAllDatesofWeek(weekArray:NSArray) -> NSArray {
//        var currentWeekDates = [String]()
//
//        for day in weekArray {
//            let date = AppLaunch.getAllWeekDates(day:day as! String)
//            currentWeekDates.append(date)
//        }
//
//        return currentWeekDates as NSArray
//    }



    @objc func buttonAction (breastFeed_id:Int64, indexPath:IndexPath) {
        let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

        let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                        
        {
            (alert: UIAlertAction!) -> Void in
            let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this data?", preferredStyle: .alert)
            alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
            alertmessage.addAction(UIAlertAction(title: "Delete", style: .default, handler: { (alert: UIAlertAction!) -> Void in

                let BreastFeedModel = BreastFeedViewModel()
                BreastFeedModel.breastfeed_id = breastFeed_id
                
                BreastFeedModel.deleteInfo()
                self.showSnackBarAlert(messageStr: "DATA DELETED SUCCESSFULLY")
                self.getBreastFeedData()
            }))

            self.present(alertmessage, animated: true, completion: nil)
            print("Delete")
            

        })
        saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")



        let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
        {
            (alert: UIAlertAction!) -> Void in
            print("Edit")
            self.tabBarController?.tabBar.isHidden = true
            self.isEditBreatFeedData = true
            self.action_OpenSheet(self)
            self.setEditBreastFeedingLayout(indexPath: indexPath)

        })
        deleteAction.setValue(UIColor.black, forKey: "titleTextColor")


        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler:
        {
            (alert: UIAlertAction!) -> Void in
            print("Cancelled")
        })
        cancelAction.setValue(UIColor.black, forKey: "titleTextColor")
        optionMenu.addAction(deleteAction)
        optionMenu.addAction(saveAction)
        optionMenu.addAction(cancelAction)
        
        self.present(optionMenu, animated: true, completion: nil)



    }
    
    func setEditBreastFeedingLayout(indexPath: IndexPath)  {

        EditIndexPathValue = indexPath
        let array = arrayofArrayBreastFeed[indexPath.section] as? [BreastFeeding]
        let EditDataDict = array![indexPath.row]

        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = table.cellForRow(at: indexPath as IndexPath)! as! insightFeedCell1
        feedCell.left_BreastFld.text = EditDataDict.left_breast_time

        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let feed_Cell1 = table.cellForRow(at: indexPath1 as IndexPath)! as! insightFeedCell2
        feed_Cell1.right_BreastFld.text = EditDataDict.right_breast_time

        let indexPath2 = NSIndexPath(row: 2, section: 0)
        let feed_Cell2 = table.cellForRow(at: indexPath2 as IndexPath)! as! insightFeedCell3
        feed_Cell2.datepicker.text = EditDataDict.breastfeed_date

        let indexPath3 = NSIndexPath(row: 3, section: 0)
        let feed_Cell3 = table.cellForRow(at: indexPath3 as IndexPath)! as! insightFeedCell4
        feed_Cell3.timeFld.text = EditDataDict.breastfeed_time
         
        let indexPath4 = NSIndexPath(row: 4, section: 0)
        let feed_Cell4 = table.cellForRow(at: indexPath4 as IndexPath)! as! insightFeedCell5
        feed_Cell4.add_notefld.text = EditDataDict.breastfeed_note
         

 
    }

    func setChart() {
        graphView.noDataText = "You need to provide data for the chart."
           var dataEntries: [BarChartDataEntry] = []
           var dataEntries1: [BarChartDataEntry] = []

           for var i in 0..<self.arrBreastFeedSectionArray.count where i < 7 {
            let dataEntry = BarChartDataEntry(x: Double(i) , y: self.leftFeeding[i])
               dataEntries.append(dataEntry)
//
            let dataEntry1 = BarChartDataEntry(x: Double(i) , y: self.rightFeeding[i])
               dataEntries1.append(dataEntry1)

               //stack barchart
//            _ = BarChartDataEntry(x: Double(i), yValues:  [self.unitsSold[i],self.unitsBought[i]], data: "groupChart")



           }

        let chartDataSet = BarChartDataSet(entries: dataEntries, label: "Left")
        let chartDataSet1 = BarChartDataSet(entries: dataEntries1, label: "Right")
        chartDataSet.colors = [#colorLiteral(red: 0.2392156863, green: 0.1529411765, blue: 0.6588235294, alpha: 1)]
        chartDataSet1.colors = [#colorLiteral(red: 0.3058823529, green: 0.8, blue: 0.8784313725, alpha: 1)]

           let dataSets: [BarChartDataSet] = [chartDataSet,chartDataSet1]
        
//        chartDataSet.drawValuesEnabled = true
//        chartDataSet.highlightLineWidth = 3
//
//        chartDataSet1.drawValuesEnabled = true
//        chartDataSet1.highlightLineWidth = 3
           //chartDataSet.colors = ChartColorTemplates.colorful()
           //let chartData = BarChartData(dataSet: chartDataSet)
        let chartData = BarChartData(dataSets: dataSets)

//           let chartData = BarChartData(dataSets: dataSets)
        let n = Double(dataSets.count)
        let groupSpace = 2.0 * n
        let barSpace = 0.2 * n
        let barWidth = (1 - (n * barSpace) - groupSpace) / n           // (0.3 + 0.05) * 2 + 0.3 = 1.00 -> interval per "group"

           let groupCount = self.arrBreastFeedSectionArray.count
           let startYear = 0
        chartData.barWidth = Double(2.0)
        graphView.xAxis.axisMinimum = Double(startYear)
           let gg = chartData.groupWidth(groupSpace: groupSpace, barSpace: barSpace)
           print("Groupspace: \(gg)")
        graphView.xAxis.axisMaximum = Double(startYear) + gg * Double(groupCount)
        graphView.setVisibleXRange(minXRange: 50, maxXRange: 50)
        graphView.animate(xAxisDuration: 1.0, yAxisDuration: 1.0)
        chartDataSet.drawValuesEnabled = true
        graphView.fitBars = true
        chartData.barWidth = Double(2.0)


           chartData.groupBars(fromX: Double(startYear), groupSpace: groupSpace, barSpace: barSpace)
           chartData.groupWidth(groupSpace: groupSpace, barSpace: barSpace)
        graphView.notifyDataSetChanged()

        graphView.data = chartData
           //background color
        graphView.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)

           //chart animation
        graphView.animate(yAxisDuration: 1.0, easingOption: .easeInOutBounce)
        graphView.dragEnabled = true
        let customFormater = CustomFormatter()
        customFormater.labels = self.arrBreastFeedSectionArray
        
        graphView.xAxis.valueFormatter = customFormater
//        graphView.xAxis.valueFormatter = IndexAxisValueFormatter(values: self.arrBreastFeedSectionArray)
       }


    @IBAction func CancelAction(_ sender: Any) {
        
        timePickerView.isHidden = true
        bottomSheet.isHidden = false
        backView.isHidden = false

        
    }
    
    
    
    @IBAction func back_action(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)

    }
    @IBAction func cross_View(_ sender: Any) {
        
        if arrbreastFeed.count == 0 {
        isEditBreatFeedData = false
        bottomSheet.isHidden = true
        backView.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
            self.empty_View.isHidden = false
        }
        else {
            isEditBreatFeedData = false
            bottomSheet.isHidden = true
            backView.isHidden = true
            self.tabBarController?.tabBar.isHidden = false
            self.empty_View.isHidden = true
        }
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
    }
    
    @IBAction func action_OpenSheet(_ sender: Any) {
        
        if isEditBreatFeedData{
            editBreastFeedLable.text = "Edit Breast Feeding"
            let indexPath = NSIndexPath(row: 0, section: 0)
            let feedCell = table.cellForRow(at: indexPath as IndexPath)! as! insightFeedCell1
            feedCell.MinuteUnit.text = "Minutes"
            let indexPath1 = NSIndexPath(row: 1, section: 0)
            let feedCell1 = table.cellForRow(at: indexPath1 as IndexPath)! as! insightFeedCell2
            feedCell1.minuteunit.text = "Minutes"

        }else{
            editBreastFeedLable.text = "Breast Feeding"
            let indexPath = NSIndexPath(row: 0, section: 0)
            let feedCell = table.cellForRow(at: indexPath as IndexPath)! as! insightFeedCell1
            feedCell.MinuteUnit.text = ""
            let indexPath1 = NSIndexPath(row: 1, section: 0)
            let feedCell1 = table.cellForRow(at: indexPath1 as IndexPath)! as! insightFeedCell2
            feedCell1.minuteunit.text = ""

            table.reloadData()
        }
        self.empty_View.isHidden = true
        bottomSheet.isHidden = false
        backView.isHidden = false
        self.tabBarController?.tabBar.isHidden = true

    }
    func numberOfSections(in tableView: UITableView) -> Int {
        if tableView == table {
            
            return 1
        }
        if tableView == historyTable {
            
            return arrBreastFeedSectionArray.count
        }
        
        return 1
        
    }
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if tableView == table {
            
            return UITableViewHeaderFooterView()
        }
        
        else if tableView == historyTable {
            let headerCell1 = Bundle.main.loadNibNamed("historyHeader", owner: self, options: nil)?.first as? historyHeader
            headerCell1?.headerDateLabel.text = arrBreastFeedSectionArray[section]
        return headerCell1

        }
        
        return UITableViewHeaderFooterView()

     }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if tableView == table {
            return 0
        }
        
        else if tableView == historyTable {
            return 40
        }
        
        return CGFloat(Int())
    }


    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            if tableView == table {
                
                return 5
                
            }
            else if tableView == historyTable {
                
                let array = arrayofArrayBreastFeed[section]
                
                return array.count
                
            }
            
            return Int(CGFloat())
        }
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if tableView == table {
            
            if indexPath.row == 0 {
                return 70
            }
            else if indexPath.row == 1 {
                return 50
            }
            else if indexPath.row == 2 {
                return 50
            }
            else if indexPath.row == 3 {
                return 50
            }
            else if indexPath.row == 4 {
                return 100
            }

        }
        else if tableView == historyTable {
            
            return 40
            
        }

        return CGFloat()
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView == table {
            if indexPath.row == 0 {
                let cell =  tableView.dequeueReusableCell(withIdentifier: "insightFeedCell1", for: indexPath) as! insightFeedCell1
                cell.left_BreastFld.text = ""
                cell.timeDropBtn.addTarget(self,action: #selector(opentimeSheet), for:.touchUpInside)

                return cell
            }
            else if indexPath.row == 1 {
                let cell =  tableView.dequeueReusableCell(withIdentifier: "insightFeedCell2", for: indexPath) as! insightFeedCell2
                cell.right_BreastFld.text = ""
                cell.time2dropBtn.addTarget(self,action: #selector(opentimeSheet1), for:.touchUpInside)

                return cell

            }
            else if indexPath.row == 2 {
                let cell =  tableView.dequeueReusableCell(withIdentifier: "insightFeedCell3", for: indexPath) as! insightFeedCell3
                let formatter = DateFormatter()
                formatter.dateStyle = .medium
                formatter.timeStyle = .none
                formatter.dateFormat = "MMMM dd, yyyy"
                cell.datepicker.text = formatter.string(from: NSDate() as Date)
                //cell.datepicker.text = ""
                return cell

            }
            else if indexPath.row == 3 {
                let cell =  tableView.dequeueReusableCell(withIdentifier: "insightFeedCell4", for: indexPath) as! insightFeedCell4
                let Timeformatter = DateFormatter()
                Timeformatter.dateFormat = "hh:mm a"
                cell.timeFld.text = Timeformatter.string(from: NSDate() as Date)
                //cell.timeFld.text = ""
                return cell

            }
            else if indexPath.row == 4 {
                let cell =  tableView.dequeueReusableCell(withIdentifier: "insightFeedCell5", for: indexPath) as! insightFeedCell5
                cell.add_notefld.text = ""
                return cell

            }

        }
        else if tableView == historyTable {
            let cell = tableView.dequeueReusableCell(withIdentifier: "chart_historyCell", for: indexPath) as! chart_historyCell
           // historyTable.frame.size = historyTable.contentSize
            let array = arrayofArrayBreastFeed[indexPath.section] as? [BreastFeeding]
            cell.timefld.text = array![indexPath.row].breastfeed_time
            let rightTuple = minutesToHoursAndMinutes(Int((array![indexPath.row].right_breast_time)!)!)
            var rigthTime = ""
//
            if rightTuple.hours == 0 {
                rigthTime = "\(rightTuple.leftMinutes)" + " mins"
            }
            else if rightTuple.leftMinutes == 0 {

                rigthTime = "\(rightTuple.hours)" + " hour"
            }
            else{
                rigthTime = "\(rightTuple.hours) h " + "\(rightTuple.leftMinutes) m"
            }
            //rightTuple.hours  /// 1
            //rightTuple.leftMinutes /// 40
            
            cell.duration_time?.text = rigthTime
            
            let leftTuple = minutesToHoursAndMinutes(Int(array![indexPath.row].left_breast_time!)!)
            var lefthTime = ""
            if leftTuple.hours == 0 {
                lefthTime = "\(leftTuple.leftMinutes)" + " mins"
            }else if leftTuple.leftMinutes == 0{
                lefthTime = "\(leftTuple.hours)" + " hour"
            }else{
                lefthTime = "\(leftTuple.hours) h " + "\(leftTuple.leftMinutes) m"
            }

            cell.leftright_lbl.text = lefthTime

           return cell

        }

       return UITableViewCell()
    }

    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
         
        if tableView == historyTable
         {
            let array = arrayofArrayBreastFeed[indexPath.section] as? [BreastFeeding]
            buttonAction(breastFeed_id: array![indexPath.row].breastfeed_id, indexPath: indexPath)
         }
        
    }
    
    @IBAction func doneaction_Endtime(_ sender: Any) {
        let indexPath = NSIndexPath(row: 1, section: 0)
        let feedCell = table.cellForRow(at: indexPath as IndexPath)! as! insightFeedCell2
        feedCell.right_BreastFld.text = "\(endminutes)"
        feedCell.minuteunit.text = "Minutes"

        endTimePickerView.isHidden = true
        bottomSheet.isHidden = false
        backView.isHidden = false
        timePickerView.isHidden = true

    }
    @IBAction func doneAction(_ sender: Any) {
        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = table.cellForRow(at: indexPath as IndexPath)! as! insightFeedCell1
        feedCell.left_BreastFld.text = "\(minutes)"
        feedCell.MinuteUnit.text = "Minutes"

        timePickerView.isHidden = true
        bottomSheet.isHidden = false
        backView.isHidden = false
        endTimePickerView.isHidden = true
    }
    
    
    func minutesToHoursAndMinutes (_ minutes : Int) -> (hours : Int , leftMinutes : Int) {
        return (minutes / 60, (minutes % 60))
    }
    
        @objc func opentimeSheet() {
            backView.isHidden = false
            timePickerView.isHidden = false
            PickerView.isHidden = false
            bottomSheet.isHidden = true
        }
    
    @objc func opentimeSheet1() {
        backView.isHidden = false
        timePickerView.isHidden = true
       endTimePickerView.isHidden = false
        endTimepicker.isHidden = false
        PickerView.isHidden = true
        bottomSheet.isHidden = true
    }
    
    func filterBreastFeedData(monthYear:String) {
        self.arrbreastFeed.removeAll()
        //self.arrbreastFeed = DatabaseHelper.shareInstance.getBreastFeedData()
        let filterArray = DatabaseHelper.shareInstance.getBreastFeedData()
        let monthYearArray = monthYear.split(separator: ",")
        let monthStr = "\(monthYearArray[0])"
        let yearStr = "\(monthYearArray[1])"
        for item in filterArray {
            let sleepDate = item.breastfeed_date
            if sleepDate!.contains(monthStr) && sleepDate!.contains(yearStr) {
                self.arrbreastFeed.append(item)
            }
        }
        //let array = DatabaseHelper.shareInstance.getBreastFeedData()
        
        arrBreastFeedSectionArray.removeAll()
        arrayofArrayBreastFeed.removeAll()
        leftFeeding.removeAll()
        rightFeeding.removeAll()
        
        if arrbreastFeed.count == 0 {
            print("error")
            self.empty_View.isHidden = false
        }
        else {
            self.empty_View.isHidden = true
            let BreastFeedDataDictionary = Dictionary(grouping: arrbreastFeed, by: { $0.breastfeed_date! })
            for (key, value) in BreastFeedDataDictionary {
                print("\(key) -> \(value)")
                arrBreastFeedSectionArray.append(key)
               // arrayofArrayBreastFeed.append(value as NSArray)
                }
            
            let array:[String] = arrBreastFeedSectionArray
            self.arrBreastFeedSectionArray = array.sorted(by:{ (firstItem, secondItem) -> Bool in
                let dateFormatter = DateFormatter()
                dateFormatter.dateFormat = "MMMM dd, yyyy"

                if let dateAString = firstItem as? String,
                   let dateBString = secondItem as? String,
                    let dateA = dateFormatter.date(from: dateAString),
                    let dateB = dateFormatter.date(from: dateBString){
                    return dateA.compare(dateB) == .orderedAscending
                }
                return false
            } )
            
            for dateStr in arrBreastFeedSectionArray {
                var array = [BreastFeeding]()
                var totalLeft: Double = Double()
                var totalRight: Double = Double()
                
                for Dict in arrbreastFeed {
                    if Dict.breastfeed_date == dateStr {
                        array.append(Dict)
                        totalLeft += Double(Dict.left_breast_time!)!
                        totalRight += Double(Dict.right_breast_time!)!
                    }
                }
                arrayofArrayBreastFeed.append(array as NSArray)
                leftFeeding.append(totalLeft)
                rightFeeding.append(totalRight)


            }
            
           // print("self.arrBreastFeedSectionArray-",self.arrBreastFeedSectionArray)
        
        }
        collectionGraphview.reloadData()
        historyTable.reloadData()
//        setChart()
    }

    @IBAction func dropdown_action(_ sender: UIButton) {
        
        let popOverVC = UIStoryboard(name: "Insights", bundle: nil).instantiateViewController(withIdentifier: "GraphFilterVC") as! GraphFilterVC
        self.addChild(popOverVC)
        popOverVC.view.frame = self.view.frame
        self.view.addSubview(popOverVC.view)
        popOverVC.didMove(toParent: self)
        popOverVC.filterOptionsArray = filterOptionsArray
        //popOverVC.filterOptionsArray.insert("Weekly", at: 0)
        popOverVC.delegate = self
    }

    func selectedOption(month: String) {
        print("selectedOption-",month)
        self.weekLabel.text = month
        if month == "Week" {
             getBreastFeedData()
        }else{
            filterBreastFeedData(monthYear: month)
        }
        
    }
//        func passtimeData(time: String) {
//            let indexpathForInformationCell1 = NSIndexPath(row: 0, section: 0)
//            let passInformationCell =  table.cellForRow(at: indexpathForInformationCell1 as IndexPath)! as! insightFeedCell1
//            passInformationCell.left_BreastFld.text = time
//
//            print(passInformationCell.left_BreastFld.text ?? "time")
//    //        backView.isHidden = true
//    //        weightPopup.isHidden = true
//
//        }

}

extension breastFeedVC: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
            
     if arrBreastFeedSectionArray.count > 7 {
                return 7
            }
     return arrBreastFeedSectionArray.count
         
    }
    func convertDatetotimeFormater(_ date: String) -> String
        {
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "MMM dd, yyyy"
            let date = dateFormatter.date(from: date)
            return  dateFormatter.string(from: date!)

        }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "breastfeedChartcell", for: indexPath) as! breastfeedChartcell
            let valueArray = arrayofArrayBreastFeed[indexPath.row] as? [BreastFeeding]
     cell.rightHeightconstraint.constant = 0
     cell.leftHeightconstraint.constant = 0
     var totalLeft: Double = Double()
     var totalRight: Double = Double()
     for Dict in valueArray!{
        let indexPath = NSIndexPath(row: 1, section: 0)
        let feedCell = table.cellForRow(at: indexPath as IndexPath)! as! insightFeedCell2
 //            for Dict in arrayFeed {
        cell.dateLabel.text  = convertDatetotimeFormater(Dict.breastfeed_date!)

     cell.leftView.backgroundColor = #colorLiteral(red: 0.3090679646, green: 0.2456188202, blue: 0.7173960805, alpha: 1)
                  totalLeft += Double(Dict.left_breast_time!)!
                  totalRight += Double(Dict.right_breast_time!)!

 //        cell.formulaHeightconstrainst.constant = 45
 
     cell.rightView.backgroundColor = #colorLiteral(red: 0.3572049737, green: 0.8337110877, blue: 0.9029600024, alpha: 1)
//        totalRight += Double("\(endminutes)")!
 //        cell.FormulaView.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
 //    cell.solidHeightconstraint.constant = 45


 
 }
     
        cell.leftHeightconstraint.constant = CGFloat(totalLeft) * 3.1
        cell.rightHeightconstraint.constant = CGFloat(totalRight) * 3.1

            return cell

     

    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let layout = collectionViewLayout as! UICollectionViewFlowLayout
        let numberOfItemsPerRow: CGFloat = 1.0; print("")

        layout.minimumLineSpacing = 0
        layout.minimumInteritemSpacing = 0
        return CGSize(width: collectionGraphview.bounds.width/25, height: collectionGraphview.bounds.height)
        

           }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        
        
            return UIEdgeInsets(top: 0.0, left: 0.0, bottom: 0.0, right: 41.0)
        
    }


    
}
