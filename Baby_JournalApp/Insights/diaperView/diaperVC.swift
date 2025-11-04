//
//  diaperVC.swift
//


import UIKit
import Charts


class diaperVC: UIViewController,UITableViewDelegate,UITableViewDataSource,ChartViewDelegate,popUpselectedDelegateProtocol,GraphFilterDelegate {
    
    var ConsistancyArray = ["Watery","Loose", "Firm"]
    @IBOutlet weak var type_Table: UITableView!
    @IBOutlet weak var typeView: UIView!
    @IBOutlet weak var consistencyTable: UITableView!
    @IBOutlet weak var wetBtn: UIButton!
    @IBOutlet weak var wetLabel: UILabel!
    @IBOutlet weak var mixedBtn: UIButton!
    @IBOutlet weak var mixedLabel: UILabel!
    @IBOutlet weak var solidLabel: UILabel!
    @IBOutlet weak var solidBtn: UIButton!
    @IBOutlet weak var weekDrop: UIButton!
    @IBOutlet weak var weekLabel: UILabel!
    @IBOutlet weak var diaperLabel: UILabel!
    @IBOutlet weak var empty_View: UIView!
    @IBOutlet weak var consistancy_View: UIView!
    @IBOutlet weak var diaper_table: UITableView!
    @IBOutlet weak var bottomsheet1: UIView!
    @IBOutlet weak var bottomTable: UITableView!
    @IBOutlet weak var bottomSheet: UIView!
    @IBOutlet weak var backView: UIButton!
    @IBOutlet weak var chartView: BarChartView!
    @IBOutlet weak var bottomBtn: UIButton!
    @IBOutlet weak var table: UITableView!
    @IBOutlet weak var historyLabel: UILabel!
    @IBOutlet weak var historyHeaderView: UIView!
    var isEditDiaperData = false
    var EditIndexPathValue:IndexPath?
    @IBOutlet weak var backChartView: UIView!

    @IBOutlet weak var diaper_collection: UICollectionView!
    var arrayDiaper = [Diaper]()
    var arrayofArrayDiaper = [NSArray]()
    var arrDiaperSectionArray = [String]()
    var TypeArray = ["Soiled","Mixed","Wet"]
    var SolidArray = [Double]()
    var MixedArray = [Double]()
    var WetArray = [Double]()

    var isFromTimeLine = false
    var isEditFromTimeLine = false
    var EditTimeLineDict = [String:Any]()
    var filterOptionsArray = [String]()

    @IBOutlet weak var diaperChangeLabel: UILabel!
    var days: [String] = []
    var teacher = ["MONTH","WEEK","DAY","AWARDS"]
    var monthly = ["JAN","FEB","MAR","APR","MAY","JUNE","JULY","AUG","SEP","OCT","NOV","DEC"]
//    var points = [12.0, 6.0, 4.0, 11.0, 6.0, 8.0, 11.0]
//    var points1 = [9.0, 4.0, 5.0, 8.0, 5.0, 6.0, 8.0]
//    var points2 = [12.0, 6.0, 4.0, 11.0, 6.0, 8.0, 11.0]
    override func viewDidLoad() {
        super.viewDidLoad()
        backChartView.isHidden = false
        historyHeaderView.isHidden = true
        table.isHidden = true
        historyLabel.isHidden = true
        table.tableFooterView = UIView(frame: .zero)

        typeView.isHidden = true
        let nib = UINib(nibName: "historyHeader", bundle: nil)
        table.register(nib, forHeaderFooterViewReuseIdentifier: "historyHeader")
        consistancy_View.isHidden = true
        backView.isHidden = true
        bottomSheet.isHidden = true
        days = ["mon", "tue", "wed", "thu", "fri", "sat", "sun"]
        consistancy_View.isHidden = true

        let legend = chartView.legend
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


        let xaxis = chartView.xAxis
//        xaxis.valueFormatter = axisFormatDelegate
        xaxis.drawGridLinesEnabled = false
        xaxis.labelPosition = .bottom
        xaxis.centerAxisLabelsEnabled = false
        let customFormater = CustomFormatter()
        customFormater.labels = self.arrDiaperSectionArray
        chartView.xAxis.labelFont = UIFont(name: "Inter-Medium", size: 10.0)!
        chartView.xAxis.labelTextColor = #colorLiteral(red: 0.4, green: 0.4, blue: 0.4, alpha: 1)

        chartView.xAxis.valueFormatter = customFormater
//        xaxis.valueFormatter = IndexAxisValueFormatter(values:self.arrDiaperSectionArray)
        xaxis.granularity = 1


        let leftAxisFormatter = NumberFormatter()
        leftAxisFormatter.maximumFractionDigits = 1

        let yaxis = chartView.leftAxis
        yaxis.spaceTop = 0.35
        yaxis.axisMinimum = 0
        yaxis.drawGridLinesEnabled = true
        yaxis.labelFont = UIFont(name: "Inter-Medium", size: 10.0)!
        yaxis.labelTextColor = #colorLiteral(red: 0.4, green: 0.4, blue: 0.4, alpha: 1)

        chartView.rightAxis.enabled = false
        // Do any additional setup after loading the view.
    }
    override func viewWillAppear(_ animated: Bool) {
        
//        diaper_table.reloadData()
        table.reloadData()
        if isFromTimeLine {
            self.showTimeLinePopup()
        }else{
            getDiaperData()
        }
        
    }

    func showTimeLinePopup()  {
        if isEditFromTimeLine {
            setEditLayoutForTimeLine(editDictionary: EditTimeLineDict as NSDictionary)
        }else{
            self.bottomSheet_Action(self)
        }
    }
    
