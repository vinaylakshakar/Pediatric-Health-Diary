//
//  FeedingChartVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 17/02/21.
//

import UIKit
import Charts

class FeedingChartVC: UIViewController,UITableViewDelegate, UITableViewDataSource, UITextViewDelegate, ChartViewDelegate,GraphFilterDelegate {
    

    @IBOutlet weak var feed_collection: UICollectionView!
    @IBOutlet weak var button: UIButton!
    @IBOutlet weak var ChartView: UIView!
    @IBOutlet weak var barchartView: BarChartView!
    @IBOutlet weak var barView: UIView!
    @IBOutlet weak var type_SaveBtn: UIButton!
    @IBOutlet weak var typeCross_View: UIButton!
    @IBOutlet weak var typeView: UIView!
    @IBOutlet weak var typeTable: UITableView!
    @IBOutlet weak var logFeeding: UIButton!
    @IBOutlet weak var historyHeaderView: UIView!
    @IBOutlet weak var historyLabel: UILabel!
    @IBOutlet weak var solidLabel: UILabel!
    @IBOutlet weak var formulaBtn: UIButton!
    @IBOutlet weak var SolidBtn: UIButton!
    @IBOutlet weak var weekDropBtn: UIButton!
    @IBOutlet weak var weekLabel: UILabel!
    @IBOutlet weak var feeding_chartLabel: UILabel!
    @IBOutlet weak var empty_view: UIView!
    @IBOutlet weak var history_Table: UITableView!
    @IBOutlet weak var feedTable: UITableView!
    @IBOutlet weak var feedView: UIView!
    @IBOutlet weak var backview: UIButton!
    @IBOutlet weak var formulaLabel: UILabel!
//    var chartDatacorner: BarChartRenderer!
    var arrayFeed = [Feeding]()
    var arrayofArrayFeed = [NSArray]()
    var arrFeedSectionArray = [String]()
    var filterOptionsArray = [String]()
    var isEditFeedData = false
    var EditIndexPathValue:IndexPath?
    var array : Date?
    
    var dateList = [Int]()

    @IBOutlet weak var editFeedLable: UILabel!
    let currentCalendar = NSCalendar.current
    let timePicker = UIDatePicker()
    let datePicker = UIDatePicker()
    let typeArray = ["Solid", "Formula"]
    var day: [String]!
    var days: [String] = []
    var isFromTimeLine = false
    var isEditFromTimeLine = false
    var EditTimeLineDict = [String:Any]()
//    var points = [10.0, 4.0, 3.0, 6.0, 12.0, 16.0, 4.0]
//    var scans = [2.0, 4.0, 3.0, 6.0, 2.0, 4.0, 2.0]
    var SolidArray = [Double]()
    var FormulaArray = [Double]()

    override func viewDidLoad() {
        super.viewDidLoad()
        ChartView.isHidden = false
        historyHeaderView.isHidden = true
        history_Table.isHidden = true
        historyLabel.isHidden = true
//        days = ["Mon", "Tues", "Wed", "Thu", "Fri", "Sat", "Sun"]
//        ChartView.descriptionText = ""
//        ChartView.xAxis.labelPosition = .bottom
//        let ll = ChartLimitLine(limit: 10.0, label: "Target")
//        ChartView.rightAxis.addLimitLine(ll)
        feedView.isHidden = true
        backview.isHidden = true
        typeView.isHidden = true
//        feedTable.estimatedRowHeight = 70
//        feedTable.rowHeight = UITableView.automaticDimension
//        logFeeding.isHidden = true
        let nib = UINib(nibName: "historyHeader", bundle: nil)
        history_Table.register(nib, forHeaderFooterViewReuseIdentifier: "historyHeader")
//        let sframe = CGRect(x: 0, y: 270, width: 300, height: 207)
//        let chartConfig = BarsChartConfig(valsAxisConfig: ChartAxisConfig(from: 0, to: 500, by: 100))
//        let barArray = [("Mon",Double(signOf: 300.0, magnitudeOf: 400.0)),("Tue",Double(signOf: 300.0, magnitudeOf: 400.0)),("Wed",Double(signOf: 300.0, magnitudeOf: 400.0))]
//
//        let chart = BarsChart(frame: sframe, chartConfig: chartConfig, xTitle: "", yTitle: "", bars: barArray , color: #colorLiteral(red: 0.8817703724, green: 0.3902641535, blue: 0.6427677274, alpha: 1), barWidth: 10)
//        self.view.addSubview(chart.view)
//        self.ChartView = chart
        let xaxis = barchartView.xAxis

        xaxis.drawGridLinesEnabled = false
        xaxis.labelPosition = .top
        xaxis.labelTextColor = UIColor.white
        xaxis.centerAxisLabelsEnabled = true
        xaxis.axisLineColor = UIColor.white
        xaxis.granularityEnabled = true
        xaxis.enabled = true

        feedView.layer.cornerRadius = 32
        feedView.layer.maskedCorners = [.layerMaxXMinYCorner, .layerMinXMinYCorner]
        history_Table.tableFooterView = UIView(frame: .zero)
//        ChartView.delegate = self
//        days = ["mon", "tue", "wed", "thu", "fri", "sat", "sun"]
        let legend = barchartView.legend
        legend.enabled = false
        legend.horizontalAlignment = .right
        legend.verticalAlignment = .top
        legend.orientation = .vertical
        legend.drawInside = true
        legend.yOffset = 3.0;
//        legend.xOffset = 10.0;
        legend.yEntrySpace = 0.0;
        legend.font = UIFont(name: "Inter-Medium", size: 10.0)!
        legend.textColor = #colorLiteral(red: 0.4, green: 0.4, blue: 0.4, alpha: 1)


//        let xaxis = barchartView!.xAxis
//        barchartView.xAxis.labelRotationAngle = -45.0

//        let leftAxisFormatter = NumberFormatter()
//        leftAxisFormatter.maximumFractionDigits = 1

        let yaxis = barchartView.leftAxis
        yaxis.spaceTop = 0.35
        yaxis.axisMinimum = 0
        yaxis.drawGridLinesEnabled = true
        barchartView.rightAxis.enabled = false
        yaxis.labelFont = UIFont(name: "Inter-Medium", size: 10.0)!
        yaxis.labelTextColor = #colorLiteral(red: 0.4, green: 0.4, blue: 0.4, alpha: 1)

//getFeedData()

    }
    
    

//    func getFeedData() {
//
//        self.arrayFeed = DatabaseHelper.shareInstance.getFeedData()
//    }

