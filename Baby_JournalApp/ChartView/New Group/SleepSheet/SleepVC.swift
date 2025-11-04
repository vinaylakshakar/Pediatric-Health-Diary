//
//  SleepVC.swift
//
//

import UIKit
import Charts

class SleepVC: UIViewController, UITableViewDelegate,UITableViewDataSource, ChartViewDelegate,UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout,GraphFilterDelegate {

    
    var onceOnly = false

//    @IBOutlet weak var xasisLabel: UILabel!
    @IBOutlet weak var chartCollection: UICollectionView!
    @IBOutlet weak var historyLabel: UILabel!
    
    let timePicker = UIDatePicker()
    let datePicker = UIDatePicker()

    @IBOutlet weak var historyHeaderView: UIView!
    @IBOutlet weak var weekDropDownBtn: UIButton!
    @IBOutlet weak var weekLabel: UILabel!
    @IBOutlet weak var sleep_sessionLabel: UILabel!
    @IBOutlet weak var empty_view: UIView!
    @IBOutlet weak var viewposition: UIView!
    var arrSleep = [Sleep_Session]()
    var arrayofArraySleep = [NSArray]()
    var arrSleepSectionArray = [String]()
    var filterOptionsArray = [String]()
    @IBOutlet weak var barChartView: BarChartView!
    var days: [String] = []
    var xVals = [String]()
    var yVals = [BarChartDataEntry]()
    var allLineChartDataSets: [LineChartDataSet] = [LineChartDataSet]()
    weak var axisFormatDelegate: IAxisValueFormatter?

    @IBOutlet weak var graphleftLabel: UILabel!
    
    var teacher = ["MONTH","WEEK","DAY","AWARDS"]
    let months = ["Jan", "Feb", "Mar", "Apr", "May"]
    var points = [20.0, 10.0, 6.0, 14.0, 12.0,21.0,13.0,14.0,13.0]
    var points1 = [10.0, 14.0, 60.0, 13.0, 17.0]
    var points2 = [20.0, 10.0, 6.0, 14.0, 12.0,21.0,13.0,14.0,13.0]
    var points3 = [20.0, 10.0, 6.0, 14.0, 12.0,21.0,13.0,14.0,13.0]


    let Array_Position = ["Side", "Back", "Fetal", "Stomach"]
   // @IBOutlet weak var empty_sleepBtn: UIButton!
    @IBOutlet weak var sleep_PositionTable: UITableView!
    @IBOutlet weak var logSleepBtn: UIButton!
    @IBOutlet weak var bottom_table: UITableView!
    @IBOutlet var bottom_view: UIView!
    @IBOutlet var back_View: UIButton!
    @IBOutlet weak var history: UITableView!
    var isEditSleepData = false
    @IBOutlet weak var editSleepLable: UILabel!
    var EditIndexPathValue:IndexPath?
    var isFromTimeLine = false
    var isEditFromTimeLine = false
    var EditTimeLineDict = [String:Any]()
    
    @IBOutlet weak var backView: UIView!
    override func viewDidLoad() {
        super.viewDidLoad()
        history.tableFooterView = UIView(frame: .zero)
        viewposition.isHidden = true
        back_View.isHidden = true
        bottom_view.isHidden = true
        let nib = UINib(nibName: "historyHeader", bundle: nil)
        bottom_table.register(nib, forHeaderFooterViewReuseIdentifier: "historyHeader")
        days = ["mon", "tue", "wed", "thu", "fri", "sat", "sun"]
                self.barChartView.rightAxis.drawLabelsEnabled = false
        historyHeaderView.isHidden = true
        historyLabel.isHidden = true
        history.isHidden = true
        backView.isHidden = false
        let legend = barChartView.legend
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

        let xaxis = barChartView.xAxis
//        xaxis.valueFormatter = axisFormatDelegate
        xaxis.drawGridLinesEnabled = false
        xaxis.labelPosition = .bottom
        xaxis.centerAxisLabelsEnabled = false
        xaxis.valueFormatter = IndexAxisValueFormatter(values:self.arrSleepSectionArray)
//        xaxis.valueFormatter = IndexAxisValueFormatter(values:self.days)
        xaxis.granularity = 1
        barChartView.xAxis.labelFont = UIFont(name: "Inter-Medium", size: 10.0)!
        barChartView.xAxis.labelTextColor = #colorLiteral(red: 0.4, green: 0.4, blue: 0.4, alpha: 1)


        let leftAxisFormatter = NumberFormatter()
        leftAxisFormatter.maximumFractionDigits = 1

        let yaxis = barChartView.leftAxis
        yaxis.spaceTop = 0.35
        yaxis.axisMinimum = 0
        yaxis.drawGridLinesEnabled = true
        yaxis.labelFont = UIFont(name: "Inter-Medium", size: 10.0)!
        yaxis.labelTextColor = #colorLiteral(red: 0.4, green: 0.4, blue: 0.4, alpha: 1)

        barChartView.rightAxis.enabled = false
    graphleftLabel.transform = CGAffineTransform(rotationAngle : (270 * CGFloat(2 * Double.pi)) / 360.0)
//        let layout = UICollectionViewFlowLayout()
//        layout.scrollDirection = .horizontal
//        layout.minimumInteritemSpacing = 0
//        layout.minimumLineSpacing = 5
//        layout.itemSize = CGSize(width: chartCollectionView.contentSize.width/1, height: chartCollectionView.contentSize.height/1)
//        self.chartCollectionView.collectionViewLayout = layout
//        setChart1()


        // Do any additional setup after loading the view.
    }
    
