//
//  pumpingVC.swift
//  Baby_JournalApp
//
//  Created by Silstone on 26/02/21.
//

import UIKit
import Charts

class pumpingVC: UIViewController,UITableViewDelegate,UITableViewDataSource,ChartViewDelegate, UIPickerViewDelegate, UIPickerViewDataSource,GraphFilterDelegate {
    
    @IBOutlet weak var backChartView: UIView!
    var ounces_Option = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10","11", "12", "13", "14", "15", "16", "17", "18", "19", "20","21","22","23","24","25","26","27","28","29","30","31","32","33","34","35","36","37","38","39","40","41","42","43","44","45","46","47","48","49","50"] //array for 2nd textfield
    var ounces1_Option = [ ".00",".01", ".02", ".03", ".04", ".05", ".06", ".07", ".08", ".09"] //array for 2nd textfield
    var ounce_Option = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10","11", "12", "13", "14", "15", "16", "17", "18", "19", "20","21","22","23","24","25","26","27","28","29","30","31","32","33","34","35","36","37","38","39","40","41","42","43","44","45","46","47","48","49","50"] //array for 2nd textfield
    var ounce1_Option = [ ".00",".01", ".02", ".03", ".04", ".05", ".06", ".07", ".08", ".09"] //array for 2nd textfield

    var KG  = "1"
    var KG1 =  ".00"
        var Lb = "1"
        var Lb1 = ".00"

    @IBOutlet weak var pumpingGraph: UICollectionView!
    @IBOutlet weak var rightOuncesSheet: UIView!
    var arrayPumping = [Pumping]()
    @IBOutlet weak var OuncesSheet : UIView!
    @IBOutlet weak var logPumpingBtn: UIButton!
    @IBOutlet weak var historyHeaderView: UIView!
    @IBOutlet weak var historyLabel: UILabel!
    @IBOutlet weak var weekDropBtn: UIButton!
    @IBOutlet weak var weekLabel: UILabel!
    @IBOutlet weak var sleep_sessionLabel: UILabel!
    var xVals = [String]()
    var yVals = [BarChartDataEntry]()

    @IBOutlet weak var empty_View: UIView!
    @IBOutlet weak var ouncesPicker: UIPickerView!
    @IBOutlet weak var barChart_View: BarChartView!
    var days: [String] = []
//    var teacher = ["MONTH","WEEK","DAY","AWARDS"]
//    var monthly = ["JAN","FEB","MAR","APR","MAY","JUNE","JULY","AUG","SEP","OCT","NOV","DEC"]
    var LeftPumping = [12.0, 6.0, 4.0, 11.0, 6.0, 8.0, 11.0]
    var rightPumping = [9.0, 4.0, 5.0, 8.0, 5.0, 6.0, 8.0]
    var isEditPumpingData = false

    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var backBtn: UIButton!
    @IBOutlet weak var bottomTable: UITableView!
    @IBOutlet weak var historyTable: UITableView!
    
    @IBOutlet weak var graphlabel: UILabel!
    @IBOutlet weak var rightOuncesPicker: UIPickerView!
    var arrayofArrayPumping = [NSArray]()
    var arrPumpingSectionArray = [String]()
    var filterOptionsArray = [String]()
    @IBOutlet weak var editPumpingLable: UILabel!
    var EditIndexPathValue:IndexPath?
    
    //From TimeLine
    var isFromTimeLine = false
    var isEditFromTimeLine = false
    var EditTimeLineDict = [String:Any]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        OuncesSheet.isHidden = true
         ouncesPicker.delegate = self
        ouncesPicker.dataSource = self
        rightOuncesSheet.isHidden = true
        rightOuncesPicker.delegate = self
        rightOuncesPicker.dataSource = self
        historyTable.tableFooterView = UIView(frame: .zero)
        backChartView.isHidden = false
        historyTable.isHidden = true
        historyLabel.isHidden = true
        historyHeaderView.isHidden = true
//        historyTable.isHidden = true
//        logPumpingBtn.isHidden = true
//        historyHeaderView.isHidden = true
//        historyLabel.isHidden = true
//        weekDropBtn.isHidden = true
//        weekLabel.isHidden = true
//        sleep_sessionLabel.isHidden = true
//        barChart_View.isHidden = true
        barChart_View.delegate = self
        historyTable.tableFooterView = UIView(frame: .zero)
        ()
        let nib = UINib(nibName: "historyHeader", bundle: nil)
        historyTable.register(nib, forHeaderFooterViewReuseIdentifier: "historyHeader")
        days = ["mon", "tue", "wed", "thu", "fri", "sat", "sun"]
        historyTable.tableFooterView = UIView()
        backView.isHidden = true
        backBtn.isHidden = true