    override func viewWillAppear(_ animated: Bool) {
        feedTable.reloadData()
        
//        history_Table.reloadData()
//        getFeedData()
        if isFromTimeLine {
            self.showTimeLinePopup()
        }else{
            getFeedData()
        }
    }
    
    func showTimeLinePopup()  {
        if isEditFromTimeLine {
            setEditLayoutForTimeLine(editDictionary: EditTimeLineDict as NSDictionary)
        }else{
            self.action_log(self)
        }
    }
    func setEditLayoutForTimeLine(editDictionary:NSDictionary) {
        feedTable.reloadData()
        self.isEditFeedData = true
        self.action_log(self)
        
        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = feedTable.cellForRow(at: indexPath as IndexPath)! as! feedChartCell
        feedCell.select.text = editDictionary["feeding_type"] as? String

        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let feed_Cell1 = feedTable.cellForRow(at: indexPath1 as IndexPath)! as! feedChartCell1
        feed_Cell1.source_fld.text = editDictionary["feeding_source"] as? String

        let indexPath2 = NSIndexPath(row: 2, section: 0)
        let feed_Cell2 = feedTable.cellForRow(at: indexPath2 as IndexPath)! as! DateCell
        feed_Cell2.datefld.text = editDictionary["feeding_date"] as? String

        let indexPath3 = NSIndexPath(row: 3, section: 0)
        let feed_Cell3 = feedTable.cellForRow(at: indexPath3 as IndexPath)! as! TimeCell
        feed_Cell3.time_fld.text = editDictionary["feeding_time"] as? String

        let indexPath4 = NSIndexPath(row: 4, section: 0)
        let feed_Cell4 = feedTable.cellForRow(at: indexPath4 as IndexPath)! as! note_InsightCell
        feed_Cell4.notefld.text = editDictionary["feeding_note"] as? String
        
    }
    
    @IBAction func ShowGraphBtn(_ sender: UIButton) {
       if !sender.isSelected {
        ChartView.isHidden =  true
        historyHeaderView.isHidden = false
        history_Table.isHidden = false
        historyLabel.isHidden = false
        sender.isSelected = true
       }else {
        ChartView.isHidden =  false
        historyHeaderView.isHidden = true
        history_Table.isHidden = true
        historyLabel.isHidden = true
        sender.isSelected = false

       }
    }
    @IBAction func AddnewEvent(_ sender: Any) {
        backview.isHidden = false
        feedView.isHidden = false
        self.tabBarController?.tabBar.isHidden = true

    }
    // MARK: UITextViewDelegate

//    private func textViewDidChange(textView: UITextView) {
//
//        // Calculate if the text view will change height, then only force
//        // the table to update if it does.  Also disable animations to
//        // prevent "jankiness".
//        feedTable.beginUpdates()
//        feedTable.endUpdates()
//    }
//    func stringForValue(_ value: Double, axis: AxisBase?) -> String {
//        let dateFormatter = DateFormatter()
//        dateFormatter.dateFormat = "MM/dd/yy"
//
//        print("value = \(value)")
//        let date = Date(timeIntervalSince1970: value)
//
//        print("date = \(date)")
//        return dateFormatter.string(from: date)
//
//    }
//    func setChart(){
//
//
//        ChartView.animate(xAxisDuration: 1.5, yAxisDuration: 1.5, easingOption: .linear)
//
//        for i in 0..<arrayofArrayFeed.count {
//                let valueArray = arrayofArrayFeed[i]
//            print(valueArray, "")
//
//
//            ChartView.setBarChartData(xValues: days, yValues1: [10.0], yValues2: [10.0], yValues3: [10.0],yValues4: [10.0])
//
//
//        ChartView.fitBars = true
//        ChartView.layer.masksToBounds = true
//
//
////        ChartView.roundSpecificCorners([.topRight,.bottomRight, .bottomLeft,.topLeft], radius: 20)
//        }
//    }