    func setChart() {
        
        barChartView.noDataText = "You need to provide data for the chart."
        var BarChartDataSetArray = [BarChartDataSet]()

     for i in 0..<arrSleepSectionArray.count {
        
        let valueArray = arrayofArraySleep[i]
        var dataEntries: [BarChartDataEntry] = []

        for j in 0..<valueArray.count {
            //Double(findDateDiff1(time1Str: Dict.sleep_start_time!, time2Str: Dict.sleep_end_time!))
            let Dict = valueArray[j] as! Sleep_Session
//            let startTime = valueArray[j]["sleep_start_time"] as? Any
//            let endTime = valueArray[j]["sleep_end_time"] as? Any
            let sleeptime = Double(findDateDiff1(time1Str: Dict.sleep_start_time!, time2Str: Dict.sleep_end_time!))
            print("sleeptime-","index",sleeptime,[j])
            let dataEntry = BarChartDataEntry(x:Double(i) , y: sleeptime)
               dataEntries.append(dataEntry)
            
            let chartDataSet = BarChartDataSet(entries: dataEntries, label: nil )
            chartDataSet.colors = [#colorLiteral(red: 0.2392156863, green: 0.1529411765, blue: 0.6588235294, alpha: 1)]
            BarChartDataSetArray.append(chartDataSet)
            
        }
     }
        let dataSets: [BarChartDataSet] = BarChartDataSetArray
        print("dataSets-",dataSets.count)
             let chartData = BarChartData(dataSets: dataSets)
     let n = Double(dataSets.count)

     let groupSpace = 2.0
             let barSpace = 0.2
     let barWidth = (1 - (n * barSpace) - groupSpace) / n           // (0.3 + 0.05) * 2 + 0.3 = 1.00 -> interval per "group"


     let groupCount = self.arrSleepSectionArray.count
             let startYear = 0


     chartData.barWidth = Double(2.0)
             barChartView.xAxis.axisMinimum = Double(startYear)
             let gg = chartData.groupWidth(groupSpace: groupSpace, barSpace: barSpace)

             barChartView.xAxis.axisMaximum = Double(startYear) + gg * Double(groupCount)
        barChartView.setVisibleXRange(minXRange: 50, maxXRange: 50)

             chartData.groupBars(fromX: Double(startYear), groupSpace: groupSpace, barSpace: barSpace)

        barChartView.data = chartData
        barChartView.xAxis.valueFormatter = IndexAxisValueFormatter(values: self.arrSleepSectionArray)

        barChartView.animate(yAxisDuration: 1.0, easingOption: .easeInOutBounce)

 }


    override func viewWillAppear(_ animated: Bool) {
        let vc = GraphFilterVC()
        vc.delegate = self
        
        bottom_table.reloadData()
        if isFromTimeLine {
            self.showTimeLinePopup()
        }else{
            getSleepData()
        }
    }
//    func stringForValue(_ value: Double, axis: AxisBase?) -> String {
//        return arrSleepSectionArray[Int(value)]
//
//    }

    func showTimeLinePopup()  {
        if isEditFromTimeLine {
            setEditLayoutForTimeLine(editDictionary: EditTimeLineDict as NSDictionary)
        }else{
            self.open_BottomSheet(self)
        }
    }

    func setEditLayoutForTimeLine(editDictionary:NSDictionary) {
        bottom_table.reloadData()
        self.isEditSleepData = true
        self.open_BottomSheet(self)
        
        let indexpathForPass = NSIndexPath(row: 0, section: 0)
        let passCell =  bottom_table.cellForRow(at: indexpathForPass as IndexPath)! as! DateCell
        passCell.datefld.text = editDictionary["sleep_date"] as? String
        
        let indexpathForStartTime = NSIndexPath(row: 1, section: 0)
        let startTimeCell =  bottom_table.cellForRow(at: indexpathForStartTime as IndexPath)! as! feedChartCell3
        startTimeCell.timefld.text = editDictionary["sleep_start_time"] as? String
        
        let indexpathForEndTime = NSIndexPath(row: 2, section: 0)
        let endTimeCell =  bottom_table.cellForRow(at: indexpathForEndTime as IndexPath)! as! feedChartCell3
        endTimeCell.timefld.text = editDictionary["sleep_end_time"] as? String
        
        let indexpathForSleep = NSIndexPath(row: 3, section: 0)
        let sleepTimeCell =  bottom_table.cellForRow(at: indexpathForSleep as IndexPath)! as! sleepCell4
        sleepTimeCell.sleep_Position.text = editDictionary["sleep_position"] as? String
        
    }

    
    func getSleepData() {
        
        self.arrSleep = DatabaseHelper.shareInstance.getSleepData()
        arrSleepSectionArray.removeAll()
        arrayofArraySleep.removeAll()
//        unitsSold.removeAll()
//        unitsBought.removeAll()
        points.removeAll()
        if arrSleep.count == 0 {
            print("error")
            self.empty_view.isHidden = false
        }
        else{
            self.empty_view.isHidden = true
            let sleepDataDictionary = Dictionary(grouping: arrSleep, by: { $0.sleep_date! })
            for (key, value) in sleepDataDictionary {
                print("\(key) -> \(value)")
                arrSleepSectionArray.append(key)
//                arrayofArraySleep.append(value as NSArray)
            }
            
                filterOptionsArray = arrSleepSectionArray
                let array:[String] = arrSleepSectionArray
                self.arrSleepSectionArray = array.sorted(by:{ (firstItem, secondItem) -> Bool in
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

                for dateStr in arrSleepSectionArray {
                    var array = [Sleep_Session]()
                    var totalLeft: Double = Double()
                    let totalRight: Double = Double()

                    for Dict in arrSleep {
                        if Dict.sleep_date == dateStr {
                            array.append(Dict)
                            
                            totalLeft  += Double(findDateDiff1(time1Str: Dict.sleep_start_time!, time2Str: Dict.sleep_end_time!))
                            print(totalLeft,"")
                            
                        }

                    }
                    arrayofArraySleep.append(array as NSArray)
//                    unitsSold.append(totalRight)
//                    unitsBought.append(totalLeft)
                    points.append(totalLeft + 10)
                    print("",points)
                }

            }
            print("arrSleepSectionArray-",arrSleepSectionArray.count,"arrayofArraySleep-",arrayofArraySleep.count)
        chartCollection.reloadData()
        history.reloadData()
//        setChart()
    }
    func getDateDiff(start: Date, end: Date) -> Int  {
        let calendar = Calendar.current
        let dateComponents = calendar.dateComponents([Calendar.Component.second], from: start, to: end)

        let Minute = dateComponents.minute
        return Int(Minute!)
    }

    @IBAction func hideshowView(_ sender: UIButton) {
        if !sender.isSelected {
            sender.isSelected = true
            historyHeaderView.isHidden = false
            historyLabel.isHidden = false
            history.isHidden = false
            backView.isHidden = true

        }else {
            sender.isSelected = false
            historyHeaderView.isHidden = true
            historyLabel.isHidden = true
            history.isHidden = true
            backView.isHidden = false 

        
        }
    }
    @IBAction func AddSleepData(_ sender: Any) {
        back_View.isHidden = false
        bottom_view.isHidden = false
        self.tabBarController?.tabBar.isHidden = true
    }
    @IBAction func save_view(_ sender: Any) {
        
        if isEditSleepData {
            EditSleepTable()
        }else{
            SaveSleepTable()


        }
        

    }
    @IBAction func cross(_ sender: Any) {
        if arrSleep.count == 0 {
            isEditSleepData = false
            back_View.isHidden = true
            bottom_view.isHidden = true
            self.tabBarController?.tabBar.isHidden = false
            self.empty_view.isHidden = false
            
        }
        else {
            isEditSleepData = false
            back_View.isHidden = true
            bottom_view.isHidden = true
            self.tabBarController?.tabBar.isHidden = false
            self.empty_view.isHidden = true

        }
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }

    }
    @IBAction func back_Action(_ sender: Any) {
        self.navigationController?.popViewController(animated : true)

    }

    func findDateDiff1(time1Str: String, time2Str: String) -> Int {
//        let timeformatter = DateFormatter()
//        timeformatter.dateFormat = "MMMM dd, yyyy hh:mm a"
//
//
//        guard let time1 = timeformatter.date(from: (time1Str)),
//              let time2 = timeformatter.date(from: (time2Str))
//        else { return "" }
//
//        //You can directly use from here if you have two dates
//
//        let interval = time2.timeIntervalSince(time1)
//        let hour = (interval / 60);
//        let minute = interval.truncatingRemainder(dividingBy: 3600) / 60
//        let intervalInt = Int(interval)
//        print("", intervalInt)
//        return "\(intervalInt < 0 ? "-" : "")\(Int(hour))h\(Int(minute))m"
        let timeformatter = DateFormatter()
        timeformatter.dateFormat = "MMMM dd, yyyy hh:mm a"

        guard let time1 = timeformatter.date(from: (time1Str)),
              let time2 = timeformatter.date(from: (time2Str))
        else { return 0 }

        //You can directly use from here if you have two dates
//        let elapsedTime = time2.timeIntervalSince(time1)

        // convert from seconds to hours, rounding down to the nearest hour
//        let Minute = floor(elapsedTime * 60)

        // we have to subtract the number of seconds in hours from minutes to get
        // the remaining minutes, rounding down to the nearest minute (in case you
        // want to get seconds down the road)
//        let minutes = floor((elapsedTime - ( hours * 60 * 60)) / 60)
        let difference = Calendar.current.dateComponents([ .hour], from: time1, to: time2)
        let formattedString = String(format: "%02ld",  difference.hour!)
        return Int(formattedString)!
//        print("\(Int(hours))h \(Int(minutes))m")
//        return Int(Minute)
//      print(Minute)
    }

    func findDateDiff(time1Str: String, time2Str: String) -> String {
//        let timeformatter = DateFormatter()
//        timeformatter.dateFormat = "MMMM dd, yyyy hh:mm a"
//
//
//        guard let time1 = timeformatter.date(from: (time1Str)),
//              let time2 = timeformatter.date(from: (time2Str))
//        else { return "" }
//
//        //You can directly use from here if you have two dates
//
//        let interval = time2.timeIntervalSince(time1)
//        let hour = (interval / 60);
//        let minute = interval.truncatingRemainder(dividingBy: 3600) / 60
//        let intervalInt = Int(interval)
//        print("", intervalInt)
//        return "\(intervalInt < 0 ? "-" : "")\(Int(hour))h\(Int(minute))m"
        let timeformatter = DateFormatter()
        timeformatter.dateFormat = "MMMM dd, yyyy hh:mm a"

        guard let time1 = timeformatter.date(from: (time1Str)),
              let time2 = timeformatter.date(from: (time2Str))
        else { return "" }

        //You can directly use from here if you have two dates
        let elapsedTime = time2.timeIntervalSince(time1)

        // convert from seconds to hours, rounding down to the nearest hour
        let hours = floor(elapsedTime / 60 / 60)

        // we have to subtract the number of seconds in hours from minutes to get
        // the remaining minutes, rounding down to the nearest minute (in case you
        // want to get seconds down the road)
        let minutes = floor((elapsedTime - (hours * 60 * 60)) / 60)

        print("\(Int(hours))h \(Int(minutes))m")
        return "\(Int(hours))h \(Int(minutes))m"

    }


    @IBAction func open_BottomSheet(_ sender: Any) {
//        fatalError()

        if isEditSleepData {
            editSleepLable.text = "Edit Sleep Session"
        }else{
            editSleepLable.text = "Sleep Session"
            bottom_table.reloadData()

        }
        self.empty_view.isHidden = true
        back_View.isHidden = false
        bottom_view.isHidden = false
        self.tabBarController?.tabBar.isHidden = true
    }
    
    func SaveSleepTable() {
        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = bottom_table.cellForRow(at: indexPath as IndexPath) as? DateCell
        
        guard let sleepdate = feedCell!.datefld.text, sleepdate.trimmingCharacters(in: .whitespaces).count > 0  else {
            
            self.showSnackBarAlert(messageStr: "Please enter sleep session date")
            return
        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let breastfeedCell1 = bottom_table.cellForRow(at: indexPath1 as IndexPath)! as? feedChartCell3
        
        guard let sleepStartTime = breastfeedCell1!.timefld.text, sleepStartTime.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter sleep start time")
            return
        }
        let indexPath2 = NSIndexPath(row: 2, section: 0)
        let breastfeedCell2 = bottom_table.cellForRow(at: indexPath2 as IndexPath)! as? feedChartCell3
        guard let sleepEndTime = breastfeedCell2!.timefld.text, sleepEndTime.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter sleep end time")
            return
        }
        
        let dateDiff = findDateDiff(time1Str: sleepStartTime, time2Str: sleepEndTime)
        print(dateDiff)
        if String(dateDiff).contains("-") {
            self.showSnackBarAlert(messageStr: "sleep end time should not be earlier than sleep start time")
            return
        }
        
        let indexPath3 = NSIndexPath(row: 3, section: 0)
        let feed_Cell3 = bottom_table.cellForRow(at: indexPath3 as IndexPath)! as? sleepCell4

        guard let sleepPosition = feed_Cell3!.sleep_Position.text, sleepPosition.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter sleep position ")
            return
        }
        
                        back_View.isHidden = true
                        bottom_view.isHidden = true
                        self.tabBarController?.tabBar.isHidden = false

        // SaveFeedingTable()
        
        let SleepModel = SleepViewModel()
        SleepModel.sleep_date = sleepdate
        SleepModel.sleep_start_time = sleepStartTime
        SleepModel.sleep_end_time = sleepEndTime
        SleepModel.sleep_position = sleepPosition
        SleepModel.baby_id = _APP_MANAGER.selectedBabyid
        SleepModel.sleep_id = Int64(Date().timeIntervalSince1970)
        SleepModel.SaveSleepTable()
        self.showSnackBarAlert(messageStr: "SLEEP SESSION LOGGED SUCCESSFULLY")
        getSleepData()
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
    }

