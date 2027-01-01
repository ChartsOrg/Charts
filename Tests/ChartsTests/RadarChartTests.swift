//
//  RadarChartTests.swift
//  ChartsTests
//
//  Copyright 2015 Daniel Cohen Gindi & Philipp Jahoda
//  A port of MPAndroidChart for iOS
//  Licensed under Apache License 2.0
//
//  https://github.com/ChartsOrg/Charts
//

import CoreGraphics
@testable import DGCharts
import XCTest

class RadarChartTests: XCTestCase {
    private final class PrefixAxisValueFormatter: AxisValueFormatter {
        let prefix: String

        init(prefix: String) {
            self.prefix = prefix
        }

        func stringForValue(_ value: Double, axis: AxisBase?) -> String {
            return "\(prefix)\(Int(value))"
        }
    }

    private final class NilFormatterXAxis: XAxis {
        override var valueFormatter: AxisValueFormatter? {
            get { nil }
            set {}
        }
    }

    private var chart: RadarChartView!
    private var context: CGContext!

    override func setUp() {
        super.setUp()
        chart = RadarChartView(frame: CGRect(x: 0, y: 0, width: 400, height: 400))
        context = CGContext(
            data: nil,
            width: 400,
            height: 400,
            bitsPerComponent: 8,
            bytesPerRow: 0,
            space: CGColorSpaceCreateDeviceRGB(),
            bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
        )!
    }

    override func tearDown() {
        context = nil
        chart = nil
        super.tearDown()
    }

    private func makeDataSet(values: [Double], label: String = "Set 1") -> RadarChartDataSet {
        let entries = values.map { RadarChartDataEntry(value: $0) }
        return RadarChartDataSet(entries: entries, label: label)
    }

    private func accessibleLabels() -> [String] {
        let elements = chart.renderer?.accessibleChartElements ?? []
        return elements.map { element -> String in
            #if os(OSX)
            return element.accessibilityLabel
            #else
            return element.accessibilityLabel ?? ""
            #endif
        }
    }

    func testAccessibilityNormalCaseSortedDescending() {
        chart.xAxis.valueFormatter = PrefixAxisValueFormatter(prefix: "Axis")
        let data = RadarChartData(dataSets: [makeDataSet(values: [10, 40, 25], label: "Metrics")])
        data.accessibilityEntryLabelSuffix = "pts"
        chart.data = data
        chart.notifyDataSetChanged()

        chart.renderer?.drawData(context: context)

        let labels = accessibleLabels()
        XCTAssertEqual(labels.count, 5)
        XCTAssertEqual(labels[1], "Metrics. 3 Items. ")
        XCTAssertEqual(labels[2], "Metrics - Axis1: 40.0 pts")
        XCTAssertEqual(labels[3], "Metrics - Axis2: 25.0 pts")
        XCTAssertEqual(labels[4], "Metrics - Axis0: 10.0 pts")
    }

    func testAccessibilityRedrawAfterGrowingDataSet() {
        chart.xAxis.valueFormatter = PrefixAxisValueFormatter(prefix: "L")

        chart.data = RadarChartData(dataSets: [makeDataSet(values: [10, 20], label: "S")])
        chart.notifyDataSetChanged()
        chart.renderer?.drawData(context: context)
        XCTAssertEqual(accessibleLabels().count, 4)

        chart.data = RadarChartData(dataSets: [makeDataSet(values: [10, 50, 30, 20, 40], label: "S")])
        chart.notifyDataSetChanged()
        chart.renderer?.drawData(context: context)

        let labels = accessibleLabels()
        XCTAssertEqual(labels.count, 7)
        XCTAssertEqual(labels[1], "S. 5 Items. ")
        XCTAssertEqual(labels[2], "S - L1: 50.0 ")
        XCTAssertEqual(labels[3], "S - L4: 40.0 ")
        XCTAssertEqual(labels[4], "S - L2: 30.0 ")
        XCTAssertEqual(labels[5], "S - L3: 20.0 ")
        XCTAssertEqual(labels[6], "S - L0: 10.0 ")
    }

    func testAccessibilityRedrawAfterEmptyDataSet() {
        chart.xAxis.valueFormatter = PrefixAxisValueFormatter(prefix: "Item")

        chart.data = RadarChartData(dataSets: [makeDataSet(values: [], label: "Empty")])
        chart.notifyDataSetChanged()
        chart.renderer?.drawData(context: context)
        XCTAssertEqual(accessibleLabels().count, 2)

        chart.data = RadarChartData(dataSets: [makeDataSet(values: [5, 15, 10, 25], label: "Populated")])
        chart.notifyDataSetChanged()
        chart.renderer?.drawData(context: context)

        let labels = accessibleLabels()
        XCTAssertEqual(labels.count, 6)
        XCTAssertEqual(labels[1], "Populated. 4 Items. ")
        XCTAssertEqual(labels[2], "Populated - Item3: 25.0 ")
        XCTAssertEqual(labels[5], "Populated - Item0: 5.0 ")
    }