    func setEditLayoutForTimeLine(editDictionary:NSDictionary) {
        bottomTable.reloadData()
        self.isEditDiaperData = true
        self.bottomSheet_Action(self)
        
        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = bottomTable.cellForRow(at: indexPath as IndexPath)! as! diaper_InsightCell1
        feedCell.select_type.text = editDictionary["diaper_type"] as? String

        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let feed_Cell1 = bottomTable.cellForRow(at: indexPath1 as IndexPath)! as! diaper_InsightCell2
        feed_Cell1.loosefld.text = editDictionary["diaper_consistency"] as? String
        
        let colorPath1 = NSIndexPath(row: 2, section: 0)
        let color_Cell1 = bottomTable.cellForRow(at: colorPath1 as IndexPath)! as! diaper_InsightCell3
        
        let color = editDictionary["diaper_color"] as? String
        
        if color == "1" {
            color_Cell1.selectBtn.isSelected = true
            color_Cell1.selectBtn1.isSelected = false
            color_Cell1.selectBtn2.isSelected = false
            color_Cell1.selected4.isSelected = false
            color_Cell1.selected5.isSelected = false
            color_Cell1.selected3.isSelected = false


        }else if color == "2" {
            color_Cell1.selectBtn1.isSelected = true
            color_Cell1.selectBtn2.isSelected = false
            color_Cell1.selectBtn.isSelected = false
            color_Cell1.selected4.isSelected = false
            color_Cell1.selected5.isSelected = false
            color_Cell1.selected3.isSelected = false


        }else if color == "3" {
            color_Cell1.selectBtn2.isSelected = true
            color_Cell1.selectBtn1.isSelected = false
            color_Cell1.selectBtn.isSelected = false
            color_Cell1.selected4.isSelected = false
            color_Cell1.selected5.isSelected = false
            color_Cell1.selected3.isSelected = false


        }
        else if color == "4" {
            color_Cell1.selected3.isSelected = true
            color_Cell1.selectBtn1.isSelected = false
            color_Cell1.selectBtn.isSelected = false
            color_Cell1.selectBtn2.isSelected = false
            color_Cell1.selected4.isSelected = false
            color_Cell1.selected5.isSelected = false



        }
        else if color == "5" {
            color_Cell1.selected4.isSelected = true
            color_Cell1.selectBtn1.isSelected = false
            color_Cell1.selectBtn.isSelected = false
            color_Cell1.selectBtn2.isSelected = false
            color_Cell1.selected5.isSelected = false
            color_Cell1.selected3.isSelected = false



        }
        else if color == "6" {
            color_Cell1.selected5.isSelected = true
            color_Cell1.selectBtn1.isSelected = false
            color_Cell1.selectBtn.isSelected = false
            color_Cell1.selectBtn2.isSelected = false
            color_Cell1.selected4.isSelected = false
            color_Cell1.selected3.isSelected = false



        }


        else {
            print("please select a color")
        }
        

        let indexPath2 = NSIndexPath(row: 3, section: 0)
        let feed_Cell2 = bottomTable.cellForRow(at: indexPath2 as IndexPath)! as! DateCell
        feed_Cell2.datefld.text = editDictionary["diaper_date"] as? String

        let indexPath3 = NSIndexPath(row: 4, section: 0)
        let feed_Cell3 = bottomTable.cellForRow(at: indexPath3 as IndexPath)! as! TimeCell
        feed_Cell3.time_fld.text = editDictionary["diaper_time"] as? String
        
    }
    
    @IBAction func showhideView(_ sender: UIButton) {
        if !sender.isSelected {
            sender.isSelected = true
            historyLabel.isHidden = false
            table.isHidden = false
            historyHeaderView.isHidden = false
            backChartView.isHidden = true
        }else {
            sender.isSelected = false
            historyLabel.isHidden = true
            table.isHidden = true
            historyHeaderView.isHidden = true
            backChartView.isHidden = false 

        }
    }
    @IBAction func cross_Type(_ sender: Any) {
        
        typeView.isHidden = true
        bottomSheet.isHidden = false
        backView.isHidden = false
        self.tabBarController?.tabBar.isHidden = true
    }
    
    @IBAction func save_type(_ sender: Any) {
        
        typeView.isHidden = true
        bottomSheet.isHidden = false
        backView.isHidden = false
        self.tabBarController?.tabBar.isHidden = true

    }
    func didSelectButton(selectedButton: UIButton?)
    {
        NSLog(" \(selectedButton)" )
    }