    func EditSleepTable() {
        
        
        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = bottom_table.cellForRow(at: indexPath as IndexPath) as? DateCell
        
        guard let sleepdate = feedCell!.datefld.text, sleepdate.trimmingCharacters(in: .whitespaces).count > 0  else {
            
            self.showSnackBarAlert(messageStr: "Please enter sleep session date")
            return
        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let breastfeedCell1 = bottom_table.cellForRow(at: indexPath1 as IndexPath)! as? feedChartCell3
        
        guard let sleepStartTime = breastfeedCell1!.timefld.text, sleepStartTime.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter sleep start time")
            return
        }
        let indexPath2 = NSIndexPath(row: 2, section: 0)
        let breastfeedCell2 = bottom_table.cellForRow(at: indexPath2 as IndexPath)! as? feedChartCell3
        guard let sleepEndTime = breastfeedCell2!.timefld.text, sleepEndTime.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter sleep end time")
            return
        }
        let indexPath3 = NSIndexPath(row: 3, section: 0)
        let feed_Cell3 = bottom_table.cellForRow(at: indexPath3 as IndexPath)! as? sleepCell4

        guard let sleepPosition = feed_Cell3!.sleep_Position.text, sleepPosition.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter sleep position ")
            return
        }
        
                        back_View.isHidden = true
                        bottom_view.isHidden = true
                        self.tabBarController?.tabBar.isHidden = false

        // SaveFeedingTable()
        
        let SleepModel = SleepViewModel()
        SleepModel.sleep_date = sleepdate
        SleepModel.sleep_start_time = sleepStartTime
        SleepModel.sleep_end_time = sleepEndTime
        SleepModel.sleep_position = sleepPosition
        
        if isEditFromTimeLine {
            let babyid = EditTimeLineDict["baby_id"] as? Int64
            let sleep_id = EditTimeLineDict["sleep_id"] as? Int64
            print(babyid!,sleep_id!)
            SleepModel.baby_id = babyid
            SleepModel.sleep_id = sleep_id
        }else{
            let array = arrayofArraySleep[EditIndexPathValue!.section] as? [Sleep_Session]
            let EditDataDict = array![EditIndexPathValue!.row]
            
            SleepModel.baby_id = EditDataDict.baby_id
            SleepModel.sleep_id = EditDataDict.sleep_id
        }
        
        SleepModel.editSleepInfo()
        self.showSnackBarAlert(messageStr: "Data updated successfully")
        isEditSleepData = false
        
        getSleepData()
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
    }


    func numberOfSections(in tableView: UITableView) -> Int {
        if tableView == history {
            
            return arrSleepSectionArray.count
        }
        if tableView == bottom_table {
            
            return 1
        }
        
        return 1
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if tableView == bottom_table {
            
            return UITableViewHeaderFooterView()
        }
        
        else if tableView == history {
            let headerCell1 = Bundle.main.loadNibNamed("historyHeader", owner: self, options: nil)?.first as? historyHeader
            headerCell1?.headerDateLabel.text = arrSleepSectionArray[section]
        return headerCell1

        }
        
        return UITableViewHeaderFooterView()

     }
    func formattedDateFromString(dateString: String, withFormat format: String) -> String? {

        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "dd/MM/yyyy"

        if let date = inputFormatter.date(from: dateString) {

            let outputFormatter = DateFormatter()
          outputFormatter.dateFormat = format

            return outputFormatter.string(from: date)
        }

        return nil
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if tableView == bottom_table {
            return 0
        }
        
        else if tableView == history {
            return 40
        }
        
        return CGFloat(Int())
    }


    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == bottom_table {
            
            return 4
        }
        else if tableView == history {
            
            let array = arrayofArraySleep[section]
            return array.count
            
        }
        else if tableView == sleep_PositionTable {
            
            return Array_Position.count
        }
        
        return Int(CGFloat())
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if tableView == bottom_table {
            if indexPath.row == 0 {
                return 70
            }
            if indexPath.row ==  1 {
                return 50
            }
            if indexPath.row ==  2 {
                return 50
            }
            if indexPath.row ==  3 {
                return 50
            }

        }
        else if tableView == history {
            
            
                return 40
            
        }
        else if tableView == sleep_PositionTable {
            
            
                return 50
            
        }
        

        
        return CGFloat()


    }
    