    func setChart() {

           barchartView.noDataText = "You need to provide data for the chart."
        var dataEntries: [BarChartDataEntry] = []
        var dataEntries1: [BarChartDataEntry] = []

        for i in 0..<arrFeedSectionArray.count where i < 7 {
            let dataEntry = BarChartDataEntry(x: Double(i) , y: self.SolidArray[i])
               dataEntries.append(dataEntry)
//
            let dataEntry1 = BarChartDataEntry(x: Double(i) , y: self.FormulaArray[i])
               dataEntries1.append(dataEntry1)
        }

        let chartDataSet = BarChartDataSet(entries: dataEntries1, label: "Formula")
        let chartDataSet1 = BarChartDataSet(entries: dataEntries, label: "Solids")
        chartDataSet.colors = [#colorLiteral(red: 1, green: 0.6238011718, blue: 0.9628804326, alpha: 1)]
        chartDataSet1.colors = [#colorLiteral(red: 0.9759474397, green: 0.9314855337, blue: 0.8171711564, alpha: 1)]

        let dataSets: [BarChartDataSet] = [chartDataSet,chartDataSet1]

        for i in 0..<arrFeedSectionArray.count where i < 7 {
            let valueArray = arrayofArrayFeed[i]
//                    print(valueArray, "")
            var colorArray = [NSUIColor]()
            for Dict in valueArray as! [Feeding]{
                //var feedDict = [String:Any]()
                if Dict.feeding_type == "Formula"{

                    colorArray.append(#colorLiteral(red: 1, green: 0.6238011718, blue: 0.9628804326, alpha: 1))

                }else{

                     colorArray.append(#colorLiteral(red: 0.968627451, green: 0.9176470588, blue: 0.7764705882, alpha: 1))
                }

            }
            print("colorArray-",colorArray)
            colorArray.removeAll()
      }
//
//        }
//        chartDataSet.colors = [#colorLiteral(red: 0.8817703724, green: 0.3902641535, blue: 0.6427677274, alpha: 1),#colorLiteral(red: 0.968627451, green: 0.9176470588, blue: 0.7764705882, alpha: 1)]

                //chartDataSet.colors = ChartColorTemplates.colorful()
                //let chartData = BarChartData(dataSet: chartDataSet)
//        let chartData = BarChartData(xVals: self.results, dataSet: dataSet)

                let chartData = BarChartData(dataSets: dataSets)
        
//        let groupSpace = 0.3
//        let barSpace = 0.05
//        let barWidth = 0.3
//        // (0.3 + 0.05) * 2 + 0.3 = 1.00 -> interval per "group"
//
//        let groupCount = self.arrFeedSectionArray.count
//        let startYear = 0
//
//
//        chartData.barWidth = barWidth;
//        barchartView.xAxis.axisMinimum = Double(startYear)
//        let gg = chartData.groupWidth(groupSpace: groupSpace, barSpace: barSpace)
//        print("Groupspace: \(gg)")
//        barchartView.xAxis.axisMaximum = Double(startYear) + gg * Double(groupCount)
//        barchartView.xAxis.valueFormatter = IndexAxisValueFormatter(values: arrFeedSectionArray)
//        chartData.groupBars(fromX: Double(startYear), groupSpace: groupSpace, barSpace: barSpace)
//        chartData.groupWidth(groupSpace: groupSpace, barSpace: barSpace)
//        barchartView.notifyDataSetChanged()
//        barchartView.xAxis.labelPosition = .bottom
//        barchartView.data = chartData
//        barchartView.xAxis.labelRotationAngle = -45
//                barchartView.xAxis.centerAxisLabelsEnabled = true
//
        
        
        let n = Double(dataSets.count)

        let groupSpace = 2.0 * n
                let barSpace = 0.2 * n
        let barWidth = (1 - (n * barSpace) - groupSpace) / n           // (0.3 + 0.05) * 2 + 0.3 = 1.00 -> interval per "group"


        let groupCount = self.arrFeedSectionArray.count
                let startYear = 0


        chartData.barWidth = Double(2.0)
//                barchartView.xAxis.axisMinimum = 0
                let gg = chartData.groupWidth(groupSpace: groupSpace, barSpace: barSpace)

                barchartView.xAxis.axisMaximum = Double(startYear) + gg * Double(groupCount)
        barchartView.setVisibleXRange(minXRange: 50, maxXRange: 50)
        barchartView.xAxis.granularity = barchartView.xAxis.axisMaximum / Double(self.arrFeedSectionArray.count)
                barchartView.xAxis.labelRotationAngle = -45

                chartData.groupBars(fromX: Double(startYear), groupSpace: groupSpace, barSpace: barSpace)

                barchartView.data = chartData
        barchartView.xAxis.valueFormatter = IndexAxisValueFormatter(values: self.arrFeedSectionArray)
//        barchartView.setExtraOffsets(left: 20, top: 0, right: 0, bottom: 0)
        barchartView.xAxis.granularity = 1
        barchartView.xAxis.granularityEnabled = true
//        barchartView.xAxis.valueFormatter = axisFormatDelegate
        barchartView.xAxis.drawGridLinesEnabled = false
        barchartView.xAxis.labelPosition = XAxis.LabelPosition.bottom
//        barchartView.xAxis.centerAxisLabelsEnabled = true
//        xaxis.valueFormatter = IndexAxisValueFormatter(values:self.arrFeedSectionArray)
////
        barchartView.xAxis.labelFont = UIFont(name: "Inter-Medium", size: 10.0)!
        barchartView.xAxis.labelTextColor = #colorLiteral(red: 0.4, green: 0.4, blue: 0.4, alpha: 1)

        barchartView.animate(xAxisDuration: 1.0 ,yAxisDuration: 1.0, easingOption: .easeInOutBounce)
//        chartData.setDrawValues(true)
    }

        func getFeedData() {
        
        self.arrayFeed = DatabaseHelper.shareInstance.getFeedData()
//        self.arrayFeed = arrayFeed.sorted(by: { $0.feeding_id  > $1.feeding_id })

        arrFeedSectionArray.removeAll()
        arrayofArrayFeed.removeAll()
            self.FormulaArray.removeAll()
            self.SolidArray.removeAll()

        if arrayFeed.count == 0 {
            print("error")
            self.empty_view.isHidden = false
        }
        else{
            self.empty_view.isHidden = true

            let FeedDataDictionary = Dictionary(grouping: arrayFeed, by: { $0.feeding_date! })

            for (key, value) in FeedDataDictionary {
                print("\(key) -> \(value)")
                arrFeedSectionArray.append(key)
//                arrayofArrayFeed.append(value as NSArray)
            }
                filterOptionsArray = arrFeedSectionArray
                let array:[String] = arrFeedSectionArray
                self.arrFeedSectionArray = array.sorted(by:{ (firstItem, secondItem) -> Bool in
                    let dateFormatter = DateFormatter()
                    dateFormatter.dateFormat = "MMMM dd, yyyy"

                    if let dateAString = firstItem as? String,
                       let dateBString = secondItem as? String,
                        let dateA = dateFormatter.date(from: firstItem),
                        let dateB = dateFormatter.date(from: secondItem){
                        return dateA.compare(dateB) == .orderedAscending
                    }
                    return false
                } )
                
                for dateStr in arrFeedSectionArray {
                    var array = [Feeding]()
                    var totalFormula: Double = Double()
                    var totalSolid: Double = Double()
                    
                    for Dict in arrayFeed {
                        
                        if Dict.feeding_date == dateStr {
                                array.append(Dict)
                            if Dict.feeding_type == "Formula" {
                                totalFormula += 5.0
                            }else{
                                totalSolid += 5.0

                            }
   
                      }
                    }
                    
                    arrayofArrayFeed.append(array as NSArray)
                    SolidArray.append(totalSolid)
                    FormulaArray.append(totalFormula)
//                    points.append(totalRight1)

            }

        }
        history_Table.reloadData()
//        setChart()
        feed_collection.reloadData()
       }

    @IBAction func save_View(_ sender: Any) {
        
        if isEditFeedData {
            EditFeedingTable()
        }else{
            SaveFeedingTable()
        }
        
    }
    
    func SaveFeedingTable() {
        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = feedTable.cellForRow(at: indexPath as IndexPath)! as! feedChartCell

        guard let FeedingType = feedCell.select.text, FeedingType.trimmingCharacters(in: .whitespaces).count > 0  else {
            
            self.showSnackBarAlert(messageStr: "Please enter feeding type")
            return
        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let feed_Cell1 = feedTable.cellForRow(at: indexPath1 as IndexPath)! as! feedChartCell1
        guard let FeedingType1 = feed_Cell1.source_fld.text, FeedingType1.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter feeding source")
            return
        }
        let indexPath2 = NSIndexPath(row: 2, section: 0)
        let feed_Cell2 = feedTable.cellForRow(at: indexPath2 as IndexPath)! as! DateCell
        guard let FeedingType2 = feed_Cell2.datefld.text, FeedingType2.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter feeding date")
            return
        }
        let indexPath3 = NSIndexPath(row: 3, section: 0)
        let feed_Cell3 = feedTable.cellForRow(at: indexPath3 as IndexPath)! as! TimeCell
        guard let FeedingType3 = feed_Cell3.time_fld.text, FeedingType3.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter feeding time")
            return
        }
        let indexPath4 = NSIndexPath(row: 4, section: 0)
        let feed_Cell4 = feedTable.cellForRow(at: indexPath4 as IndexPath)! as! note_InsightCell
        let FeedingType4 = feed_Cell4.notefld.text
//        guard let FeedingType4 = feed_Cell4.notefld.text, FeedingType4.trimmingCharacters(in: .whitespaces).count > 0  else {
//            self.showSnackBarAlert(messageStr: "Please enter feeding note")
//            return
//        }

                    backview.isHidden = true
                    feedView.isHidden = true
                    self.tabBarController?.tabBar.isHidden = false

        let FeedModel = FeedingViewModel()
        FeedModel.feeding_type = FeedingType
        FeedModel.feeding_source = FeedingType1
        FeedModel.feeding_date = FeedingType2
        FeedModel.feeding_time = FeedingType3
        FeedModel.feeding_note = FeedingType4
        FeedModel.baby_id = _APP_MANAGER.selectedBabyid
        FeedModel.feeding_id = Int64(Date().timeIntervalSince1970)
        FeedModel.SaveFeedingTable()
        self.showSnackBarAlert(messageStr: "FEEDING LOGGED SUCCESSFULLY")

        getFeedData()
        

        // SaveFeedingTable()
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
    }
    
    func EditFeedingTable() {
       
        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = feedTable.cellForRow(at: indexPath as IndexPath)! as! feedChartCell
        
        guard let FeedingType = feedCell.select.text, FeedingType.trimmingCharacters(in: .whitespaces).count > 0  else {
            
            self.showSnackBarAlert(messageStr: "Please enter feeding type")
            return
        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let feed_Cell1 = feedTable.cellForRow(at: indexPath1 as IndexPath)! as! feedChartCell1
        guard let FeedingType1 = feed_Cell1.source_fld.text, FeedingType1.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter feeding source")
            return
        }
        let indexPath2 = NSIndexPath(row: 2, section: 0)
        let feed_Cell2 = feedTable.cellForRow(at: indexPath2 as IndexPath)! as! DateCell
        guard let FeedingType2 = feed_Cell2.datefld.text, FeedingType2.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter feeding date")
            return
        }
        let indexPath3 = NSIndexPath(row: 3, section: 0)
        let feed_Cell3 = feedTable.cellForRow(at: indexPath3 as IndexPath)! as! TimeCell

        guard let FeedingType3 = feed_Cell3.time_fld.text, FeedingType3.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter feeding time")
            return
        }
        let indexPath4 = NSIndexPath(row: 4, section: 0)
        let feed_Cell4 = feedTable.cellForRow(at: indexPath4 as IndexPath)! as! note_InsightCell
        let FeedingType4 = feed_Cell4.notefld.text
        
//        guard let FeedingType4 = feed_Cell4.notefld.text, FeedingType4.trimmingCharacters(in: .whitespaces).count > 0  else {
//            self.showSnackBarAlert(messageStr: "Please enter feeding note")
//            return
//        }

                    backview.isHidden = true
                    feedView.isHidden = true
                    self.tabBarController?.tabBar.isHidden = false

        let FeedModel = FeedingViewModel()
        FeedModel.feeding_type = FeedingType
        FeedModel.feeding_source = FeedingType1
        FeedModel.feeding_date = FeedingType2
        FeedModel.feeding_time = FeedingType3
        FeedModel.feeding_note = FeedingType4
        
        if isEditFromTimeLine {
            let babyid = EditTimeLineDict["baby_id"] as? Int64
            let feeding_id = EditTimeLineDict["feeding_id"] as? Int64
            print(babyid!,feeding_id!)
            FeedModel.baby_id = babyid
            FeedModel.feeding_id = feeding_id
        }else{
            let array = arrayofArrayFeed[EditIndexPathValue!.section] as? [Feeding]
            let EditDataDict = array![EditIndexPathValue!.row]
            
            FeedModel.baby_id = EditDataDict.baby_id
            FeedModel.feeding_id = EditDataDict.feeding_id
        }
        
        FeedModel.editFeedInfo()
        self.showSnackBarAlert(messageStr: "Data updated successfully")
        isEditFeedData = false
        getFeedData()

        // SaveFeedingTable()
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
    }
    
//    public func stringForValue(_ value: Double, axis: AxisBase?) -> String {
//
//        let date = Date(timeIntervalSince1970: value)
//
//        let formatter = DateFormatter()
//        formatter.dateFormat = "HH:mm"
//
//        return formatter.string(for: date) ?? ""
//    }