    func testAccessibilityUpdatesWhenXAxisFormatterChanges() {
        chart.xAxis.valueFormatter = PrefixAxisValueFormatter(prefix: "Old")
        chart.data = RadarChartData(dataSets: [makeDataSet(values: [10, 20], label: "S")])
        chart.notifyDataSetChanged()
        chart.renderer?.drawData(context: context)
        XCTAssertEqual(accessibleLabels()[2], "S - Old1: 20.0 ")

        chart.xAxis.valueFormatter = PrefixAxisValueFormatter(prefix: "New")
        chart.renderer?.drawData(context: context)

        let labels = accessibleLabels()
        XCTAssertEqual(labels[2], "S - New1: 20.0 ")
        XCTAssertEqual(labels[3], "S - New0: 10.0 ")
    }

    func testAccessibilityWithNilXAxisValueFormatter() {
        chart.xAxis = NilFormatterXAxis()
        chart.data = RadarChartData(dataSets: [makeDataSet(values: [10, 30, 20], label: "NilFmt")])
        chart.notifyDataSetChanged()

        chart.renderer?.drawData(context: context)

        let labels = accessibleLabels()
        XCTAssertEqual(labels.count, 5)
        XCTAssertEqual(labels[2], "NilFmt - : 30.0 ")
        XCTAssertEqual(labels[3], "NilFmt - : 20.0 ")
        XCTAssertEqual(labels[4], "NilFmt - : 10.0 ")
    }

    func testAccessibilityWithHiddenXAxisAndLabels() {
        chart.xAxis.valueFormatter = PrefixAxisValueFormatter(prefix: "H")
        chart.xAxis.enabled = false
        chart.xAxis.drawLabelsEnabled = false
        chart.data = RadarChartData(dataSets: [makeDataSet(values: [10, 20, 30], label: "Hidden")])
        chart.notifyDataSetChanged()

        chart.renderer?.drawData(context: context)

        let labels = accessibleLabels()
        XCTAssertEqual(labels.count, 5)
        XCTAssertEqual(labels[2], "Hidden - H2: 30.0 ")
    }

    func testAccessibilityWithMultipleDataSetsDifferentCounts() {
        chart.xAxis.valueFormatter = PrefixAxisValueFormatter(prefix: "D")
        let setA = makeDataSet(values: [1, 2, 3, 4, 5], label: "A")
        let setB = makeDataSet(values: [10, 20], label: "B")
        chart.data = RadarChartData(dataSets: [setA, setB])
        chart.notifyDataSetChanged()
        chart.renderer?.drawData(context: context)

        var labels = accessibleLabels()
        XCTAssertEqual(labels.count, 1 + (1 + 5) + (1 + 2))
        XCTAssertEqual(labels[1], "A. 5 Items. ")
        XCTAssertEqual(labels[7], "B. 2 Items. ")
        XCTAssertEqual(labels[8], "B - D1: 20.0 ")

        let setA2 = makeDataSet(values: [1, 2], label: "A")
        let setB2 = makeDataSet(values: [10, 20, 30, 40, 50, 60], label: "B")
        chart.data = RadarChartData(dataSets: [setA2, setB2])
        chart.notifyDataSetChanged()
        chart.renderer?.drawData(context: context)

        labels = accessibleLabels()
        XCTAssertEqual(labels.count, 1 + (1 + 2) + (1 + 6))
        XCTAssertEqual(labels[1], "A. 2 Items. ")
        XCTAssertEqual(labels[4], "B. 6 Items. ")
        XCTAssertEqual(labels[5], "B - D5: 60.0 ")
    }

    func testAccessibilityDirectDrawDataSetLargerThanChartData() throws {
        let renderer = try XCTUnwrap(chart.renderer as? RadarChartRenderer)
        chart.xAxis.valueFormatter = PrefixAxisValueFormatter(prefix: "X")
        chart.data = RadarChartData(dataSets: [makeDataSet(values: [10, 20], label: "Small")])
        chart.notifyDataSetChanged()
        renderer.drawData(context: context)

        let largerSet = makeDataSet(values: [5, 15, 25, 35], label: "Large")
        renderer.drawDataSet(context: context, dataSet: largerSet, mostEntries: 4)

        let labels = accessibleLabels()
        XCTAssertEqual(labels.count, 4 + 5)
        XCTAssertEqual(labels[4], "Large. 4 Items. ")
        XCTAssertEqual(labels[5], "Large - X3: 35.0 ")
        XCTAssertEqual(labels[8], "Large - X0: 5.0 ")
    }

    func testAccessibilitySingleEntryAndShrinkingDataSet() {
        chart.xAxis.valueFormatter = PrefixAxisValueFormatter(prefix: "K")

        chart.data = RadarChartData(dataSets: [makeDataSet(values: [10, 20, 30], label: "S")])
        chart.notifyDataSetChanged()
        chart.renderer?.drawData(context: context)
        XCTAssertEqual(accessibleLabels().count, 5)

        chart.data = RadarChartData(dataSets: [makeDataSet(values: [42], label: "S")])
        chart.notifyDataSetChanged()
        chart.renderer?.drawData(context: context)
        let singleLabels = accessibleLabels()
        XCTAssertEqual(singleLabels.count, 3)
        XCTAssertEqual(singleLabels[1], "S. 1 Item. ")
        XCTAssertEqual(singleLabels[2], "S - K0: 42.0 ")

        chart.data = RadarChartData(dataSets: [makeDataSet(values: [], label: "S")])
        chart.notifyDataSetChanged()
        chart.renderer?.drawData(context: context)
        XCTAssertEqual(accessibleLabels().count, 2)
    }
}