//    @IBAction func save(_ sender: Any) {
//        back_View.isHidden = true
//        bottom_view.isHidden = true
//
//    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView == bottom_table {
        if indexPath.row == 0 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "DateCell", for: indexPath) as! DateCell
            let formatter = DateFormatter()
            formatter.dateStyle = .medium
            formatter.timeStyle = .none
            formatter.dateFormat = "MMMM dd, yyyy"
            cell.datefld.text = formatter.string(from: NSDate() as Date)
            //cell.datefld.text = ""


            return cell

        }
        else if indexPath.row == 1 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "TimeCell", for: indexPath) as! feedChartCell3

            let Timeformatter = DateFormatter()
            Timeformatter.dateFormat = "MMMM dd, yyyy hh:mm a"
            cell.timefld.text = Timeformatter.string(from: NSDate() as Date)
            //cell.timefld.text = ""
            return cell

        }
        else if indexPath.row == 2 {
            let cell1 = tableView.dequeueReusableCell(withIdentifier: "TimeCell1", for: indexPath) as! feedChartCell3
            

            cell1.timefld.text = ""

            return cell1

        }
        else if indexPath.row == 3{
            let cell = tableView.dequeueReusableCell(withIdentifier: "sleepCell4", for: indexPath) as! sleepCell4
           cell.sleep_Position.text = ""
            cell.sleep_Position.isUserInteractionEnabled = false

//            cell.sleep_Position.text = Array_Position[indexPath.row]
//            print("select position-",            cell.sleep_Position.text!)
            

            cell.select_position.addTarget(self, action: #selector(SleepPostionView), for: .touchUpInside)
            return cell

          }
        }
        else if tableView == history {
            let cell = tableView.dequeueReusableCell(withIdentifier: "sleep_historyCell", for: indexPath) as! sleep_historyCell
            let array = arrayofArraySleep[indexPath.section] as? [Sleep_Session]
//            let toDate = array![indexPath.row].sleep_end_time
//            let fromDate = array![indexPath.row].sleep_start_time
//            let delta = "\toDate" - \"fromDate!")
//            cell.duration.text = delta
            
            let dateDiff = findDateDiff(time1Str: String(array![indexPath.row].sleep_start_time!), time2Str: String(array![indexPath.row].sleep_end_time!))
            print(dateDiff)


            //cell.timefld.text = array![indexPath.row].sleep_start_time
            cell.timefld.text = _APP_MANAGER.convertDatetotimeFormater(array![indexPath.row].sleep_start_time!)
            cell.duration.text = dateDiff
            

            cell.actionfld.isUserInteractionEnabled = false
            cell.positionLabel.text = array![indexPath.row].sleep_position
            //cell.actionfld.tag = indexPath.row
            //cell.actionfld.addTarget(self,action: #selector(buttonAction), for: .touchUpInside )
           return cell
        }
        else if tableView == sleep_PositionTable {
            let sleepCell = tableView.dequeueReusableCell(withIdentifier: "SleepPositionCell", for: indexPath) as! SleepPositionCell
            sleepCell.positionLabel.text = Array_Position[indexPath.row]
            return sleepCell
             
        }
        
        return UITableViewCell()

    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
         if tableView == sleep_PositionTable {
            
        let cell1 = bottom_table.cellForRow(at: NSIndexPath(row: 3, section: 0) as IndexPath) as! sleepCell4
           cell1.sleep_Position.text = Array_Position[indexPath.row]
           print("select event-",cell1.sleep_Position.text!)
         }
         else if tableView == history
         {
            let array = arrayofArraySleep[indexPath.section] as? [Sleep_Session]
            buttonAction(sleep_id: array![indexPath.row].sleep_id,indexPath: indexPath)
         }
        
    }