    // Do any additional setup after loading the view.

    
    @IBAction func back_action(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func action_Cross(_ sender: Any) {
        if arrayFeed.count == 0 {
        isEditFeedData = false
        feedView.isHidden = true
        backview.isHidden = true
        self.tabBarController?.tabBar.isHidden = false
            self.empty_view.isHidden = false
        }
        else {
            isEditFeedData = false
            feedView.isHidden = true
            backview.isHidden = true
            self.tabBarController?.tabBar.isHidden = false
                self.empty_view.isHidden = true

        }
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }

    }
    func numberOfSections(in tableView: UITableView) -> Int {
        if tableView == feedTable {
            
            return 1
        }
        else if tableView == history_Table {
            
            return arrFeedSectionArray.count
        }
        else if tableView == typeTable {
            
            return 1
        }
        
        
        return 1
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if tableView == feedTable {
            
            return UITableViewHeaderFooterView()
        }
        
        else if tableView == history_Table {
            let headerCell1 = Bundle.main.loadNibNamed("historyHeader", owner: self, options: nil)?.first as? historyHeader
            headerCell1?.headerDateLabel.text = arrFeedSectionArray[section]
        return headerCell1

        }
        else if tableView == typeTable {
            
            return UITableViewHeaderFooterView()
        }

        
        return UITableViewHeaderFooterView()

     }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if tableView == feedTable {
            return 0
        }
        