    @IBAction func addNewTimeTable(_ sender: Any) {
        bottomSheet.isHidden = false
        backView.isHidden = false
        self.tabBarController?.tabBar.isHidden = true

    }
    @IBAction func cross_diaperview(_ sender: Any) {
            backView.isHidden = true
            bottomSheet.isHidden = true
            self.tabBarController?.tabBar.isHidden = false
            
    }
//    func setChart() {
//
//           chartView.noDataText = "You need to provide data for the chart."
//        var dataEntries: [BarChartDataEntry] = []
//        var dataEntries1: [BarChartDataEntry] = []
//        var dataEntries2: [BarChartDataEntry] = []
//
//
//                    for i in 0..<arrDiaperSectionArray.count {
////                        let valueArray = arrayofArrayDiaper[i]
////                        var points = [Double]()
////
////                        for Dict in valueArray {
////                            points.append(10)
////                        }
//                        let dataEntry = BarChartDataEntry(x: Double(i) , y: self.points[i])
//                        dataEntries.append(dataEntry)
//                        let dataEntry1 = BarChartDataEntry(x: Double(i) , y: self.points[i])
//                        dataEntries1.append(dataEntry1)
//                        let dataEntry2 = BarChartDataEntry(x: Double(i) , y: self.points[i])
//                        dataEntries2.append(dataEntry1)
//
//
//                    }
//
//
////                   for i in 0..<arrFeedSectionArray.count {
////                       let dataEntry2 = BarChartDataEntry(x: Double(i) , y: Double(scans[i]), data: "Points1")
////                      dataEntries.append(dataEntry2)
////
////                   }
//
//
//
//
//        let chartDataSet = BarChartDataSet(entries: dataEntries, label: nil)
//        let chartDataSet1 = BarChartDataSet(entries: dataEntries1, label: nil)
//        let chartDataSet2 = BarChartDataSet(entries: dataEntries2, label: nil)
//
//                let dataSets: [BarChartDataSet] = [chartDataSet]
//
//        for i in 0..<arrDiaperSectionArray.count {
//            let valueArray = arrayofArrayDiaper[i]
//
//            var colorArray = [UIColor]()
//
//            for Dict in valueArray as! [Diaper] {
//                if Dict.diaper_type == "Soiled"{
//                    colorArray.append(#colorLiteral(red: 0.2392156863, green: 0.1529411765, blue: 0.6588235294, alpha: 1))
//                }else if Dict.diaper_type == "Mixed"{
//                    colorArray.append(#colorLiteral(red: 0.4941176471, green: 0.4078431373, blue: 0.9333333333, alpha: 1))
//
//                }else if Dict.diaper_type == "Wet"  {
//                    colorArray.append(#colorLiteral(red: 0.5254901961, green: 0.9019607843, blue: 1, alpha: 1))
//                }
//
//                else   { print("error")
//                }
//        }
//
////            print("colorArray-",colorArray)
////                chartDataSet.colors = colorArray
////                colorArray.removeAll()
//
//        }
//                //chartDataSet.colors = ChartColorTemplates.colorful()
//                //let chartData = BarChartData(dataSet: chartDataSet)
//
//                let chartData = BarChartData(dataSets: dataSets)
//
//                let groupSpace = 0.3
//                let barSpace = 0.03
//                let barWidth = groupSpace
//
//
//                let groupCount = self.arrDiaperSectionArray.count
//                let startYear = 0
//
//
//                chartData.barWidth = barWidth;
//                chartView.xAxis.axisMinimum = Double(startYear)
//                let gg = chartData.groupWidth(groupSpace: groupSpace, barSpace: barSpace)
//
//                chartView.xAxis.axisMaximum = Double(startYear) + gg * Double(groupCount)
//
//                chartData.groupBars(fromX: Double(startYear), groupSpace: groupSpace, barSpace: barSpace)
//
//                 chartView.data = chartData
//
////                 chartView.setVisibleXRangeMaximum(15)
//        chartView.animate(xAxisDuration: 1.5, yAxisDuration: 1.5, easingOption: .linear)
//         chartView.xAxis.valueFormatter = IndexAxisValueFormatter(values: self.arrDiaperSectionArray)
//
//    }
    func setChart() {

           chartView.noDataText = "You need to provide data for the chart."
        var dataEntries: [BarChartDataEntry] = []
        var dataEntries1: [BarChartDataEntry] = []
        var dataEntries2: [BarChartDataEntry] = []

        for i in 0..<arrDiaperSectionArray.count where i < 7 {
            let dataEntry = BarChartDataEntry(x: Double(i) , y: self.SolidArray[i])
               dataEntries.append(dataEntry)
            let dataEntry1 = BarChartDataEntry(x: Double(i) , y: self.MixedArray[i])
               dataEntries1.append(dataEntry1)
            let dataEntry2 = BarChartDataEntry(x: Double(i) , y: self.WetArray[i])
               dataEntries2.append(dataEntry2)

        }

        let chartDataSet = BarChartDataSet(entries: dataEntries, label: "Soiled")
        let chartDataSet1 = BarChartDataSet(entries: dataEntries1, label: "Mixed")
        let chartDataSet2 = BarChartDataSet(entries: dataEntries2, label: "Wet")

        chartDataSet.colors = [#colorLiteral(red: 0.2392156863, green: 0.1529411765, blue: 0.6588235294, alpha: 1)]
        chartDataSet1.colors = [#colorLiteral(red: 0.4941176471, green: 0.4078431373, blue: 0.9333333333, alpha: 1)]
        chartDataSet2.colors = [#colorLiteral(red: 0.5254901961, green: 0.9019607843, blue: 1, alpha: 1)]

        let dataSets: [BarChartDataSet] = [chartDataSet,chartDataSet1,chartDataSet2]

        for i in 0..<arrDiaperSectionArray.count where i < 7 {

            let valueArray = arrayofArrayDiaper[i]
//                    print(valueArray, "")
            var colorArray = [NSUIColor]()
            for Dict in valueArray as! [Diaper]{
                //var feedDict = [String:Any]()
                if Dict.diaper_type == "Soiled"{

                    colorArray.append(#colorLiteral(red: 0.2392156863, green: 0.1529411765, blue: 0.6588235294, alpha: 1))

                }else if Dict.diaper_type == "Mixed"{

                     colorArray.append(#colorLiteral(red: 0.4941176471, green: 0.4078431373, blue: 0.9333333333, alpha: 1))
                }
                else {
                    colorArray.append(#colorLiteral(red: 0.5254901961, green: 0.9019607843, blue: 1, alpha: 1))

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

                let chartData = BarChartData(dataSets: dataSets)
        let n = Double(dataSets.count)

        let groupSpace = 2.0 * n
                let barSpace = 0.2 * n
        let barWidth = (1 - (n * barSpace) - groupSpace) / n           // (0.3 + 0.05) * 2 + 0.3 = 1.00 -> interval per "group"


        let groupCount = self.arrDiaperSectionArray.count
                let startYear = 0

        chartData.barWidth = Double(2.0)
                chartView.xAxis.axisMinimum = Double(startYear)
        let gg = chartData.groupWidth( groupSpace: groupSpace, barSpace: barSpace)

                chartView.xAxis.axisMaximum = Double(startYear) + gg * Double(groupCount)
        chartView.setVisibleXRange(minXRange: 10, maxXRange: 10)
        chartView.fitBars = true
        chartView.xAxis.centerAxisLabelsEnabled = true
        chartView.xAxis.labelRotationAngle = -90


                chartData.groupBars(fromX: Double(startYear), groupSpace: groupSpace, barSpace: barSpace)

                chartView.data = chartData
        chartView.xAxis.valueFormatter = IndexAxisValueFormatter(values: self.arrDiaperSectionArray)

                chartView.animate(yAxisDuration: 1.0, easingOption: .easeInOutBounce)

    }


    @IBAction func done_Action(_ sender: Any) {
        backView.isHidden = false
        bottomSheet.isHidden = false
        consistancy_View.isHidden = true
        self.tabBarController?.tabBar.isHidden = true


    }
    @IBAction func cancel_Action(_ sender: Any) {
        backView.isHidden = false
        bottomSheet.isHidden = false
        consistancy_View.isHidden = true
        self.tabBarController?.tabBar.isHidden = true

    }
    @IBAction func save_consistancy(_ sender: Any) {
        backView.isHidden = false
        bottomSheet.isHidden = false
        consistancy_View.isHidden = true
        self.tabBarController?.tabBar.isHidden = true

    }
    @IBAction func save_View(_ sender: Any) {

        
        if isEditDiaperData {

           EditDiaperTable()

        }
        else {
            
           SaveDiaperTable()
            
       }
//        bottomTable.reloadData()

        

    }
    @IBAction func cross(_ sender: Any) {
        if arrayDiaper.count == 0 {
            
            isEditDiaperData = false
            backView.isHidden = true
            bottomSheet.isHidden = true
            self.tabBarController?.tabBar.isHidden = false
            self.empty_View.isHidden = false
            
        }
        else {
            isEditDiaperData = false
            backView.isHidden = true
            bottomSheet.isHidden = true
            self.tabBarController?.tabBar.isHidden = false
            self.empty_View.isHidden = true

        }
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }

    }
    @IBAction func back_action(_ sender: Any) {
        
        self.navigationController?.popViewController(animated : true)

    }
    
    @IBAction func bottomSheet_Action(_ sender: Any) {
        
        if isEditDiaperData {
            diaperChangeLabel.text = "Edit Diaper Change"
        }else{
            diaperChangeLabel.text = "Diaper Change"
            bottomTable.reloadData()
        }
        self.empty_View.isHidden = true
        bottomSheet.isHidden = false
        backView.isHidden = false
        self.tabBarController?.tabBar.isHidden = true
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        
        if tableView == table {
            
            return arrDiaperSectionArray.count
            
        }
        else if tableView == bottomTable {
            
            return 1
        }
        else if tableView == type_Table {
            
           return 1
            
        }
        return 1
        
    }
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if tableView == table {

        let headerCell1 = Bundle.main.loadNibNamed("historyHeader", owner: self, options: nil)?.first as? historyHeader
            headerCell1?.headerDateLabel.text = arrDiaperSectionArray[section]

        return headerCell1
            
     }
        
        
//        else if tableView == table {
//
//          return UITableViewHeaderFooterView()
//        }

        return UITableViewHeaderFooterView()

      }

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        
        if tableView == table {
            return 40
        }
        
        else if tableView == bottomTable {
            return 0
        }
        else if tableView == type_Table {
            return 0
        }

        return CGFloat(Int())
        }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == table {
            
            let array = arrayofArrayDiaper[section]
            return array.count

        }
        else if tableView == bottomTable {
            
           return 5
        }
        else if tableView == consistencyTable {
            return ConsistancyArray.count
        }
        else if tableView == type_Table {
            return TypeArray.count
        }
        
        return 5

    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if tableView == table {
            
            return 40
            
        }
        else if tableView == bottomTable {
            
            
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
                
                return 50
            }

        

}
        else if tableView == consistencyTable {
            return 50
        }
        
        else if tableView == type_Table {
            return 40
        }


        return CGFloat()
        }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        if tableView == table {
            
            let Historyarray = arrayofArrayDiaper[indexPath.section] as? [Diaper]
            buttonAction(diaperid: Historyarray![indexPath.row].diaper_id, indexPath: indexPath)
            


        }
        
        else if tableView == consistencyTable {
                   
               let cell1 = bottomTable.cellForRow(at: NSIndexPath(row: 1, section: 0) as IndexPath) as! diaper_InsightCell2
                  cell1.loosefld.text = ConsistancyArray[indexPath.row]
                  print("select event-",cell1.loosefld.text!)
                }
        else if tableView == type_Table {
            
        let cell1 = bottomTable.cellForRow(at: NSIndexPath(row: 0, section: 0) as IndexPath) as! diaper_InsightCell1
           cell1.select_type.text = TypeArray[indexPath.row]
           print("select event-",cell1.select_type.text!)
        }
                

        
        }
    
    func SaveDiaperTable() {
        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = bottomTable.cellForRow(at: indexPath as IndexPath)! as! diaper_InsightCell1
        guard let FeedingType = feedCell.select_type.text, FeedingType.trimmingCharacters(in: .whitespaces).count > 0  else {
            
            self.showSnackBarAlert(messageStr: "Please enter type")
            return
        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let feed_Cell1 = bottomTable.cellForRow(at: indexPath1 as IndexPath)! as! diaper_InsightCell2
                
        guard let FeedingType1 = feed_Cell1.loosefld.text, FeedingType1.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter consistency")
            return
        }
        
        let colorPath1 = NSIndexPath(row: 2, section: 0)
        let color_Cell1 = bottomTable.cellForRow(at: colorPath1 as IndexPath)! as! diaper_InsightCell3
        
        var diaper_color = ""
        if color_Cell1.selectBtn.isSelected {
            diaper_color = "1"
        } else if color_Cell1.selectBtn1.isSelected {
            diaper_color = "2"
        }else if color_Cell1.selectBtn2.isSelected {
            diaper_color = "3"
        }else if color_Cell1.selected3.isSelected {
            diaper_color = "4"
        }else if color_Cell1.selected4.isSelected {
            diaper_color = "5"
        }else if color_Cell1.selected5.isSelected {
            diaper_color = "6"
        }
        else{
            self.showSnackBarAlert(messageStr: "Please select consistency color")
            return
        }
        
        let indexPath2 = NSIndexPath(row: 3, section: 0)
        let feed_Cell2 = bottomTable.cellForRow(at: indexPath2 as IndexPath)! as! DateCell
        guard let FeedingType2 = feed_Cell2.datefld.text, FeedingType2.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter date")
            return
        }
        let indexPath3 = NSIndexPath(row: 4, section: 0)
        let feed_Cell3 = bottomTable.cellForRow(at: indexPath3 as IndexPath)! as! TimeCell
        guard let FeedingType3 = feed_Cell3.time_fld.text, FeedingType3.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter time")
            return
        }
                    backView.isHidden = true
                    bottomSheet.isHidden = true
                    self.tabBarController?.tabBar.isHidden = false

        let DiaperModel = DiaperViewModel()
        DiaperModel.diaper_type = FeedingType
        DiaperModel.diaper_consistency = FeedingType1
        DiaperModel.diaper_date = FeedingType2
        DiaperModel.diaper_time = FeedingType3
        DiaperModel.diaper_color = diaper_color
        
        DiaperModel.baby_id = _APP_MANAGER.selectedBabyid
        DiaperModel.diaper_id = Int64(Date().timeIntervalSince1970)
        DiaperModel.saveDiaperData()
        self.showSnackBarAlert(messageStr: "DIAPER LOGGED SUCCESSFULLY")

       getDiaperData()
        // SaveFeedingTable()
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }
    }
    @objc func buttonAction1() {
        
        backView.isHidden = false
        bottomSheet.isHidden = true
        consistancy_View.isHidden = false
        
        self.tabBarController?.tabBar.isHidden = true
    }
    