//    func getDayOfWeek(_ today:String) -> Int? {
//        let formatter  = DateFormatter()
//        formatter.dateFormat = "yyyy-MM-dd"
//        guard let todayDate = formatter.date(from: today) else { return nil }
//        let myCalendar = Calendar(identifier: .gregorian)
//        let weekDay = myCalendar.component(.weekday, from: todayDate)
//        return weekDay
//    }
     func numberOfSections(in collectionView: UICollectionView) -> Int {
        if arrSleepSectionArray.count > 7 {
            return 7
        }
        return arrSleepSectionArray.count
     }
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
            
             let array = arrayofArraySleep[section]
            return array.count
         
    }
    func convertDatetotimeFormater(_ date: String) -> String
        {
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "MMM dd, yyyy"
            let date = dateFormatter.date(from: date)
            return  dateFormatter.string(from: date!)

        }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "sleepCell", for: indexPath) as! sleepCell
            let array = arrayofArraySleep[indexPath.section] as? [Sleep_Session]

//            let toDate = array![indexPath.row].sleep_end_time
//            let fromDate = array![indexPath.row].sleep_start_time
//            let delta = "\toDate" - \"fromDate!")
//            cell.duration.text = delta
            let dateDiff1 = findDateDiff1(time1Str: String(array![indexPath.row].sleep_start_time!), time2Str: String(array![indexPath.row].sleep_end_time!))
            print (dateDiff1)
            let dateDiff = findDateDiff(time1Str: String(array![indexPath.row].sleep_start_time!), time2Str: String(array![indexPath.row].sleep_end_time!))
            print(dateDiff)

                cell.label.text = dateDiff
        cell.heightConstraints.constant = CGFloat(dateDiff1  ) * 8.0 + 4//        cell.labelbottomcontraints.constant = 0