        else if tableView == history_Table {
            return 40
        }
        
        else if tableView == typeTable {
            
            return 0
        }

        
        return CGFloat(Int())
    }


    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == feedTable {
            
            return 5
        }
        else if tableView == history_Table {
            
            let array = arrayofArrayFeed[section]
            return array.count
        }
        
        else if tableView == typeTable {
            
            return typeArray.count
        }

        
        return Int(CGFloat())
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if tableView == feedTable {
//            return UITableView.automaticDimension
            if indexPath.row == 0 {
                return 70
            }
            else if indexPath.row ==  1 {
                return 50
            }
            else if indexPath.row ==  2 {
                return 50
            }
            else if indexPath.row ==  3 {
                return 50
            }
            else if indexPath.row ==  4 {

//                return UITableView.automaticDimension
                return 100
            }

        }
        else if tableView == history_Table {
            
            
                return 40
            
        }
        else if tableView == typeTable {
            
            return 40
        }

        
        return CGFloat()


    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if tableView == feedTable {
            
        if indexPath.row == 0 {
            
            let cell = tableView.dequeueReusableCell(withIdentifier: "feedChartCell") as! feedChartCell
            cell.select.text = ""
            cell.select.isUserInteractionEnabled = false
            cell.dropBtn.addTarget(self, action: #selector(TypeView), for: .touchUpInside)

            return cell

        }
        else if indexPath.row == 1 {
            let cell1 = tableView.dequeueReusableCell(withIdentifier: "feedChartCell1", for: indexPath) as! feedChartCell1
            
            cell1.source_fld.text = ""
            return cell1

        }
        else if indexPath.row == 2 {
            let cell2 = tableView.dequeueReusableCell(withIdentifier: "DateCell", for: indexPath) as! DateCell

//        let indexPath3 = NSIndexPath(row: 3, section: 0)
//        let cell3 = tableView.dequeueReusableCell(withIdentifier: "TimeCell")

    
            let formatter = DateFormatter()
            formatter.dateStyle = .medium
            formatter.timeStyle = .none
            formatter.dateFormat = "MMMM dd, yyyy"
            cell2.datefld.text = formatter.string(from: NSDate() as Date)
           // cell2.datefld.text = ""
            cell2.datefld.inputView = self.datePicker
            self.datePicker.maximumDate = Date()
            self.datePicker.locale = .current
            self.datePicker.datePickerMode = .date
            self.datePicker.preferredDatePickerStyle = .wheels
            self.datePicker.addTarget(self, action: #selector(handleDatePicker(sender:)), for: .valueChanged)

            return cell2

        }
        else if indexPath.row == 3 {
            let cell3 = tableView.dequeueReusableCell(withIdentifier: "TimeCell", for: indexPath) as! TimeCell
            

            //cell3.time_fld.text = ""
            cell3.time_fld.inputView = self.timePicker
           self.timePicker.datePickerMode = .time
            self.timePicker.maximumDate = Date()
            self.timePicker.preferredDatePickerStyle = .wheels
            self.timePicker.addTarget(self, action: #selector(handleTimePicker(sender:)), for: .valueChanged)
            cell3.time_fld.isUserInteractionEnabled = true
            let Timeformatter = DateFormatter()
            Timeformatter.dateFormat = "hh:mm a"
            cell3.time_fld.text = Timeformatter.string(from: NSDate() as Date)
            
            return cell3

          }
        else if indexPath.row == 4 {
            let cell4 = tableView.dequeueReusableCell(withIdentifier: "note_InsightCell", for: indexPath) as! note_InsightCell
        
            cell4.notefld.text = ""
            
            return cell4

          }

        }
        else if tableView == history_Table {
            let cell4 = tableView.dequeueReusableCell(withIdentifier: "HistoryCell", for: indexPath) as! HistoryCell
            
            let array = arrayofArrayFeed[indexPath.section] as? [Feeding]
            cell4.source_lbl.text = array![indexPath.row].feeding_source
            cell4.type_lbl.text = array![indexPath.row].feeding_type
            cell4.date_label.text = array![indexPath.row].feeding_time
            
            //cell4.editFeedView.addTarget(self, action: #selector(buttonAction), for: .touchUpInside)
           return cell4
        }
        else if tableView == typeTable {
            let cell5 = tableView.dequeueReusableCell(withIdentifier: "typeCell", for: indexPath) as! typeCell
            cell5.type_label.text = typeArray[indexPath.row]
            
            return cell5
        }

        
        return UITableViewCell()

    }
    @objc func TypeView () {
        
        feedView.isHidden = true
        backview.isHidden = false
        typeView.isHidden = false
    }
    
    @IBAction func save_type(_ sender: Any) {
        
        typeView.isHidden = true
        backview.isHidden = false
        feedView.isHidden = false
        self.tabBarController?.tabBar.isHidden = true

    }
    @IBAction func cross_typeView(_ sender: Any) {
        typeView.isHidden = true
        backview.isHidden = false
        feedView.isHidden = false
        self.tabBarController?.tabBar.isHidden = true
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
         
        if tableView == history_Table
         {
            let array = arrayofArrayFeed[indexPath.section] as? [Feeding]
            buttonAction(feed_id: array![indexPath.row].feeding_id, indexPath: indexPath)
         }
        
        else if tableView == typeTable {
           
       let cell1 = feedTable.cellForRow(at: NSIndexPath(row: 0, section: 0) as IndexPath) as! feedChartCell
          cell1.select.text = typeArray[indexPath.row]
          print("select event-",cell1.select.text!)
        }

        
    }
    @objc func handleDatePicker(sender: UIDatePicker) {
        
        let indexPath2 = NSIndexPath(row: 2, section: 0)
        let feed_Cell2 = feedTable.cellForRow(at: indexPath2 as IndexPath)! as! DateCell
        let indexPath3 = NSIndexPath(row: 3, section: 0)

        let feed_Cell3 = feedTable.cellForRow(at: indexPath3 as IndexPath)! as! TimeCell

        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd MMM yyyy"
        feed_Cell2.datefld.text = dateFormatter.string(from: sender.date)
        self.timePicker.date = sender.date
        feed_Cell3.time_fld.text = ""
        feed_Cell3.time_fld.isUserInteractionEnabled = true
    }
    
    
    @objc func handleTimePicker(sender: UIDatePicker) {
        let indexPath3 = NSIndexPath(row: 3, section: 0)

        let feed_Cell3 = feedTable.cellForRow(at: indexPath3 as IndexPath)! as! TimeCell

        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "hh:mm"
        feed_Cell3.time_fld.text = dateFormatter.string(from: sender.date)
    }


    @objc func buttonAction (feed_id:Int64, indexPath:IndexPath) {
        
        let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

        let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                        
        {
            (alert: UIAlertAction!) -> Void in
            let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this data?", preferredStyle: .alert)
            alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
            alertmessage.addAction(UIAlertAction(title: "Delete", style: .default, handler: { (alert: UIAlertAction!) -> Void in
                print("Delete data")
                
                let FeedingModel = FeedingViewModel()
                FeedingModel.feeding_id = feed_id
                
                FeedingModel.deleteFeedInfo()
                self.showSnackBarAlert(messageStr: "DATA DELETED SUCCESSFULLY")
                self.getFeedData()
            }))

            self.present(alertmessage, animated: true, completion: nil)
            print("Delete")
            

        })
        saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")



        let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
        {
            (alert: UIAlertAction!) -> Void in
            print("Edit")
            //self.tabBarController?.tabBar.isHidden = true
            
            self.isEditFeedData = true
            self.action_log(self)
            self.setEditFeedingLayout(indexPath: indexPath)
            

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
    
    
    func setEditFeedingLayout(indexPath: IndexPath)  {

        EditIndexPathValue = indexPath
        let array = arrayofArrayFeed[indexPath.section] as? [Feeding]
        let EditDataDict = array![indexPath.row]

        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = feedTable.cellForRow(at: indexPath as IndexPath)! as! feedChartCell
        feedCell.select.text = EditDataDict.feeding_type

        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let feed_Cell1 = feedTable.cellForRow(at: indexPath1 as IndexPath)! as! feedChartCell1
        feed_Cell1.source_fld.text = EditDataDict.feeding_source

        let indexPath2 = NSIndexPath(row: 2, section: 0)
        let feed_Cell2 = feedTable.cellForRow(at: indexPath2 as IndexPath)! as! DateCell
        feed_Cell2.datefld.text = EditDataDict.feeding_date

        let indexPath3 = NSIndexPath(row: 3, section: 0)
        let feed_Cell3 = feedTable.cellForRow(at: indexPath3 as IndexPath)! as! TimeCell
        feed_Cell3.time_fld.text = EditDataDict.feeding_time

        let indexPath4 = NSIndexPath(row: 4, section: 0)
        let feed_Cell4 = feedTable.cellForRow(at: indexPath4 as IndexPath)! as! note_InsightCell
        feed_Cell4.notefld.text = EditDataDict.feeding_note

    }
    
    @IBAction func action_log(_ sender: Any) {
        
        if isEditFeedData {
            editFeedLable.text = "Edit Feeding"
        }else{
            editFeedLable.text = "Feeding"
            feedTable.reloadData()
        }
        
        self.empty_view.isHidden = true
        backview.isHidden = false
        feedView.isHidden = false
        self.tabBarController?.tabBar.isHidden = true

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
    
    func filterFeedData(monthYear:String) {
        self.arrayFeed.removeAll()
    //self.arrayFeed = DatabaseHelper.shareInstance.getFeedData()
//        self.arrayFeed = arrayFeed.sorted(by: { $0.feeding_id  > $1.feeding_id })
        let filterArray = DatabaseHelper.shareInstance.getFeedData()
        let monthYearArray = monthYear.split(separator: ",")
        let monthStr = "\(monthYearArray[0])"
        let yearStr = "\(monthYearArray[1])"
        for item in filterArray {
            let sleepDate = item.feeding_date
            if sleepDate!.contains(monthStr) && sleepDate!.contains(yearStr) {
                self.arrayFeed.append(item)
            }
        }

    arrFeedSectionArray.removeAll()
    arrayofArrayFeed.removeAll()
        self.FormulaArray.removeAll()
        self.SolidArray.removeAll()

    if arrayFeed.count == 0 {
        print("error")
        self.empty_view.isHidden = false
    }
    else{
        self.empty_view.isHidden = true

        let FeedDataDictionary = Dictionary(grouping: arrayFeed, by: { $0.feeding_date! })

        for (key, value) in FeedDataDictionary {
            print("\(key) -> \(value)")
            arrFeedSectionArray.append(key)
//                arrayofArrayFeed.append(value as NSArray)
        }
            let array:[String] = arrFeedSectionArray
            self.arrFeedSectionArray = array.sorted(by:{ (firstItem, secondItem) -> Bool in
                let dateFormatter = DateFormatter()
                dateFormatter.dateFormat = "MMMM dd, yyyy"

                if let dateAString = firstItem as? String,
                   let dateBString = secondItem as? String,
                    let dateA = dateFormatter.date(from: firstItem),
                    let dateB = dateFormatter.date(from: secondItem){
                    return dateA.compare(dateB) == .orderedAscending
                }
                return false
            } )
            
            for dateStr in arrFeedSectionArray {
                var array = [Feeding]()
                var totalFormula: Double = Double()
                var totalSolid: Double = Double()
                
                for Dict in arrayFeed {
                    
                    if Dict.feeding_date == dateStr {
                            array.append(Dict)
                        if Dict.feeding_type == "Formula" {
                            totalFormula += 5.0
                        }else{
                            totalSolid += 5.0

                        }

                  }
                }
                
                arrayofArrayFeed.append(array as NSArray)
                SolidArray.append(totalSolid)
                FormulaArray.append(totalFormula)
//                    points.append(totalRight1)

        }

    }
    history_Table.reloadData()
//        setChart()
    feed_collection.reloadData()
   }

    
    func selectedOption(month: String) {
        print("selectedOption-",month)
        self.weekLabel.text = month
        if month == "Week" {
            getFeedData()
        }else{
            filterFeedData(monthYear: month)
        }
        
    }
    
}
    
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    

    
//extension BarChartView {
//
//    func setBarChartData(xValues: [String], yValues1: [Double], yValues2 : [Double],yValues3: [Double],yValues4:[Double]) {
//
//        var dataEntries1: [BarChartDataEntry] = []
//        for i in 0..<yValues1.count {
//            let dataEntry1 = BarChartDataEntry(x: Double(i), yValues:  [yValues1[i], yValues2[i],yValues3[i],yValues4[i]], data: "Formula")
//            let dataEntry2 = BarChartDataEntry(x: Double(i), yValues:  [yValues1[i], yValues2[i],yValues3[i],yValues4[i]], data: "Solids")
//            let dataEntry3 = BarChartDataEntry(x: Double(i), yValues:  [yValues1[i], yValues2[i],yValues3[i],yValues4[i]], data: "Formula")
//            let dataEntry4 = BarChartDataEntry(x: Double(i), yValues:  [yValues1[i], yValues2[i],yValues3[i],yValues4[i]], data: "Solids")
//
//            dataEntries1.append(dataEntry1)
//            dataEntries1.append(dataEntry2)
//            dataEntries1.append(dataEntry3)
//            dataEntries1.append(dataEntry4)
//
//        }
//        let groupSpace = 0.3
//        let barSpace = 0.05
//        let barWidth = 0.2
//        // (0.3 + 0.05) * 2 + 0.3 = 1.00 -> interval per "group"
//
//
//
//        var startYear = 0.0
//        //chartData.groupWidth(groupSpace: groupSpace, barSpace: barSpace)
//
//        let chartDataSet1 = BarChartDataSet(entries: dataEntries1, label: "Formula")
//        chartDataSet1.barBorderColor = .red
//        chartDataSet1.stackLabels = ["Formula", "Solids"]
//        let COLOR_SET : [UIColor]!
//        COLOR_SET = [#colorLiteral(red: 0.8817703724, green: 0.3902641535, blue: 0.6427677274, alpha: 1),#colorLiteral(red: 0.968627451, green: 0.9176470588, blue: 0.7764705882, alpha: 1),#colorLiteral(red: 0.8817703724, green: 0.3902641535, blue: 0.6427677274, alpha: 1),#colorLiteral(red: 0.968627451, green: 0.9176470588, blue: 0.7764705882, alpha: 1)]
//
//        chartDataSet1.setColors(COLOR_SET, alpha: 1.0)
//        let chartData = BarChartData(dataSets: [chartDataSet1])
////        chartData.groupBars(fromX: 0, groupSpace: 0, barSpace: 32)
//        chartData.groupBars(fromX: Double(startYear), groupSpace: groupSpace, barSpace: barSpace)
////        let chartFormatter = BarChartFormatter(labels: xValues)
//        let xAxis = XAxis()
//        chartDataSet1.drawValuesEnabled = true
//
////        xAxis.valueFormatter = chartFormatter
//        self.xAxis.valueFormatter = xAxis.valueFormatter
//        self.data = chartData
//
//        chartData.barWidth = Double(0.40)
//    }
//
//}
extension CALayer {

    func round(roundedRect rect: CGRect, byRoundingCorners corners: UIRectCorner, cornerRadii: CGSize) -> Void {
        let bp = UIBezierPath(roundedRect: rect, byRoundingCorners: corners, cornerRadii: cornerRadii)
        let sl = CAShapeLayer()
        sl.frame = self.bounds
        sl.path = bp.cgPath
        self.mask = sl
    }
}
extension FeedingChartVC : UICollectionViewDelegate, UICollectionViewDataSource {

//    func numberOfSections(in collectionView: UICollectionView) -> Int {
//       if arrFeedSectionArray.count > 7 {
//           return 7
//       }
//       return arrFeedSectionArray.count
//    }
   func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {

    if arrFeedSectionArray.count > 7 {
               return 7
           }
    return arrFeedSectionArray.count

   }
    func convertDatetotimeFormater(_ date: String) -> String
        {
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "MMM dd, yyyy"
            let date = dateFormatter.date(from: date)
            return  dateFormatter.string(from: date!)

        }


   func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
       let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "feedchartCell", for: indexPath) as! feedchartCell
           let valueArray = arrayofArrayFeed[indexPath.row] as? [Feeding]
    cell.solidHeightconstraint.constant = 0
    cell.formulaHeightconstrainst.constant = 0
    var totalFormula: Double = Double()
    var totalSolid: Double = Double()
    for Dict in valueArray!{

//            for Dict in arrayFeed {
        cell.dateLabel.text  = convertDatetotimeFormater(Dict.feeding_date!)

    if Dict.feeding_type == "Formula"  {
    cell.FormulaView.backgroundColor = #colorLiteral(red: 1, green: 0.5254901961, blue: 0.9529411765, alpha: 1)
    totalFormula += 23.0
//        cell.formulaHeightconstrainst.constant = 45
}
else if Dict.feeding_type == "Solid" {
    cell.solidView.backgroundColor = #colorLiteral(red: 0.968627451, green: 0.9176470588, blue: 0.7764705882, alpha: 1)
    totalSolid += 23.0
//        cell.FormulaView.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
//    cell.solidHeightconstraint.constant = 45


}
}

    cell.formulaHeightconstrainst.constant = CGFloat(totalFormula)
    cell.solidHeightconstraint.constant = CGFloat(totalSolid)

           return cell


   }
   func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
       let layout = collectionViewLayout as! UICollectionViewFlowLayout
       let numberOfItemsPerRow: CGFloat = 1.0; print("")

       layout.minimumLineSpacing = 0
       layout.minimumInteritemSpacing = 0
       return CGSize(width: feed_collection.bounds.width/25, height: feed_collection.bounds.height)


          }

   func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {


           return UIEdgeInsets(top: 0.0, left: 0.0, bottom: 0.0, right: 41.0)

   }



}