    func EditDiaperTable() {
        
        
        
        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = bottomTable.cellForRow(at: indexPath as IndexPath)! as! diaper_InsightCell1
        guard let FeedingType = feedCell.select_type.text, FeedingType.trimmingCharacters(in: .whitespaces).count > 0  else {
            
            self.showSnackBarAlert(messageStr: "Please enter type")
            return
        }
        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let feed_Cell1 = bottomTable.cellForRow(at: indexPath1 as IndexPath)! as! diaper_InsightCell2
        guard let FeedingType1 = feed_Cell1.loosefld.text, FeedingType1.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter source")
            return
        }
        
        let colorPath1 = NSIndexPath(row: 2, section: 0)
        let color_Cell1 = bottomTable.cellForRow(at: colorPath1 as IndexPath)! as! diaper_InsightCell3
        
        var diaper_color = ""
        if color_Cell1.selectBtn.isSelected {
            diaper_color = "1"
        } else if color_Cell1.selectBtn1.isSelected {
            diaper_color = "2"
        }else if color_Cell1.selectBtn2.isSelected {
            diaper_color = "3"
        }else if color_Cell1.selected3.isSelected {
            diaper_color = "4"
        }else if color_Cell1.selected4.isSelected {
            diaper_color = "5"
        }else if color_Cell1.selected5.isSelected {
            diaper_color = "6"
        }
        else{
            self.showSnackBarAlert(messageStr: "Please select consistency color")
            return
        }
        