        let legend = barChart_View.legend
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

        let xaxis = barChart_View.xAxis
//        xaxis.valueFormatter = axisFormatDelegate
        xaxis.drawGridLinesEnabled = false
        xaxis.labelPosition = .bottom
        xaxis.drawLimitLinesBehindDataEnabled = true

        xaxis.centerAxisLabelsEnabled = false
        xaxis.valueFormatter = IndexAxisValueFormatter(values:self.arrPumpingSectionArray)
//        xaxis.valueFormatter = IndexAxisValueFormatter(values:self.days)
        xaxis.granularity = 1
        barChart_View.xAxis.labelFont = UIFont(name: "Inter-Medium", size: 10.0)!
        barChart_View.xAxis.labelTextColor = #colorLiteral(red: 0.4, green: 0.4, blue: 0.4, alpha: 1)


        let leftAxisFormatter = NumberFormatter()
        leftAxisFormatter.maximumFractionDigits = 1

        let yaxis = barChart_View.leftAxis
        yaxis.spaceTop = 0.35
        yaxis.axisMinimum = 0
        yaxis.drawGridLinesEnabled = true
        barChart_View.rightAxis.enabled = false
        graphlabel.transform = CGAffineTransform(rotationAngle : (270 * CGFloat(2 * Double.pi)) / 360.0)
        yaxis.labelFont = UIFont(name: "Inter-Medium", size: 10.0)!
        yaxis.labelTextColor = #colorLiteral(red: 0.4, green: 0.4, blue: 0.4, alpha: 1)




