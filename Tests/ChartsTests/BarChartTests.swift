@testable import DGCharts
import SnapshotTesting
import XCTest

class BarChartTests: XCTestCase {
    private lazy var icon = UIImage(named: "icon", in: Bundle(for: classForCoder), compatibleWith: nil)!

    override func setUp() {
        super.setUp()
    }

    override func tearDown() {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
        super.tearDown()
    }

    // MARK: Prepare

    func setupCustomValuesDataEntries(values: [Double]) -> [ChartDataEntry] {
        var entries: [ChartDataEntry] = Array()
        for (i, value) in values.enumerated() {
            entries.append(BarChartDataEntry(x: Double(i), y: value, icon: icon))
        }
        return entries
    }

    func setupDefaultValuesDataEntries() -> [ChartDataEntry] {
        let values: [Double] = [8, 104, -81, 93, 52, -44, 97, 101, -75, 28,
                                -76, 25, 20, -13, 52, 44, -57, 23, 45, -91,
                                99, 14, -84, 48, 40, -71, 106, 41, -45, 61]
        return setupCustomValuesDataEntries(values: values)
    }

    func setupPositiveValuesDataEntries() -> [ChartDataEntry] {
        let values: [Double] = [8, 104, 81, 93, 52, 44, 97, 101, 75, 28,
                                76, 25, 20, 13, 52, 44, 57, 23, 45, 91,
                                99, 14, 84, 48, 40, 71, 106, 41, 45, 61]
        return setupCustomValuesDataEntries(values: values)
    }

    func setupNegativeValuesDataEntries() -> [ChartDataEntry] {
        let values: [Double] = [-8, -104, -81, -93, -52, -44, -97, -101, -75, -28,
                                -76, -25, -20, -13, -52, -44, -57, -23, -45, -91,
                                -99, -14, -84, -48, -40, -71, -106, -41, -45, -61]
        return setupCustomValuesDataEntries(values: values)
    }

    func setupZeroValuesDataEntries() -> [ChartDataEntry] {
        let values = [Double](repeating: 0.0, count: 30)
        return setupCustomValuesDataEntries(values: values)
    }

    func setupStackedValuesDataEntries() -> [ChartDataEntry] {
        var entries: [ChartDataEntry] = Array()
        entries.append(BarChartDataEntry(x: 0, yValues: [28, 50, 60, 30, 42], icon: icon))
        entries.append(BarChartDataEntry(x: 1, yValues: [-20, -36, -52, -40, -15], icon: icon))
        entries.append(BarChartDataEntry(x: 2, yValues: [10, 30, 40, 90, 72], icon: icon))
        entries.append(BarChartDataEntry(x: 3, yValues: [-40, -50, -30, -60, -20], icon: icon))
        entries.append(BarChartDataEntry(x: 4, yValues: [10, 40, 60, 45, 62], icon: icon))
        return entries
    }

    func setupDefaultStackedDataSet(chartDataEntries: [ChartDataEntry]) -> BarChartDataSet {
        let dataSet = BarChartDataSet(entries: chartDataEntries, label: "Stacked bar chart unit test data")
        dataSet.drawIconsEnabled = false
        dataSet.iconsOffset = CGPoint(x: 0, y: -10.0)
        dataSet.colors = Array(arrayLiteral: NSUIColor(red: 46 / 255.0, green: 204 / 255.0, blue: 113 / 255.0, alpha: 1.0),
                               NSUIColor(red: 241 / 255.0, green: 196 / 255.0, blue: 15 / 255.0, alpha: 1.0),
                               NSUIColor(red: 231 / 255.0, green: 76 / 255.0, blue: 60 / 255.0, alpha: 1.0),
                               NSUIColor(red: 52 / 255.0, green: 152 / 255.0, blue: 219 / 255.0, alpha: 1.0))
        return dataSet
    }

    func setupDefaultDataSet(chartDataEntries: [ChartDataEntry]) -> BarChartDataSet {
        let dataSet = BarChartDataSet(entries: chartDataEntries, label: "Bar chart unit test data")
        dataSet.drawIconsEnabled = false
        dataSet.iconsOffset = CGPoint(x: 0, y: -10.0)
        return dataSet
    }

    func setupDefaultChart(dataSets: [BarChartDataSet]) -> BarChartView {
        let data = BarChartData(dataSets: dataSets)
        data.barWidth = 0.85

        let chart = BarChartView(frame: CGRect(x: 0, y: 0, width: 480, height: 350))
        chart.backgroundColor = NSUIColor.clear
        chart.data = data
        return chart
    }