        let indexPath2 = NSIndexPath(row: 3, section: 0)
        let feed_Cell2 = bottomTable.cellForRow(at: indexPath2 as IndexPath)! as! DateCell
        guard let FeedingType2 = feed_Cell2.datefld.text, FeedingType2.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter date")
            return
        }
        let indexPath3 = NSIndexPath(row: 4, section: 0)
        let feed_Cell3 = bottomTable.cellForRow(at: indexPath3 as IndexPath)! as! TimeCell
        guard let FeedingType3 = feed_Cell3.time_fld.text, FeedingType3.trimmingCharacters(in: .whitespaces).count > 0  else {
            self.showSnackBarAlert(messageStr: "Please enter feeding time")
            return
        }
                    backView.isHidden = true
        bottomSheet.isHidden = true
                    self.tabBarController?.tabBar.isHidden = false

        let FeedModel = DiaperViewModel()
        FeedModel.diaper_type = FeedingType
        FeedModel.diaper_consistency = FeedingType1
        FeedModel.diaper_date = FeedingType2
        FeedModel.diaper_time = FeedingType3
        FeedModel.diaper_color = diaper_color
        
        if isEditFromTimeLine {
            let babyid = EditTimeLineDict["baby_id"] as? Int64
            let diaper_id = EditTimeLineDict["diaper_id"] as? Int64
            print(babyid!,diaper_id!)
            FeedModel.baby_id = babyid
            FeedModel.diaper_id = diaper_id
        }else{
            let array = arrayofArrayDiaper[EditIndexPathValue!.section] as? [Diaper]
            let EditDataDict = array![EditIndexPathValue!.row]
            
            FeedModel.baby_id = EditDataDict.baby_id
            FeedModel.diaper_id = EditDataDict.diaper_id
        }
        
        FeedModel.editDiaperInfo()
        self.showSnackBarAlert(messageStr: "Data updated successfully")
        isEditDiaperData = false
        
        getDiaperData()
        
        if isFromTimeLine {
            self.dismiss(animated: true, completion: nil)
        }

    }


    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if tableView == bottomTable {
            if indexPath.row == 0 {
                let cell =  tableView.dequeueReusableCell(withIdentifier: "diaper_InsightCell1", for: indexPath) as! diaper_InsightCell1
                cell.select_type.text = ""
                cell.select_type.isUserInteractionEnabled = false
                cell.drop_Btn.addTarget(self, action: #selector(TypeView), for: .touchUpInside)

                return cell
            }
            else if indexPath.row == 1 {
                let cell =  tableView.dequeueReusableCell(withIdentifier: "diaper_InsightCell2", for: indexPath) as! diaper_InsightCell2
                cell.loosefld.text = ""
                cell.loosefld.isUserInteractionEnabled = false
                let cell9 = tableView.dequeueReusableCell(withIdentifier: "consistency_Cell")
                cell.looseBtn.addTarget(self, action: #selector(buttonAction1), for: .touchUpInside)

                return cell

            }
            else if indexPath.row == 2 {
                let cell =  tableView.dequeueReusableCell(withIdentifier: "diaper_InsightCell3", for: indexPath) as! diaper_InsightCell3
            
                cell.selectBtn.isSelected = false
                cell.selectBtn1.isSelected = false
                cell.selectBtn2.isSelected = false
                cell.selected3.isSelected = false
                cell.selected4.isSelected = false
                cell.selected5.isSelected = false

                return cell

            }
            else if indexPath.row == 3 {
                let cell =  tableView.dequeueReusableCell(withIdentifier: "DateCell", for: indexPath) as! DateCell
                let formatter = DateFormatter()
                formatter.dateStyle = .medium
                formatter.timeStyle = .none
                formatter.dateFormat = "MMMM dd, yyyy"
                cell.datefld.text = formatter.string(from: NSDate() as Date)
                //cell.datefld.text = ""
                return cell

            }
            else if indexPath.row == 4 {
                let cell =  tableView.dequeueReusableCell(withIdentifier: "TimeCell", for: indexPath) as! TimeCell
                let Timeformatter = DateFormatter()
                Timeformatter.dateFormat = "hh:mm a"
                cell.time_fld.text = Timeformatter.string(from: NSDate() as Date)
                //cell.time_fld.text = ""
                return cell

            }

        }
        else if tableView == diaper_table {
            if indexPath.row == 0 {
                let cell9 = tableView.dequeueReusableCell(withIdentifier: "diaper_cell1", for: indexPath) as! diaper_cell1
                
                return cell9

            }
            else if indexPath.row == 1 {
                let cell9 = tableView.dequeueReusableCell(withIdentifier: "diaper_cell2", for: indexPath) as! diaper_cell2
                     return cell9

            }
            else if indexPath.row == 2 {
                let cell9 = tableView.dequeueReusableCell(withIdentifier: "diaper_cell3", for: indexPath) as! diaper_cell3
                
                
                return cell9

            }
            else if indexPath.row == 3 {
                let cell9 = tableView.dequeueReusableCell(withIdentifier: "diaper_cell4", for: indexPath) as! diaper_cell4
                
                return cell9

            }
            else if indexPath.row == 4 {
                let cell9 = tableView.dequeueReusableCell(withIdentifier: "diaper_cell5", for: indexPath) as! diaper_cell5
                
                return cell9

            }
            
        }

        else if tableView == table {
            let cell = tableView.dequeueReusableCell(withIdentifier: "diaper_InsightCell", for: indexPath) as! diaper_InsightCell
            let array = arrayofArrayDiaper[indexPath.section] as? [Diaper]
            cell.typeLabel.text = array![indexPath.row].diaper_type
            cell.consistencyfld.text = array![indexPath.row].diaper_consistency
            cell.timeLabel.text = array![indexPath.row].diaper_time

            let color = array![indexPath.row].diaper_color
            
            if color == "1" {
                cell.colorBtn.backgroundColor = #colorLiteral(red: 0.9568627451, green: 0.9411764706, blue: 0.8784313725, alpha: 1)
            }else if color == "2" {
                cell.colorBtn.backgroundColor = #colorLiteral(red: 0.6901960784, green: 0.3176470588, blue: 0.1019607843, alpha: 1)
            }else if color == "3"{
                cell.colorBtn.backgroundColor = #colorLiteral(red: 0.3333333433, green: 0.3333333433, blue: 0.3333333433, alpha: 1)

            }else if color == "4"{
            cell.colorBtn.backgroundColor = #colorLiteral(red: 0.8274509804, green: 0.7098039216, blue: 0.2549019608, alpha: 1)

        }else if color == "5"{
            cell.colorBtn.backgroundColor = #colorLiteral(red: 0.8862745098, green: 0.9333333333, blue: 0.2470588235, alpha: 1)

        }else if color == "6"{
            cell.colorBtn.backgroundColor = #colorLiteral(red: 0, green: 0.5603182912, blue: 0, alpha: 1)

        }

            else {
                print("please select color")
            }
//            cell.editDeleteBtn.addTarget(self, action: #selector(buttonAction), for: .touchUpInside)

           return cell

        }
        
        else if tableView == consistencyTable {
           let cell9 = tableView.dequeueReusableCell(withIdentifier: "consistency_Cell", for: indexPath) as? consistency_Cell
            cell9?.consistancy_Label.text = ConsistancyArray[indexPath.row]
           return cell9!
       }
        else if tableView == type_Table {
            let cell9 = tableView.dequeueReusableCell(withIdentifier: "type_Cell", for: indexPath) as? type_Cell
            cell9?.type_Label.text = TypeArray[indexPath.row]
            return cell9!

        }


     return UITableViewCell()

    }
    
    @objc func TypeView () {
        
        bottomSheet.isHidden = true
        backView.isHidden = false
        typeView.isHidden = false
    }

    func getDiaperData() {
        
        self.arrayDiaper = DatabaseHelper.shareInstance.getDiaperData()
        arrDiaperSectionArray.removeAll()
        arrayofArrayDiaper.removeAll()
        self.MixedArray.removeAll()
        self.SolidArray.removeAll()
        self.WetArray.removeAll()

        if arrayDiaper.count == 0 {
            print("error")
            self.empty_View.isHidden = false
        }
        else{
            self.empty_View.isHidden = true
            let DiaperDataDictionary = Dictionary(grouping: arrayDiaper, by: { $0.diaper_date! })
            for (key, value) in DiaperDataDictionary {
                print("\(key) -> \(value)")
                arrDiaperSectionArray.append(key)
//                arrayofArrayDiaper.append(value as NSArray)
            }
                filterOptionsArray = arrDiaperSectionArray
                let array:[String] = arrDiaperSectionArray
                self.arrDiaperSectionArray = array.sorted(by:{ (firstItem, secondItem) -> Bool in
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
                
                for dateStr in arrDiaperSectionArray {
                    var array = [Diaper]()
                    var totalMixed: Double = Double()
                    var totalSolid: Double = Double()
                    var totalWet: Double = Double()

                    for Dict in arrayDiaper {
                        if Dict.diaper_date == dateStr {
                        array.append(Dict)
                            
                            if Dict.diaper_type! == "Soiled" {
                                totalSolid += 10.0                            }
                            else if Dict.diaper_type! == "Mixed" {
                                totalMixed += 10.0
                                 }
                            else {
                                totalWet += 10.0
                                
                            }


                        }
                    }
                    arrayofArrayDiaper.append(array as NSArray)
                    SolidArray.append(totalSolid)
                    MixedArray.append(totalMixed)
                    WetArray.append(totalWet)


            }

        }
        diaper_collection.reloadData()
        table.reloadData()
//        setChart()
       }

    
    @objc func saveAction(){
        
        consistancy_View.isHidden = true
        backView.isHidden = false
        bottomSheet.isHidden = false
    }
    
    @objc func action() {
        consistancy_View.isHidden = false
                let popOverVC = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "PopupSheetVC") as! PopupSheetVC
                self.addChild(popOverVC)
                popOverVC.view.frame = self.view.frame
                self.consistancy_View.addSubview(popOverVC.view)
                popOverVC.didMove(toParent: self)
        popOverVC.delegate = self
        
        popOverVC.headerLabel.text = "Consistency"
        
        backView.isHidden = false
        bottomSheet.isHidden = true
    }
    func sendDataToFirstViewController(selectedData: String) {
        consistancy_View.isHidden = true
        bottomSheet_Action(self)
        print(selectedData)
        
    }
    
    @objc func buttonAction (diaperid:Int64, indexPath:IndexPath) {
        let optionMenu = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)

        let saveAction = UIAlertAction(title: "Delete", style: .default, handler:
                                        
        {
            (alert: UIAlertAction!) -> Void in
            let alertmessage = UIAlertController(title: nil, message: "Are you sure you want to delete this event?", preferredStyle: .alert)
            alertmessage.addAction(UIAlertAction(title: "Cancel", style: .default, handler: nil))
            alertmessage.addAction(UIAlertAction(title: "Delete", style: .default, handler: { (alert: UIAlertAction!) -> Void in
                
                print("Delete data")

            let DiaperModel = DiaperViewModel()
            DiaperModel.diaper_id = diaperid
            
            DiaperModel.deleteDiaperInfo()
            self.showSnackBarAlert(messageStr: "DATA DELETED SUCCESSFULLY")
            self.getDiaperData()
        }))

            self.present(alertmessage, animated: true, completion: nil)
            print("Delete")
            

        })
        saveAction.setValue(UIColor.systemPink, forKey: "titleTextColor")

        let deleteAction = UIAlertAction(title: "Edit", style: .default, handler:
        {
            (alert: UIAlertAction!) -> Void in
            print("Edit")
            
//            self.tabBarController?.tabBar.isHidden = false
            self.isEditDiaperData = true
            self.bottomSheet_Action(self)
            self.setEditDiaperLayout(indexPath: indexPath)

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
    
    func setEditDiaperLayout(indexPath: IndexPath)  {

        EditIndexPathValue = indexPath
        let array = arrayofArrayDiaper[indexPath.section] as? [Diaper]
        let EditDataDict = array![indexPath.row]

        let indexPath = NSIndexPath(row: 0, section: 0)
        let feedCell = bottomTable.cellForRow(at: indexPath as IndexPath)! as! diaper_InsightCell1
        feedCell.select_type.text = EditDataDict.diaper_type

        let indexPath1 = NSIndexPath(row: 1, section: 0)
        let feed_Cell1 = bottomTable.cellForRow(at: indexPath1 as IndexPath)! as! diaper_InsightCell2
        feed_Cell1.loosefld.text = EditDataDict.diaper_consistency
        
        let colorPath1 = NSIndexPath(row: 2, section: 0)
        let color_Cell1 = bottomTable.cellForRow(at: colorPath1 as IndexPath)! as! diaper_InsightCell3
        
        let color = EditDataDict.diaper_color
        
        if color == "1" {
            color_Cell1.selectBtn.isSelected = true
            color_Cell1.selectBtn1.isSelected = false
            color_Cell1.selectBtn2.isSelected = false
            color_Cell1.selected4.isSelected = false
            color_Cell1.selected5.isSelected = false
            color_Cell1.selected3.isSelected = false


        }else if color == "2" {
            color_Cell1.selectBtn1.isSelected = true
            color_Cell1.selectBtn2.isSelected = false
            color_Cell1.selectBtn.isSelected = false
            color_Cell1.selected4.isSelected = false
            color_Cell1.selected5.isSelected = false
            color_Cell1.selected3.isSelected = false


        }else if color == "3" {
            color_Cell1.selectBtn2.isSelected = true
            color_Cell1.selectBtn1.isSelected = false
            color_Cell1.selectBtn.isSelected = false
            color_Cell1.selected4.isSelected = false
            color_Cell1.selected5.isSelected = false
            color_Cell1.selected3.isSelected = false


        }
        else if color == "4" {
            color_Cell1.selected3.isSelected = true
            color_Cell1.selectBtn1.isSelected = false
            color_Cell1.selectBtn.isSelected = false
            color_Cell1.selectBtn2.isSelected = false
            color_Cell1.selected4.isSelected = false
            color_Cell1.selected5.isSelected = false



        }
        else if color == "5" {
            color_Cell1.selected4.isSelected = true
            color_Cell1.selectBtn1.isSelected = false
            color_Cell1.selectBtn.isSelected = false
            color_Cell1.selectBtn2.isSelected = false
            color_Cell1.selected5.isSelected = false
            color_Cell1.selected3.isSelected = false



        }
        else if color == "6" {
            color_Cell1.selected5.isSelected = true
            color_Cell1.selectBtn1.isSelected = false
            color_Cell1.selectBtn.isSelected = false
            color_Cell1.selectBtn2.isSelected = false
            color_Cell1.selected4.isSelected = false
            color_Cell1.selected3.isSelected = false



        }


        else {
            print("please select a color")
        }
        

        let indexPath2 = NSIndexPath(row: 3, section: 0)
        let feed_Cell2 = bottomTable.cellForRow(at: indexPath2 as IndexPath)! as! DateCell
        feed_Cell2.datefld.text = EditDataDict.diaper_date

        let indexPath3 = NSIndexPath(row: 4, section: 0)
        let feed_Cell3 = bottomTable.cellForRow(at: indexPath3 as IndexPath)! as! TimeCell
        feed_Cell3.time_fld.text = EditDataDict.diaper_time

    }
    

    @IBAction func save_Action(_ sender: Any) {
        
        if isEditDiaperData {

           EditDiaperTable()

        }
        else {
            
           SaveDiaperTable()
            
       }
            bottomSheet.isHidden = false
            backView.isHidden = false
    }
    
    func filterDiaperData(monthYear:String) {
        self.arrayDiaper.removeAll()
        
        //self.arrayDiaper = DatabaseHelper.shareInstance.getDiaperData()
        let filterArray = DatabaseHelper.shareInstance.getDiaperData()
        let monthYearArray = monthYear.split(separator: ",")
        let monthStr = "\(monthYearArray[0])"
        let yearStr = "\(monthYearArray[1])"
        for item in filterArray {
            let sleepDate = item.diaper_date
            if sleepDate!.contains(monthStr) && sleepDate!.contains(yearStr) {
                self.arrayDiaper.append(item)
            }
        }
        
        
        arrDiaperSectionArray.removeAll()
        arrayofArrayDiaper.removeAll()
        self.MixedArray.removeAll()
        self.SolidArray.removeAll()
        self.WetArray.removeAll()

        if arrayDiaper.count == 0 {
            print("error")
            self.empty_View.isHidden = false
        }
        else{
            self.empty_View.isHidden = true
            let DiaperDataDictionary = Dictionary(grouping: arrayDiaper, by: { $0.diaper_date! })
            for (key, value) in DiaperDataDictionary {
                print("\(key) -> \(value)")
                arrDiaperSectionArray.append(key)
//                arrayofArrayDiaper.append(value as NSArray)
            }
                let array:[String] = arrDiaperSectionArray
                self.arrDiaperSectionArray = array.sorted(by:{ (firstItem, secondItem) -> Bool in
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
                
                for dateStr in arrDiaperSectionArray {
                    var array = [Diaper]()
                    var totalMixed: Double = Double()
                    var totalSolid: Double = Double()
                    var totalWet: Double = Double()

                    for Dict in arrayDiaper {
                        if Dict.diaper_date == dateStr {
                        array.append(Dict)
                            
                            if Dict.diaper_type! == "Soiled" {
                                totalSolid += 10.0                            }
                            else if Dict.diaper_type! == "Mixed" {
                                totalMixed += 10.0
                                 }
                            else {
                                totalWet += 10.0
                                
                            }


                        }
                    }
                    arrayofArrayDiaper.append(array as NSArray)
                    SolidArray.append(totalSolid)
                    MixedArray.append(totalMixed)
                    WetArray.append(totalWet)


            }

        }
        diaper_collection.reloadData()
        table.reloadData()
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
            getDiaperData()
        }else{
            filterDiaperData(monthYear: month)
        }
        
    }

    
}
//extension BarChartView {
//
//    func setBarChartData1(xValues: [String], yValues1: [Double], yValues2 : [Double], yValues3 : [Double]) {
//
//        var dataEntries1: [BarChartDataEntry] = []
//        for i in 0..<yValues1.count {
//            let dataEntry = BarChartDataEntry(x: Double(i), yValues:  [yValues1[i], yValues2[i], yValues3[i]], data: "Solid")
//            let dataEntry1 = BarChartDataEntry(x: Double(i), yValues:  [yValues1[i], yValues2[i], yValues3[i]], data: "Mixed")
//            let dataEntry2 = BarChartDataEntry(x: Double(i), yValues:  [yValues1[i], yValues2[i], yValues3[i]], data: "wet")
//
//            dataEntries1.append(dataEntry1)
//            dataEntries1.append(dataEntry)
//            dataEntries1.append(dataEntry2)
//        }
//        let groupSpace = 0.3
//        let barSpace = 0.05
//        let barWidth = 0.2
//        // (0.3 + 0.05) * 2 + 0.3 = 1.00 -> interval per "group"
//
//
//        var startYear = 0.0
//        //chartData.groupWidth(groupSpace: groupSpace, barSpace: barSpace)
//
//        let chartDataSet1 = BarChartDataSet(entries: dataEntries1, label: "Formula")
//        chartDataSet1.barBorderColor = .red
//        chartDataSet1.stackLabels = ["Solids","Mixed","Wet"]
//        let COLOR_SET : [UIColor]!
//        COLOR_SET = [#colorLiteral(red: 0.2392156863, green: 0.1529411765, blue: 0.6588235294, alpha: 1),#colorLiteral(red: 0.4941176471, green: 0.4078431373, blue: 0.9333333333, alpha: 1),#colorLiteral(red: 0.5254901961, green: 0.9019607843, blue: 1, alpha: 1)]
//
//        chartDataSet1.setColors(COLOR_SET, alpha: 1.0)
//
//        let chartData = BarChartData(dataSets: [chartDataSet1])
////        chartData.groupBars(fromX: 0, groupSpace: 0, barSpace: 32)
//        chartData.groupBars(fromX: Double(startYear), groupSpace: groupSpace, barSpace: barSpace)
//
////        let chartFormatter = BarChartFormatter(labels: xValues)
//        let xAxis = XAxis()
////        xAxis.valueFormatter = chartFormatter
//        self.xAxis.valueFormatter = xAxis.valueFormatter
//        self.data = chartData
//
//        chartData.barWidth = Double(0.40)
//
//    }
//}

extension diaperVC: UICollectionViewDelegate, UICollectionViewDataSource {
    
//    func numberOfSections(in collectionView: UICollectionView) -> Int {
//       if arrDiaperSectionArray.count > 7 {
//           return 7
//       }
//       return arrDiaperSectionArray.count
//    }
   func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
           
    if arrDiaperSectionArray.count > 7 {
        return 7
    }
    return arrDiaperSectionArray.count

   }
    func convertDatetotimeFormater(_ date: String) -> String
        {
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "MMM dd, yyyy"
            let date = dateFormatter.date(from: date)
            return  dateFormatter.string(from: date!)

        }

   func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
    let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "diaperChartcell1", for: indexPath) as! diaperChartcell1
        let valueArray = arrayofArrayDiaper[indexPath.row] as? [Diaper]
 cell.soiledHeightconstraint.constant = 0
 cell.wetHeightconstraint.constant = 0
    cell.mixedHeightconstraint.constant = 0
    var totalMixed: Double = Double()
    var totalSolid: Double = Double()
    var totalWet: Double = Double()
 for Dict in valueArray!{
     
//            for Dict in arrayFeed {
    cell.dateLabel.text  = convertDatetotimeFormater(Dict.diaper_date!)

        if Dict.diaper_type == "Soiled"  {
         cell.soiledView.backgroundColor = #colorLiteral(red: 0.3090679646, green: 0.2456188202, blue: 0.7173960805, alpha: 1)
           totalSolid += 23.0
//        cell.formulaHeightconstrainst.constant = 45
    }
        else if Dict.diaper_type == "Mixed" {
         cell.mixedView.backgroundColor = #colorLiteral(red: 0.5694843531, green: 0.5094774365, blue: 0.9477697015, alpha: 1)
         totalMixed += 23.0
//        cell.FormulaView.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
//    cell.solidHeightconstraint.constant = 45

      }
        else if Dict.diaper_type == "Wet" {
          cell.wetView.backgroundColor = #colorLiteral(red: 0.5254901961, green: 0.9019607843, blue: 1, alpha: 1)
           totalWet += 23.0
////        cell.FormulaView.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
////    cell.solidHeightconstraint.constant = 45
//
       }

}
 
 cell.soiledHeightconstraint.constant = CGFloat(totalSolid)
 cell.mixedHeightconstraint.constant = CGFloat(totalMixed)
    cell.wetHeightconstraint.constant = CGFloat(totalWet)
        return cell

 


   }
   func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
       let layout = collectionViewLayout as! UICollectionViewFlowLayout
       let numberOfItemsPerRow: CGFloat = 1.0; print("")

       layout.minimumLineSpacing = 0
       layout.minimumInteritemSpacing = 0
       return CGSize(width: diaper_collection.bounds.width/25, height: diaper_collection.bounds.height)
       

          }

   func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
       
       
           return UIEdgeInsets(top: 0.0, left: 0.0, bottom: 0.0, right: 41.0)
       
   }


    
}
   