        // Do any additional setup after loading the view.
    }
    override func viewWillAppear(_ animated: Bool) {
        bottomTable.reloadData()
        
        if isFromTimeLine {
            self.showTimeLinePopup()
        }else{
            getPumpingData()
        }
    }
    
    func showTimeLinePopup()  {
        if isEditFromTimeLine {
            setEditLayoutForTimeLine(editDictionary: EditTimeLineDict as NSDictionary)
        }else{
            self.open_sheet(self)
        }
    }

    func setEditLayoutForTimeLine(editDictionary:NSDictionary) {
        bottomTable.reloadData()
        self.isEditPumpingData = true
        self.open_sheet(self)
        
        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = bottomTable.cellForRow(at: indexPath as IndexPath)! as! pumpingCell1
        feedCell.duration_fld.text = "\(String(describing: editDictionary["pumping_left"]!))"

        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let feed_Cell1 = bottomTable.cellForRow(at: indexPath1 as IndexPath)! as! pumpingCell2
        feed_Cell1.quantity.text = "\(String(describing: editDictionary["pumping_right"]!))"

        let indexPath2 = NSIndexPath(row: 2, section: 0)
        let feed_Cell2 = bottomTable.cellForRow(at: indexPath2 as IndexPath)! as! DateCell
        feed_Cell2.datefld.text = editDictionary["pumping_date"] as? String

        let indexPath3 = NSIndexPath(row: 3, section: 0)
        let feed_Cell3 = bottomTable.cellForRow(at: indexPath3 as IndexPath)! as! TimeCell
        feed_Cell3.time_fld.text = editDictionary["pumping_time"] as? String
        
        let indexPathNote = NSIndexPath(row: 4, section: 0)
        let NoteCell = bottomTable.cellForRow(at: indexPathNote as IndexPath)! as? pumpingCell5
        NoteCell!.note.text = editDictionary["pumping_note"] as? String
        
    }
    
    @IBAction func showhideactionView(_ sender: UIButton) {
        if !sender.isSelected {
            sender.isSelected = true
            backChartView.isHidden = true
            historyTable.isHidden = false
            historyLabel.isHidden = false
            historyHeaderView.isHidden = false

            
            
        }else {
            sender.isSelected = false
            backChartView.isHidden = false
            historyTable.isHidden = true
            historyLabel.isHidden = true
            historyHeaderView.isHidden = true

            
            
            
        }
    }
    @IBAction func openPumpingSheet(_ sender: Any) {
        backView.isHidden = false
        backBtn.isHidden = false
        OuncesSheet.isHidden = true
        rightOuncesSheet.isHidden = true
        self.tabBarController?.tabBar.isHidden = true

    }
    func setChart2() {
        
        
        barChart_View.noDataText = "You need to provide data for the chart."
           var dataEntries: [BarChartDataEntry] = []
           var dataEntries1: [BarChartDataEntry] = []

           for var i in 0..<self.arrPumpingSectionArray.count where i < 7{
            let dataEntry = BarChartDataEntry(x: Double(i) , y: self.LeftPumping[i])
               dataEntries.append(dataEntry)
//
            let dataEntry1 = BarChartDataEntry(x: Double(i) , y: self.rightPumping[i])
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
//        barChart_View.dragEnabled = true

        let n = Double(dataSets.count)
        let groupSpace = 2.0 * n
        let barSpace = 0.2 * n
        let barWidth = (1 - (n * barSpace) - groupSpace) / n           // (0.3 + 0.05) * 2 + 0.3 = 1.00 -> interval per "group"

           let groupCount = self.arrPumpingSectionArray.count
           let startYear = 0
        chartData.barWidth = Double(2.0)
        barChart_View.xAxis.axisMinimum = Double(startYear)
           let gg = chartData.groupWidth(groupSpace: groupSpace, barSpace: barSpace)
           print("Groupspace: \(gg)")
        barChart_View.xAxis.axisMaximum = Double(startYear) + gg * Double(groupCount)
        barChart_View.setVisibleXRange(minXRange: 50, maxXRange: 50)
        barChart_View.animate(xAxisDuration: 1.0, yAxisDuration: 1.0)
        chartDataSet.drawValuesEnabled = true
        barChart_View.fitBars = true
        chartData.barWidth = Double(2.0)

//        graphView.xAxis.axisMinimum = 0
//        graphView.xAxis.axisMaximum = 60
//
           chartData.groupBars(fromX: Double(startYear), groupSpace: groupSpace, barSpace: barSpace)
           chartData.groupWidth(groupSpace: groupSpace, barSpace: barSpace)
        barChart_View.notifyDataSetChanged()

        barChart_View.data = chartData
           //background color
        barChart_View.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)

           //chart animation
        barChart_View.animate(yAxisDuration: 1.0, easingOption: .easeInOutBounce)
        barChart_View.dragEnabled = true

        barChart_View.xAxis.valueFormatter = IndexAxisValueFormatter(values: self.arrPumpingSectionArray)
       }

    func chartTranslated(_ chartView: ChartViewBase, dX: CGFloat, dY: CGFloat, entry: ChartDataEntry?, highlight: Highlight?, centerIndices:Highlight?) {
        if let entry = entry, let highlight = highlight {
            print("chartTranslated info:\n\(self)\ndX and dY:\(dX)-\(dY)\nentry:\(entry)\nhightlight:\(highlight)")
        if let centerIndices = centerIndices {
            print("\n center indices is:\n\(centerIndices)")
        }
        }}

    @IBAction func save_Pumping(_ sender: Any) {
        
        if isEditPumpingData {
            EditPumpingTable()
        }else{
            SavePumpingTable()
        }
        
//        historyTable.isHidden = false
//        logPumpingBtn.isHidden = false
//        historyHeaderView.isHidden = false
//        historyLabel.isHidden = false
//        weekDropBtn.isHidden = false
//        weekLabel.isHidden = false
//        sleep_sessionLabel.isHidden = false
//        barChart_View.isHidden = false
//        empty_View.isHidden = true

    }
    @IBAction func back_Action(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    func SavePumpingTable() {
        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = bottomTable.cellForRow(at: indexPath as IndexPath) as? pumpingCell1
        
        guard let pumpingLeft = feedCell!.duration_fld.text, pumpingLeft.trimmingCharacters(in: .whitespaces).count > 0  else {
            
            self.showSnackBarAlert(messageStr: "Please enter left breast pumping time")
            return
        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let breastfeedCell1 = bottomTable.cellForRow(at: indexPath1 as IndexPath)! as? pumpingCell2
        
        guard let pumpingRight = breastfeedCell1!.quantity.text, pumpingRight.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter right breast pumping time")
            return
        }
        let indexPath2 = NSIndexPath(row: 2, section: 0)
        let breastfeedCell2 = bottomTable.cellForRow(at: indexPath2 as IndexPath)! as? DateCell
        guard let FeedingType2 = breastfeedCell2!.datefld.text, FeedingType2.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter pumping date")
            return
        }
        let indexPath3 = NSIndexPath(row: 3, section: 0)
        let feed_Cell3 = bottomTable.cellForRow(at: indexPath3 as IndexPath)! as? TimeCell
        
        guard let FeedingType3 = feed_Cell3!.time_fld.text, FeedingType3.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter pumping time")
            return
        }
        
        let indexPathNote = NSIndexPath(row: 4, section: 0)
        let NoteCell = bottomTable.cellForRow(at: indexPathNote as IndexPath)! as? pumpingCell5
        let pumpingNote = NoteCell!.note.text
        
        let PumpingModel = PumpingViewModel()
        PumpingModel.pumping_left = Float(pumpingLeft)
        PumpingModel.pumping_right = Float(pumpingRight)
        PumpingModel.pumping_date = FeedingType2
        PumpingModel.pumping_time = FeedingType3
        PumpingModel.pumping_note = pumpingNote
        PumpingModel.baby_id = _APP_MANAGER.selectedBabyid
        PumpingModel.pumping_id = Int64(Date().timeIntervalSince1970)
        PumpingModel.SavePumpingTable()
        getPumpingData()
        OuncesSheet.isHidden = true
        rightOuncesSheet.isHidden = true
        backView.isHidden = true
        bottomTable.isHidden = true
        backBtn.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

        // SaveFeedingTable()
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
    }
    
    func EditPumpingTable() {
        
        
        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = bottomTable.cellForRow(at: indexPath as IndexPath) as? pumpingCell1
        
        guard let pumpingLeft = feedCell!.duration_fld.text, pumpingLeft.trimmingCharacters(in: .whitespaces).count > 0  else {
            
            self.showSnackBarAlert(messageStr: "Please enter left breast pumping time")
            return
        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let breastfeedCell1 = bottomTable.cellForRow(at: indexPath1 as IndexPath)! as? pumpingCell2
        
        guard let pumpingRight = breastfeedCell1!.quantity.text, pumpingRight.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter right breast pumping time")
            return
        }
        let indexPath2 = NSIndexPath(row: 2, section: 0)
        let breastfeedCell2 = bottomTable.cellForRow(at: indexPath2 as IndexPath)! as? DateCell
        guard let FeedingType2 = breastfeedCell2!.datefld.text, FeedingType2.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter pumping date")
            return
        }
        let indexPath3 = NSIndexPath(row: 3, section: 0)
        let feed_Cell3 = bottomTable.cellForRow(at: indexPath3 as IndexPath)! as? TimeCell
        
        guard let FeedingType3 = feed_Cell3!.time_fld.text, FeedingType3.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter pumping time")
            return
        }
        
        let indexPathNote = NSIndexPath(row: 4, section: 0)
        let NoteCell = bottomTable.cellForRow(at: indexPathNote as IndexPath)! as? pumpingCell5
        let pumpingNote = NoteCell!.note.text
        
        let PumpingModel = PumpingViewModel()
        PumpingModel.pumping_left = Float(pumpingLeft)
        PumpingModel.pumping_right = Float(pumpingRight)
        PumpingModel.pumping_date = FeedingType2
        PumpingModel.pumping_time = FeedingType3
        PumpingModel.pumping_note = pumpingNote
        
        if isEditFromTimeLine {
            let babyid = EditTimeLineDict["baby_id"] as? Int64
            let pumping_id = EditTimeLineDict["pumping_id"] as? Int64
            print(babyid!,pumping_id!)
            PumpingModel.baby_id = babyid
            PumpingModel.pumping_id = pumping_id
        }else{
            let array = arrayofArrayPumping[EditIndexPathValue!.section] as? [Pumping]
            let EditDataDict = array![EditIndexPathValue!.row]
            
            PumpingModel.baby_id = EditDataDict.baby_id
            PumpingModel.pumping_id = EditDataDict.pumping_id
        }
        
        PumpingModel.EditPumpingTable()
        self.showSnackBarAlert(messageStr: "DATA UPDATED SUCCESSFULLY")
        isEditPumpingData = false
        
        getPumpingData()
        OuncesSheet.isHidden = true
        rightOuncesSheet.isHidden = true

        backView.isHidden = true
        bottomTable.isHidden = true
        backBtn.isHidden = true
        self.tabBarController?.tabBar.isHidden = false

        // SaveFeedingTable()
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
    }
    func getPumpingData() {
        
        self.arrayPumping = DatabaseHelper.shareInstance.getPumpingData()

        arrayofArrayPumping.removeAll()
        arrPumpingSectionArray.removeAll()
        LeftPumping.removeAll()
        rightPumping.removeAll()
        
        
        if arrayPumping.count == 0 {
            print("error")
            self.empty_View.isHidden = false
        }
        else{
            
            print(arrayPumping)
            self.empty_View.isHidden = true
            let pumpingDataDictionary = Dictionary(grouping: arrayPumping, by: { $0.pumping_date! })
            for (key, value) in pumpingDataDictionary {
                print("\(key) -> \(value)")
                arrPumpingSectionArray.append(key)
                
//                arrayofArrayPumping.append(value as NSArray)
            }
                filterOptionsArray = arrPumpingSectionArray
                let array:[String] = arrPumpingSectionArray
                self.arrPumpingSectionArray = array.sorted(by:{ (firstItem, secondItem) -> Bool in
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
                
                for dateStr in arrPumpingSectionArray {
                    var array = [Pumping]()
                    var totalLeft1: Double = Double()
                    var totalRight1: Double = Double()
                    
                    for Dict in arrayPumping {
                        if Dict.pumping_date == dateStr {
                        array.append(Dict)
                            let myStringToTwoDecimals = String(format:"%.2f", Dict.pumping_left)
                            let myStringToTwoDecimals1 = String(format:"%.2f", Dict.pumping_right)

                            totalLeft1 += Double(myStringToTwoDecimals)!
                            totalRight1 += Double(myStringToTwoDecimals1)!

                        }
                    }
                    arrayofArrayPumping.append(array as NSArray)
                    LeftPumping.append(totalLeft1)
                    rightPumping.append(totalRight1)



            }
            
          
        }
        pumpingGraph.reloadData()
        historyTable.reloadData()
//        setChart2()
        print("arrayPumping-",self.arrayPumping)
    }
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        
        if pickerView == ouncesPicker {
        return 2
        }
        else if pickerView == rightOuncesPicker {
            return 2
        }
        
        return Int()
    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        
        if pickerView == ouncesPicker {

        switch component {
        case 0:
            return ounces_Option.count
        case 1:
            return ounces1_Option.count
        default:
            return 0
          }
        }
        else if pickerView == rightOuncesPicker {

        switch component {
        case 0:
            return ounce_Option.count
        case 1:
            return ounce1_Option.count

        default:
            return 0
          }
        }
        return 0
    }

    func pickerView(_ pickerView: UIPickerView, widthForComponent component: Int) -> CGFloat {
        if pickerView == ouncesPicker {
            return ouncesPicker.frame.size.width/2

        }
        else if pickerView == rightOuncesPicker {

        return rightOuncesPicker.frame.size.width/2
        }
        else {
            return ouncesPicker.frame.size.width/2

        }
        return ouncesPicker.frame.size.width/2

    }

    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
         if pickerView == ouncesPicker {

            switch component {
            case 0:
                
                 return ounces_Option[row]
            case 1:

                return "\(ounces1_Option[row]) oz"
            default:
                return ""
            }

        }
         else if pickerView == rightOuncesPicker {
            switch component {
            

            case 0:

                return ounce_Option[row]
            case 1:

                return "\(ounce1_Option[row]) oz"
                
            default:
                return ""
            }

        }
        
        return String()
        }


    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        if pickerView == ouncesPicker {

       switch component {
       case 0:
           KG = String(ounces_Option[row])
           

       case 1:
           KG1  = String(ounces1_Option[row])


       default:

           break;
       }

       }
       
   
        else if pickerView == rightOuncesPicker {
           switch component {
           case 0:
//                Lb = Float(Lbs_Option[row]) ?? 0
               Lb = String(ounce_Option[row])

           case 1:
//                Lb1  = Float(Lbs1_Option[row]) ?? 0
               Lb1 = String(ounce1_Option[row])

           default:

               break;
           }

       }
    }


    
    func numberOfSections(in tableView: UITableView) -> Int {
        
        if tableView == historyTable {
            return arrPumpingSectionArray.count
        }
        else if tableView == bottomTable {
            return 1

        }
        
        return 1
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if tableView == historyTable {
            let headerCell1 = Bundle.main.loadNibNamed("historyHeader", owner: self, options: nil)?.first as? historyHeader
            headerCell1?.headerDateLabel.text = arrPumpingSectionArray[section]
        return headerCell1

        }
        else if tableView == bottomTable {
            
            return UITableViewHeaderFooterView()

        }

        return UITableViewHeaderFooterView()
        

     }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if tableView == historyTable{
            return 40
        }
        else if tableView == bottomTable {
            return 0

        }
        
        return CGFloat(Int())
    }


    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        if tableView == bottomTable {
            
            return 5
        }
        else if tableView == historyTable {
            
            let array = arrayofArrayPumping[section]
            return array.count
            
        }
        
        return Int(CGFloat())

        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if tableView == historyTable {
            return 40

        }
        else if tableView == bottomTable {
            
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
                
                return 100
            }

        }
        
        return CGFloat()

    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView == historyTable {
            let cell = tableView.dequeueReusableCell(withIdentifier: "pumpingCell", for: indexPath) as! pumpingCell
            let array = arrayofArrayPumping[indexPath.section] as? [Pumping]
            cell.pumpingTime.text = array![indexPath.row].pumping_time
            let left = array![indexPath.row].pumping_left
            let right = array![indexPath.row].pumping_right
            
            cell.leftBreastPumping.text =  "\(left)" + "fl oz"
            cell.rightBreastPumping.text = "\(right)" + "fl oz"
        return cell

        }
        else if tableView == bottomTable {
            if indexPath.row == 0 {
                let cell1 = tableView.dequeueReusableCell(withIdentifier: "pumpingCell1", for: indexPath) as! pumpingCell1
                cell1.duration_fld.text = ""
                cell1.opensheet_Btn.addTarget(self, action: #selector(openBottomsheet1), for: .touchUpInside)
          return cell1
            }
           else if indexPath.row == 1{
                let cell1 = tableView.dequeueReusableCell(withIdentifier: "pumpingCell2", for: indexPath) as! pumpingCell2
              cell1.quantity.text = ""
            cell1.opensheet1_btn.addTarget(self, action: #selector(openBottomsheet), for: .touchUpInside)

          return cell1
            }
            else if indexPath.row == 2{
                let cell1 = tableView.dequeueReusableCell(withIdentifier: "DateCell", for: indexPath) as! DateCell
                let formatter = DateFormatter()
                formatter.dateStyle = .medium
                formatter.timeStyle = .none
                formatter.dateFormat = "MMMM dd, yyyy"
                cell1.datefld.text = formatter.string(from: NSDate() as Date)
                //cell1.datefld.text = ""
          return cell1
            }
            else if indexPath.row == 3{
                let cell1 = tableView.dequeueReusableCell(withIdentifier: "TimeCell", for: indexPath) as! TimeCell
                let Timeformatter = DateFormatter()
                Timeformatter.dateFormat = "hh:mm a"
                cell1.time_fld.text = Timeformatter.string(from: NSDate() as Date)
                //cell1.time_fld.text = ""
          return cell1
            }
            else if indexPath.row == 4{
                let cell1 = tableView.dequeueReusableCell(withIdentifier: "pumpingCell5", for: indexPath) as! pumpingCell5
                cell1.note.text = ""
          return cell1
            }


        }
        return UITableViewCell()

    }
    @IBAction func done_leftaction(_ sender: Any) {
        backBtn.isHidden = false
        OuncesSheet.isHidden = true
        backView.isHidden = false
        rightOuncesSheet.isHidden = true
        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = bottomTable.cellForRow(at: indexPath as IndexPath)! as! pumpingCell1

        feedCell.duration_fld.text = "\(KG)\(KG1)"
        feedCell.unitLabel.text = "oz"


    }
    
    @IBAction func cancel_leftAction(_ sender: Any) {
        backBtn.isHidden = false
        OuncesSheet.isHidden = true
        backView.isHidden = false
        rightOuncesSheet.isHidden = true
        
    }
    
    @IBAction func done_rightSheet(_ sender: Any) {
        backBtn.isHidden = false
        OuncesSheet.isHidden = true
        backView.isHidden = false
        rightOuncesSheet.isHidden = true
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let feedCell1 = bottomTable.cellForRow(at: indexPath1 as IndexPath)! as! pumpingCell2

        feedCell1.quantity.text = "\(Lb)\(Lb1)"
        feedCell1.UnitLabel.text = "oz"

    }
    
    @IBAction func cancel_rightSheet(_ sender: Any) {
        backBtn.isHidden = false
        OuncesSheet.isHidden = true
        backView.isHidden = false
        rightOuncesPicker.isHidden = true

    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
         
        if tableView == historyTable
         {
            let array = arrayofArrayPumping[indexPath.section] as? [Pumping]
            buttonAction(pumping_id: array![indexPath.row].pumping_id, indexPath: indexPath)
         }
        
    }
    
    @objc func openBottomsheet1() {
        backView.isHidden = true
        OuncesSheet.isHidden = false
        backBtn.isHidden = false
        rightOuncesSheet.isHidden = true
    }
    @objc func openBottomsheet() {
        backView.isHidden = true
        rightOuncesSheet.isHidden = false
        backBtn.isHidden = false
        OuncesSheet.isHidden = true

    }

    
    @objc func buttonAction (pumping_id:Int64, indexPath:IndexPath) {
        let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

        let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                        
        {
            (alert: UIAlertAction!) -> Void in
            let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this data?", preferredStyle: .alert)
            alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
            alertmessage.addAction(UIAlertAction(title: "Delete", style: .default, handler: { (alert: UIAlertAction!) -> Void in

                let PumpingModel = PumpingViewModel()
                PumpingModel.pumping_id = pumping_id
                
                PumpingModel.deletePumping()
                self.showSnackBarAlert(messageStr: "DATA DELETED SUCCESSFULLY")
                self.getPumpingData()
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

            self.isEditPumpingData = true
            self.open_sheet(self)
            self.setEditPumpingLayout(indexPath: indexPath)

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
    
    func setEditPumpingLayout(indexPath: IndexPath)  {

        self.EditIndexPathValue = indexPath
        let array = arrayofArrayPumping[indexPath.section] as? [Pumping]
        let EditDataDict = array![indexPath.row]

        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = bottomTable.cellForRow(at: indexPath as IndexPath)! as! pumpingCell1
        feedCell.duration_fld.text = "\(EditDataDict.pumping_left)"

        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let feed_Cell1 = bottomTable.cellForRow(at: indexPath1 as IndexPath)! as! pumpingCell2
        feed_Cell1.quantity.text = "\(EditDataDict.pumping_right)"

        let indexPath2 = NSIndexPath(row: 2, section: 0)
        let feed_Cell2 = bottomTable.cellForRow(at: indexPath2 as IndexPath)! as! DateCell
        feed_Cell2.datefld.text = EditDataDict.pumping_date

        let indexPath3 = NSIndexPath(row: 3, section: 0)
        let feed_Cell3 = bottomTable.cellForRow(at: indexPath3 as IndexPath)! as! TimeCell
        feed_Cell3.time_fld.text = EditDataDict.pumping_time
        
        let indexPathNote = NSIndexPath(row: 4, section: 0)
        let NoteCell = bottomTable.cellForRow(at: indexPathNote as IndexPath)! as? pumpingCell5
        NoteCell!.note.text = EditDataDict.pumping_note
        
 
    }
    
    @IBAction func open_sheet(_ sender: Any) {
        
        if isEditPumpingData{
            editPumpingLable.text = "Edit Pumping"
            let indexPath1 = NSIndexPath(row: 1, section: 0)
            let feedCell1 = bottomTable.cellForRow(at: indexPath1 as IndexPath)! as! pumpingCell2
            feedCell1.UnitLabel.text = "oz"
            let indexPath = NSIndexPath(row: 0, section: 0)
            let feedCell = bottomTable.cellForRow(at: indexPath as IndexPath)! as! pumpingCell1

            feedCell.unitLabel.text = "oz"

        }else{
            editPumpingLable.text = "Pumping"
            let indexPath1 = NSIndexPath(row: 1, section: 0)
            let feedCell1 = bottomTable.cellForRow(at: indexPath1 as IndexPath)! as! pumpingCell2
            feedCell1.UnitLabel.text = ""
            let indexPath = NSIndexPath(row: 0, section: 0)
            let feedCell = bottomTable.cellForRow(at: indexPath as IndexPath)! as! pumpingCell1

            feedCell.unitLabel.text = ""

            bottomTable.reloadData()
        }
        self.empty_View.isHidden = true
        backView.isHidden = false
        bottomTable.isHidden = false
        OuncesSheet.isHidden = true
        rightOuncesSheet.isHidden = true
        backBtn.isHidden = false
        self.tabBarController?.tabBar.isHidden = true

    }
    @IBAction func crossView(_ sender: Any) {
        if arrayPumping.count == 0 {

        isEditPumpingData = false
        backView.isHidden = true
        backBtn.isHidden = true
        bottomTable.isHidden = true
        OuncesSheet.isHidden = true
        rightOuncesSheet.isHidden = true
            self.empty_View.isHidden = false
        self.tabBarController?.tabBar.isHidden = false
        }
        else {
            isEditPumpingData = false
            backView.isHidden = true
            backBtn.isHidden = true
            bottomTable.isHidden = true
            OuncesSheet.isHidden = true
            rightOuncesSheet.isHidden = true
                self.empty_View.isHidden = true
            self.tabBarController?.tabBar.isHidden = false

        }
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
        
    }
    @IBAction func save_View(_ sender: Any) {
        backView.isHidden = true
        backBtn.isHidden = true
        bottomTable.isHidden = true
        OuncesSheet.isHidden = true
        rightOuncesSheet.isHidden = true

        self.tabBarController?.tabBar.isHidden = false


    }
    
    func filterPumpingData(monthYear:String) {
        self.arrayPumping.removeAll()
        let filterArray = DatabaseHelper.shareInstance.getPumpingData()
        let monthYearArray = monthYear.split(separator: ",")
        let monthStr = "\(monthYearArray[0])"
        let yearStr = "\(monthYearArray[1])"
        for item in filterArray {
            let sleepDate = item.pumping_date
            if sleepDate!.contains(monthStr) && sleepDate!.contains(yearStr) {
                self.arrayPumping.append(item)
            }
        }
        

        arrayofArrayPumping.removeAll()
        arrPumpingSectionArray.removeAll()
        LeftPumping.removeAll()
        rightPumping.removeAll()
        
        
        if arrayPumping.count == 0 {
            print("error")
            self.empty_View.isHidden = false
        }
        else{
            
            print(arrayPumping)
            self.empty_View.isHidden = true
            let pumpingDataDictionary = Dictionary(grouping: arrayPumping, by: { $0.pumping_date! })
            for (key, value) in pumpingDataDictionary {
                print("\(key) -> \(value)")
                arrPumpingSectionArray.append(key)
                
//                arrayofArrayPumping.append(value as NSArray)
            }
                let array:[String] = arrPumpingSectionArray
                self.arrPumpingSectionArray = array.sorted(by:{ (firstItem, secondItem) -> Bool in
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
                
                for dateStr in arrPumpingSectionArray {
                    var array = [Pumping]()
                    var totalLeft1: Double = Double()
                    var totalRight1: Double = Double()
                    
                    for Dict in arrayPumping {
                        if Dict.pumping_date == dateStr {
                        array.append(Dict)
                            let myStringToTwoDecimals = String(format:"%.2f", Dict.pumping_left)
                            let myStringToTwoDecimals1 = String(format:"%.2f", Dict.pumping_right)

                            totalLeft1 += Double(myStringToTwoDecimals)!
                            totalRight1 += Double(myStringToTwoDecimals1)!

                        }
                    }
                    arrayofArrayPumping.append(array as NSArray)
                    LeftPumping.append(totalLeft1)
                    rightPumping.append(totalRight1)



            }
            
          
        }
        pumpingGraph.reloadData()
        historyTable.reloadData()
//        setChart2()
        print("arrayPumping-",self.arrayPumping)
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
             getPumpingData()
        }else{
            filterPumpingData(monthYear: month)
        }
        
    }
}
extension pumpingVC: UICollectionViewDelegate, UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
            
     if arrPumpingSectionArray.count > 7 {
                return 7
            }
     return arrPumpingSectionArray.count
         
    }
    func convertDatetotimeFormater(_ date: String) -> String
        {
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "MMM dd, yyyy"
            let date = dateFormatter.date(from: date)
            return  dateFormatter.string(from: date!)

        }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "pumpingGraphcell", for: indexPath) as! pumpingGraphcell
            let valueArray = arrayofArrayPumping[indexPath.row] as? [Pumping]
     cell.rightHeightconstraint.constant = 0
     cell.leftHeightconstraint.constant = 0
        var totalLeft1: Double = Double()
        var totalRight1: Double = Double()
     for Dict in valueArray!{
         
 //            for Dict in arrayFeed {
         cell.dateLabel.text  = convertDatetotimeFormater(Dict.pumping_date!)

     cell.leftView.backgroundColor = #colorLiteral(red: 0.3090679646, green: 0.2456188202, blue: 0.7173960805, alpha: 1)
//        totalLeft += Double(valueArray![indexPath.row].pumping_left)
 //        cell.formulaHeightconstrainst.constant = 45
        let myStringToTwoDecimals = String(format:"%.2f", Dict.pumping_left)
        let myStringToTwoDecimals1 = String(format:"%.2f", Dict.pumping_right)

        totalLeft1 += Double(myStringToTwoDecimals)!
        totalRight1 += Double(myStringToTwoDecimals1)!
     cell.rightView.backgroundColor = #colorLiteral(red: 0.3572049737, green: 0.8337110877, blue: 0.9029600024, alpha: 1)
//        totalRight += Double(valueArray![indexPath.row].pumping_right)
 //        cell.FormulaView.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
 //    cell.solidHeightconstraint.constant = 45

 
 }
     
        cell.leftHeightconstraint.constant = CGFloat(totalLeft1) * 3.7
        cell.rightHeightconstraint.constant = CGFloat(totalRight1) * 3.7

            return cell

     
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let layout = collectionViewLayout as! UICollectionViewFlowLayout
        let numberOfItemsPerRow: CGFloat = 1.0; print("")

        layout.minimumLineSpacing = 0
        layout.minimumInteritemSpacing = 0
        return CGSize(width: pumpingGraph.bounds.width/25, height: pumpingGraph.bounds.height)
        

           }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        
        
            return UIEdgeInsets(top: 0.0, left: 0.0, bottom: 0.0, right: 41.0)
        
    }


    
}