//        let lastWeekDate = Calendar.current.date(byAdding: .weekday, value: Int(array![indexPath.row].sleep_date!) , to: Date())!
//        let dateFormatter = DateFormatter()
//        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
//        dateFormatter.dateFormat = "yyyy-MM-dd"
//        let lastWeekDateString = dateFormatter.string(from: lastWeekDate)
            print ("", cell.label.text)
//       let weekdays = getDayOfWeek((array![indexPath.row].sleep_date!))
//        print("", weekdays)
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "MMM dd, yyyy"
//        let stringB = formattedDateFromString(dateString: String(array![indexPath.row].sleep_date!), withFormat: "MMM dd, yyyy")
//        let filename = inputFormatter.string(from: Int(array![indexPath.row].sleep_date!))
        cell.dateLabel.text  = convertDatetotimeFormater(array![indexPath.row].sleep_date!)

//        cell.labelchart.text = arrSleepSectionArray[indexPath.section]
        
        
            return cell
        

    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let layout = collectionViewLayout as! UICollectionViewFlowLayout
        let numberOfItemsPerRow: CGFloat = 1.0; print("")

        layout.minimumLineSpacing = 0
        layout.minimumInteritemSpacing = 0
        return CGSize(width: chartCollection.bounds.width/25, height: chartCollection.bounds.height)
        

           }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        
        
            return UIEdgeInsets(top: 0.0, left: 0.0, bottom: 0.0, right: 41.0)
        
    }
    
    @IBAction func Cancel_view(_ sender: Any) {
        viewposition.isHidden = true
        bottom_view.isHidden = false
        back_View.isHidden = false
        
        
    }
    @IBAction func save_sleepView(_ sender: Any) {
        
        viewposition.isHidden = true
        bottom_view.isHidden = false
        back_View.isHidden = false

    }
    @IBAction func done_sleepview(_ sender: Any) {
        viewposition.isHidden = true
        bottom_view.isHidden = false
        back_View.isHidden = false
        
    }
    @objc func SleepPostionView() {
        
        viewposition.isHidden = false
//        let popOverVC = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "PopupSheetVC") as! PopupSheetVC
//        self.addChild(popOverVC)
//        popOverVC.view.frame = self.view.frame
//        self.viewposition.addSubview(popOverVC.view)
//        popOverVC.didMove(toParent: self)
//
        back_View.isHidden = false

        bottom_view.isHidden = true
        
    }
    
    @objc func buttonAction(sleep_id:Int64, indexPath:IndexPath) {
        let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

        let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                        
        {
            (alert: UIAlertAction!) -> Void in
            let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this sleep data?", preferredStyle: .alert)
            alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
            alertmessage.addAction(UIAlertAction(title: "Delete", style: .default, handler: { (alert: UIAlertAction!) -> Void in
                print("Delete sleep data")
                
                let SleepModel = SleepViewModel()
                SleepModel.sleep_id = sleep_id
                
                SleepModel.deleteSleepInfo()
                self.showSnackBarAlert(messageStr: "DATA DELETED SUCCESSFULLY")
                self.getSleepData()
                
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

            self.isEditSleepData = true
            self.open_BottomSheet(self)
            self.setEditSleepLayout(indexPath: indexPath)
//            self.backView.isHidden = false
//            self.ContainerView.isHidden = false
//            self.view.addSubview(self.backView)
//            self.backView.addSubview(self.ContainerView)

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
    
    func setEditSleepLayout(indexPath: IndexPath)  {
        
        EditIndexPathValue = indexPath
        let array = arrayofArraySleep[indexPath.section] as? [Sleep_Session]
        let EditDataDict = array![indexPath.row]

        let indexpathForPass = NSIndexPath(row: 0, section: 0)
        let passCell =  bottom_table.cellForRow(at: indexpathForPass as IndexPath)! as! DateCell
        passCell.datefld.text = EditDataDict.sleep_date
        
        let indexpathForStartTime = NSIndexPath(row: 1, section: 0)
        let startTimeCell =  bottom_table.cellForRow(at: indexpathForStartTime as IndexPath)! as! feedChartCell3
        startTimeCell.timefld.text = EditDataDict.sleep_start_time
        
        let indexpathForEndTime = NSIndexPath(row: 2, section: 0)
        let endTimeCell =  bottom_table.cellForRow(at: indexpathForEndTime as IndexPath)! as! feedChartCell3
        endTimeCell.timefld.text = EditDataDict.sleep_end_time
        
        let indexpathForSleep = NSIndexPath(row: 3, section: 0)
        let sleepTimeCell =  bottom_table.cellForRow(at: indexpathForSleep as IndexPath)! as! sleepCell4
        sleepTimeCell.sleep_Position.text = EditDataDict.sleep_position

    

    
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
    
    func filterSleepData(monthYear:String) {
        self.arrSleep.removeAll()
        let filterArray = DatabaseHelper.shareInstance.getSleepData()
        let monthYearArray = monthYear.split(separator: ",")
        let monthStr = "\(monthYearArray[0])"
        let yearStr = "\(monthYearArray[1])"
        for item in filterArray {
            let sleepDate = item.sleep_date
            if sleepDate!.contains(monthStr) && sleepDate!.contains(yearStr) {
                self.arrSleep.append(item)
            }
        }
        
        
        arrSleepSectionArray.removeAll()
        arrayofArraySleep.removeAll()
//        unitsSold.removeAll()
//        unitsBought.removeAll()
        points.removeAll()
        if arrSleep.count == 0 {
            print("error")
            self.empty_view.isHidden = false
        }
        else{
            self.empty_view.isHidden = true
            let sleepDataDictionary = Dictionary(grouping: arrSleep, by: { $0.sleep_date! })
            for (key, value) in sleepDataDictionary {
                print("\(key) -> \(value)")
                arrSleepSectionArray.append(key)
//                arrayofArraySleep.append(value as NSArray)
            }
            
                let array:[String] = arrSleepSectionArray
                self.arrSleepSectionArray = array.sorted(by:{ (firstItem, secondItem) -> Bool in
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

                for dateStr in arrSleepSectionArray {
                    var array = [Sleep_Session]()
                    var totalLeft: Double = Double()
                    let totalRight: Double = Double()

                    for Dict in arrSleep {
                        if Dict.sleep_date == dateStr {
                            array.append(Dict)
                            
                            totalLeft  += Double(findDateDiff1(time1Str: Dict.sleep_start_time!, time2Str: Dict.sleep_end_time!))
                            print(totalLeft,"")
                            
                        }

                    }
                    arrayofArraySleep.append(array as NSArray)
//                    unitsSold.append(totalRight)
//                    unitsBought.append(totalLeft)
                    points.append(totalLeft + 10)
                    print("",points)
                }

            }
            print("arrSleepSectionArray-",arrSleepSectionArray.count,"arrayofArraySleep-",arrayofArraySleep.count)
        chartCollection.reloadData()
        history.reloadData()
//        setChart()
    }
    
    
    func selectedOption(month: String) {
        print("selectedOption-",month)
        self.weekLabel.text = month
        if month == "Week" {
             getSleepData()
        }else{
            filterSleepData(monthYear: month)
        }
        
    }
}
extension Date {

    static func - (lhs: Date, rhs: Date) -> TimeInterval {
        return lhs.timeIntervalSinceReferenceDate - rhs.timeIntervalSinceReferenceDate
    }

}
//extension SleepVC: UICollectionViewDelegateFlowLayout {
//
//    func collectionView(_ collectionView: UICollectionView,
//                        layout collectionViewLayout: UICollectionViewLayout,
//                        sizeForItemAt indexPath: IndexPath) -> CGSize {
//
//        return CGSize(width: collectionView.bounds.size.width - 16, height: 120)
//    }
//    func collectionView(_ collectionView: UICollectionView,
//                        layout collectionViewLayout: UICollectionViewLayout,
//                        minimumLineSpacingForSectionAt section: Int) -> CGFloat {
//        return 0
//    }
//
//    func collectionView(_ collectionView: UICollectionView,
//                        layout collectionViewLayout: UICollectionViewLayout,
//                        minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
//        return 0
//    }
//
//}