    // MARK: Start Test

    func testDefaultValues() {
        let dataEntries = setupDefaultValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        assertChartSnapshot(matching: chart)
    }

    func testDefaultBarDataSetLabels() {
        let dataEntries = setupDefaultValuesDataEntries()
        let dataSet = BarChartDataSet(entries: dataEntries)
        dataSet.drawIconsEnabled = false
        let chart = setupDefaultChart(dataSets: [dataSet])
        assertChartSnapshot(matching: chart)
    }

    func testZeroValues() {
        let dataEntries = setupZeroValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        assertChartSnapshot(matching: chart)
    }

    func testPositiveValues() {
        let dataEntries = setupPositiveValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        assertChartSnapshot(matching: chart)
    }

    func testPositiveValuesWithCustomAxisMaximum() {
        let dataEntries = setupPositiveValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.leftAxis.axisMaximum = 50
        chart.clipValuesToContentEnabled = true
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testPositiveValuesWithCustomAxisMaximum2() {
        let dataEntries = setupPositiveValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.leftAxis.axisMaximum = -10
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testPositiveValuesWithCustomAxisMinimum() {
        let dataEntries = setupPositiveValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.leftAxis.axisMinimum = 50
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testPositiveValuesWithCustomAxisMinimum2() {
        let dataEntries = setupPositiveValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.leftAxis.axisMinimum = 110
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testPositiveValuesWithCustomAxisMaximumAndCustomAxisMaximum() {
        let dataEntries = setupPositiveValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        // If min is greater than max, then min and max will be exchanged.
        chart.leftAxis.axisMaximum = 200
        chart.leftAxis.axisMinimum = -10
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testNegativeValues() {
        let dataEntries = setupNegativeValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        assertChartSnapshot(matching: chart)
    }

    func testNegativeValuesWithCustomAxisMaximum() {
        let dataEntries = setupNegativeValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.leftAxis.axisMaximum = 10
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testNegativeValuesWithCustomAxisMaximum2() {
        let dataEntries = setupNegativeValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.leftAxis.axisMaximum = -150
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testNegativeValuesWithCustomAxisMinimum() {
        let dataEntries = setupNegativeValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.leftAxis.axisMinimum = -200
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testNegativeValuesWithCustomAxisMinimum2() {
        let dataEntries = setupNegativeValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.leftAxis.axisMinimum = 10
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testNegativeValuesWithCustomAxisMaximumAndCustomAxisMaximum() {
        let dataEntries = setupNegativeValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        // If min is greater than max, then min and max will be exchanged.
        chart.leftAxis.axisMaximum = 10
        chart.leftAxis.axisMinimum = -200
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testHidesValues() {
        let dataEntries = setupDefaultValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        dataSet.drawValuesEnabled = false
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testNotDrawValueAboveBars() {
        let dataEntries = setupDefaultValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.drawValueAboveBarEnabled = false
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testStackedDrawValues() {
        let dataEntries = setupStackedValuesDataEntries()
        let dataSet = setupDefaultStackedDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testStackedNotDrawValues() {
        let dataEntries = setupStackedValuesDataEntries()
        let dataSet = setupDefaultStackedDataSet(chartDataEntries: dataEntries)
        dataSet.drawValuesEnabled = false
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testStackedNotDrawValuesAboveBars() {
        let dataEntries = setupStackedValuesDataEntries()
        let dataSet = setupDefaultStackedDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.drawValueAboveBarEnabled = false
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testHideLeftAxis() {
        let dataEntries = setupDefaultValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.leftAxis.enabled = false
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testHideRightAxis() {
        let dataEntries = setupDefaultValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.rightAxis.enabled = false
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testInvertedLeftAxis() {
        let dataEntries = setupDefaultValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.leftAxis.inverted = true
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testInvertedLeftAxisWithNegativeValues() {
        let dataEntries = setupNegativeValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.leftAxis.inverted = true
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testInvertedLeftAxisWithPositiveValues() {
        let dataEntries = setupPositiveValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.leftAxis.inverted = true
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testInvertedRightAxis() {
        let dataEntries = setupDefaultValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        dataSet.axisDependency = .right
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.rightAxis.inverted = true
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testInvertedRightAxisWithNegativeValues() {
        let dataEntries = setupNegativeValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        dataSet.axisDependency = .right
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.rightAxis.inverted = true
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testInvertedRightAxisWithPositiveValues() {
        let dataEntries = setupPositiveValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        dataSet.axisDependency = .right
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.rightAxis.inverted = true
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testHideHorizontalGridlines() {
        let dataEntries = setupDefaultValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.leftAxis.drawGridLinesEnabled = false
        chart.rightAxis.drawGridLinesEnabled = false
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testHideVerticalGridlines() {
        let dataEntries = setupDefaultValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.xAxis.drawGridLinesEnabled = false
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }

    func testDrawIcons() {
        let dataEntries = setupDefaultValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        dataSet.drawIconsEnabled = true
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }
    
    func testBarShadow() {
        let dataEntries = setupDefaultValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        dataSet.barShadowColor = NSUIColor(red: 255.0/255.0, green: 187.0/255.0, blue: 115.0/255.0, alpha: 1.0)
        chart.drawBarShadowEnabled = true
        chart.notifyDataSetChanged()
        assertChartSnapshot(matching: chart)
    }
    
    func testHighlightSingleValue() {
        let dataEntries = setupDefaultValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.notifyDataSetChanged()
        chart.highlightValue(x: dataEntries[0].x, dataSetIndex: 0, callDelegate: false)
        assertChartSnapshot(matching: chart)
    }
    
    func testHighlightMultipleValue() {
        let dataEntries = setupDefaultValuesDataEntries()
        let dataSet = setupDefaultDataSet(chartDataEntries: dataEntries)
        let chart = setupDefaultChart(dataSets: [dataSet])
        chart.notifyDataSetChanged()
        chart.highlightValues(
            [.init(x: dataEntries[0].x, y: dataEntries[0].y, dataSetIndex: 0),
             .init(x: dataEntries[4].x, y: dataEntries[4].y, dataSetIndex: 0),
             .init(x: dataEntries[5].x, y: dataEntries[5].y, dataSetIndex: 0)]
        )
        assertChartSnapshot(matching: chart)
    }

    // MARK: Stacked Full-Bar Highlight (#4723)

    private func makeHighlightTestChart(
        entries: [BarChartDataEntry],
        horizontal: Bool = false,
        fullBar: Bool = true,
        inverted: Bool = false
    ) -> BarChartView {
        let dataSet = BarChartDataSet(entries: entries, label: "Highlight test")
        dataSet.colors = [.blue, .green]
        dataSet.highlightColor = .red
        dataSet.highlightAlpha = 1.0
        dataSet.drawValuesEnabled = false
        dataSet.drawIconsEnabled = false

        let data = BarChartData(dataSet: dataSet)
        data.barWidth = 0.6

        let frame = CGRect(x: 0, y: 0, width: 400, height: 300)
        let chart = horizontal ? HorizontalBarChartView(frame: frame) : BarChartView(frame: frame)
        chart.highlightFullBarEnabled = fullBar
        chart.data = data
        chart.leftAxis.axisMinimum = -40
        chart.leftAxis.axisMaximum = 40
        chart.leftAxis.inverted = inverted
        chart.rightAxis.enabled = false
        chart.legend.enabled = false
        chart.xAxis.axisMinimum = -0.5
        chart.xAxis.axisMaximum = 0.5
        chart.notifyDataSetChanged()
        return chart
    }

    private func renderHighlightPixelSpan(
        in chart: ChartViewBase,
        highlight: Highlight,
        horizontal: Bool = false
    ) -> (min: Int, max: Int)? {
        let width = Int(chart.bounds.width)
        let height = Int(chart.bounds.height)
        let bytesPerRow = width * 4
        var pixels = [UInt8](repeating: 0, count: bytesPerRow * height)
        guard let context = CGContext(
            data: &pixels,
            width: width,
            height: height,
            bitsPerComponent: 8,
            bytesPerRow: bytesPerRow,
            space: CGColorSpaceCreateDeviceRGB(),
            bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
        ) else {
            XCTFail("Failed to create bitmap context")
            return nil
        }

        context.translateBy(x: 0, y: CGFloat(height))
        context.scaleBy(x: 1, y: -1)
        chart.renderer?.drawHighlighted(context: context, indices: [highlight])

        var minCoord = Int.max
        var maxCoord = Int.min
        for y in 0..<height {
            for x in 0..<width where pixels[y * bytesPerRow + x * 4 + 3] > 128 {
                let coord = horizontal ? x : y
                minCoord = min(minCoord, coord)
                maxCoord = max(maxCoord, coord)
            }
        }
        return minCoord <= maxCoord ? (minCoord, maxCoord) : nil
    }

    private func expectedPixelSpan(
        in chart: BarLineChartViewBase,
        from yLow: Double,
        to yHigh: Double,
        horizontal: Bool = false
    ) -> (min: CGFloat, max: CGFloat) {
        let trans = chart.getTransformer(forAxis: .left)
        let p1 = horizontal ? trans.pixelForValues(x: yLow, y: 0).x : trans.pixelForValues(x: 0, y: yLow).y
        let p2 = horizontal ? trans.pixelForValues(x: yHigh, y: 0).x : trans.pixelForValues(x: 0, y: yHigh).y
        return (min(p1, p2), max(p1, p2))
    }

    private func assertHighlightSpan(
        _ span: (min: Int, max: Int)?,
        matches expected: (min: CGFloat, max: CGFloat),
        tolerance: CGFloat = 2.0,
        file: StaticString = #file,
        line: UInt = #line
    ) {
        guard let span = span else {
            XCTFail("Expected highlight pixels in \(expected), but none were drawn", file: file, line: line)
            return
        }
        XCTAssertEqual(CGFloat(span.min), expected.min, accuracy: tolerance, file: file, line: line)
        XCTAssertEqual(CGFloat(span.max), expected.max, accuracy: tolerance, file: file, line: line)
    }

    func testStackedFullBarHighlightViaTouchWithNegativeValues() throws {
        let cases: [(values: [Double], touchY: Double, inverted: Bool)] = [
            ([10, -20], 5, false),
            ([10, -20], 5, true),
            ([10, -10], 5, false),
            ([-10, -20], -15, false),
            ([10, 20], 15, false),
        ]

        for testCase in cases {
            let entry = BarChartDataEntry(x: 0, yValues: testCase.values)
            let chart = makeHighlightTestChart(entries: [entry], fullBar: true, inverted: testCase.inverted)
            let pt = chart.getTransformer(forAxis: .left).pixelForValues(x: 0, y: testCase.touchY)
            let highlight = try XCTUnwrap(chart.getHighlightByTouchPoint(pt))
            XCTAssertEqual(highlight.stackIndex, -1)

            let expected = expectedPixelSpan(in: chart, from: -entry.negativeSum, to: entry.positiveSum)
            assertHighlightSpan(renderHighlightPixelSpan(in: chart, highlight: highlight), matches: expected)
            XCTAssertEqual(highlight.drawY, expected.min, accuracy: 1.0)
        }
    }

    func testStackedFullBarHighlightExplicitAndProgrammaticStackIndex() {
        let entry = BarChartDataEntry(x: 0, yValues: [10, -20])

        let chartFull = makeHighlightTestChart(entries: [entry], fullBar: true)
        let explicitFull = Highlight(x: 0, dataSetIndex: 0, stackIndex: 0)
        let expectedFull = expectedPixelSpan(in: chartFull, from: -20, to: 10)
        assertHighlightSpan(renderHighlightPixelSpan(in: chartFull, highlight: explicitFull), matches: expectedFull)
        XCTAssertEqual(explicitFull.drawY, expectedFull.min, accuracy: 1.0)

        let chartSegmentOff = makeHighlightTestChart(entries: [entry], fullBar: false)
        let progFull = Highlight(x: 0, dataSetIndex: 0, stackIndex: -1)
        assertHighlightSpan(renderHighlightPixelSpan(in: chartSegmentOff, highlight: progFull), matches: expectedFull)
        XCTAssertEqual(progFull.drawY, expectedFull.min, accuracy: 1.0)
    }

    func testStackedSingleSegmentHighlightWhenFullBarDisabled() {
        let entry = BarChartDataEntry(x: 0, yValues: [10, -20])
        let chart = makeHighlightTestChart(entries: [entry], fullBar: false)

        let posSegment = Highlight(x: 0, dataSetIndex: 0, stackIndex: 0)
        assertHighlightSpan(
            renderHighlightPixelSpan(in: chart, highlight: posSegment),
            matches: expectedPixelSpan(in: chart, from: 0, to: 10)
        )

        let negSegment = Highlight(x: 0, dataSetIndex: 0, stackIndex: 1)
        assertHighlightSpan(
            renderHighlightPixelSpan(in: chart, highlight: negSegment),
            matches: expectedPixelSpan(in: chart, from: -20, to: 0)
        )
    }

    func testHorizontalStackedFullBarHighlightWithNegativeValues() throws {
        let mixedEntry = BarChartDataEntry(x: 0, yValues: [10, -20])
        let chart = makeHighlightTestChart(entries: [mixedEntry], horizontal: true, fullBar: true)
        let pt = chart.getTransformer(forAxis: .left).pixelForValues(x: 5, y: 0)
        let touchHighlight = try XCTUnwrap(chart.getHighlightByTouchPoint(pt))
        let expectedMixed = expectedPixelSpan(in: chart, from: -20, to: 10, horizontal: true)
        assertHighlightSpan(renderHighlightPixelSpan(in: chart, highlight: touchHighlight, horizontal: true), matches: expectedMixed)

        let progHighlight = Highlight(x: 0, dataSetIndex: 0, stackIndex: -1)
        assertHighlightSpan(renderHighlightPixelSpan(in: chart, highlight: progHighlight, horizontal: true), matches: expectedMixed)

        let balancedEntry = BarChartDataEntry(x: 0, yValues: [10, -10])
        let balancedChart = makeHighlightTestChart(entries: [balancedEntry], horizontal: true, fullBar: true)
        let balancedHighlight = Highlight(x: 0, dataSetIndex: 0, stackIndex: -1)
        let expectedBalanced = expectedPixelSpan(in: balancedChart, from: -10, to: 10, horizontal: true)
        assertHighlightSpan(renderHighlightPixelSpan(in: balancedChart, highlight: balancedHighlight, horizontal: true), matches: expectedBalanced)
    }

    func testCombinedChartStackedFullBarHighlightWithNegativeValues() throws {
        let dataSet = BarChartDataSet(entries: [BarChartDataEntry(x: 0, yValues: [10, -20])], label: "Combined")
        dataSet.colors = [.blue, .green]
        dataSet.highlightColor = .red
        dataSet.highlightAlpha = 1.0
        dataSet.drawValuesEnabled = false

        let barData = BarChartData(dataSet: dataSet)
        barData.barWidth = 0.6
        let combinedData = CombinedChartData()
        combinedData.barData = barData

        let chart = CombinedChartView(frame: CGRect(x: 0, y: 0, width: 400, height: 300))
        chart.data = combinedData
        chart.leftAxis.axisMinimum = -40
        chart.leftAxis.axisMaximum = 40
        chart.rightAxis.enabled = false
        chart.legend.enabled = false
        chart.xAxis.axisMinimum = -0.5
        chart.xAxis.axisMaximum = 0.5
        chart.notifyDataSetChanged()

        XCTAssertTrue(chart.isHighlightFullBarEnabled)
        let pt = chart.getTransformer(forAxis: .left).pixelForValues(x: 0, y: 5)
        let highlight = try XCTUnwrap(chart.getHighlightByTouchPoint(pt))
        XCTAssertEqual(highlight.stackIndex, -1)

        let expected = expectedPixelSpan(in: chart, from: -20, to: 10)
        assertHighlightSpan(renderHighlightPixelSpan(in: chart, highlight: highlight), matches: expected)
        XCTAssertEqual(highlight.drawY, expected.min, accuracy: 1.0)
    }

    func testNonStackedAndInvalidStackIndexHighlights() throws {
        for fullBar in [true, false] {
            for value in [-15.0, 15.0] {
                let chart = makeHighlightTestChart(entries: [BarChartDataEntry(x: 0, y: value)], fullBar: fullBar)
                let pt = chart.getTransformer(forAxis: .left).pixelForValues(x: 0, y: value / 2.0)
                let highlight = try XCTUnwrap(chart.getHighlightByTouchPoint(pt))
                let expected = expectedPixelSpan(in: chart, from: min(0, value), to: max(0, value))
                assertHighlightSpan(renderHighlightPixelSpan(in: chart, highlight: highlight), matches: expected)
            }
        }

        let emptyChart = makeHighlightTestChart(entries: [BarChartDataEntry(x: 0, yValues: [])], fullBar: false)
        let emptyHighlight = Highlight(x: 0, dataSetIndex: 0, stackIndex: 0)
        XCTAssertNil(renderHighlightPixelSpan(in: emptyChart, highlight: emptyHighlight))

        let oobChart = makeHighlightTestChart(entries: [BarChartDataEntry(x: 0, yValues: [10, -20])], fullBar: false)
        let oobHighlight = Highlight(x: 0, dataSetIndex: 0, stackIndex: 99)
        XCTAssertNil(renderHighlightPixelSpan(in: oobChart, highlight: oobHighlight))
    }
}
