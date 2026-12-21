//
//  MKAFSwiftSelftestController.swift
//  MKLoRaWANAFSwift
//
//  Created by aa on 2026/12/21.
//

import UIKit
import SnapKit

import MKBaseSwiftModule
import MKSwiftCustomUI

public class MKAFSwiftSelftestController: MKSwiftBaseViewController {

    private lazy var tableView: MKSwiftBaseTableView = {
        let tableView = MKSwiftBaseTableView(frame: .zero, style: .plain)
        tableView.delegate = self
        tableView.dataSource = self
        return tableView
    }()

    private var section0List: [MKAFSwiftSelftestCellModel] = []

    private var section1List: [MKAFSwiftPCBAStatusCellModel] = []

    private var section2List: [MKAFSwiftSelftestVoltageThresholdCellModel] = []

    private var section3List: [MKSwiftTextFieldCellModel] = []

    private var headerList: [MKSwiftTableSectionLineHeaderModel] = []

    private lazy var dataModel = MKAFSwiftSelftestModel()

    deinit {
        print("MKAFSwiftSelftestController销毁")
    }

    public override func viewDidLoad() {
        super.viewDidLoad()
        loadSubViews()
        readDataFromDevice()
    }

    // MARK: - super method

    public override func rightButtonMethod() {
        saveDataToDevice()
    }

    // MARK: - interface

    private func readDataFromDevice() {
        MKSwiftHudManager.shared.showHUD(with: "Reading...", in: view, isPenetration: false)
        dataModel.readData(sucBlock: { [weak self] in
            guard let self = self else { return }
            MKSwiftHudManager.shared.hide()
            self.loadSectionDatas()
        }, failedBlock: { [weak self] error in
            guard let self = self else { return }
            MKSwiftHudManager.shared.hide()
            self.view.showCentralToast((error as NSError).userInfo["errorInfo"] as? String ?? "")
        })
    }

    private func saveDataToDevice() {
        MKSwiftHudManager.shared.showHUD(with: "Config...", in: view, isPenetration: false)
        dataModel.configData(sucBlock: { [weak self] in
            guard let self = self else { return }
            MKSwiftHudManager.shared.hide()
            self.view.showCentralToast("Success")
        }, failedBlock: { [weak self] error in
            guard let self = self else { return }
            MKSwiftHudManager.shared.hide()
            self.view.showCentralToast((error as NSError).userInfo["errorInfo"] as? String ?? "")
        })
    }

    // MARK: - loadSections

    private func loadSectionDatas() {
        loadSection0Datas()
        loadSection1Datas()
        loadSection2Datas()
        loadSection3Datas()

        for _ in 0 ..< 4 {
            headerList.append(MKSwiftTableSectionLineHeaderModel())
        }

        tableView.reloadData()
    }

    private func loadSection0Datas() {
        let cellModel = MKAFSwiftSelftestCellModel()
        if (Int(dataModel.thData) ?? 0) == 0 && (Int(dataModel.flash) ?? 0) == 0 {
            cellModel.value0 = "0"
        }
        cellModel.value1 = ((Int(dataModel.flash) ?? 0) == 1 ? "1" : "")
        cellModel.value2 = ((Int(dataModel.thData) ?? 0) == 1 ? "2" : "")

        section0List.append(cellModel)
    }

    private func loadSection1Datas() {
        let cellModel = MKAFSwiftPCBAStatusCellModel()
        cellModel.value0 = ((Int(dataModel.pcbaStatus) ?? 0) == 0 ? "0" : "")
        cellModel.value1 = ((Int(dataModel.pcbaStatus) ?? 0) == 1 ? "1" : "")
        cellModel.value2 = ((Int(dataModel.pcbaStatus) ?? 0) == 2 ? "2" : "")
        section1List.append(cellModel)
    }

    private func loadSection2Datas() {
        let cellModel = MKAFSwiftSelftestVoltageThresholdCellModel()
        cellModel.index = 0
        cellModel.msg = "Low-Power Voltage Threshold"
        cellModel.threshold = dataModel.voltageThreshold
        section2List.append(cellModel)
    }

    private func loadSection3Datas() {
        let cellModel1 = MKSwiftTextFieldCellModel()
        cellModel1.index = 0
        cellModel1.msg = "Min. Sample Interval"
        cellModel1.textPlaceholder = "1~1440"
        cellModel1.textFieldType = .realNumberOnly
        cellModel1.maxLength = 4
        cellModel1.unit = "Mins"
        cellModel1.textFieldValue = dataModel.sampleInterval
        section3List.append(cellModel1)

        let cellModel2 = MKSwiftTextFieldCellModel()
        cellModel2.index = 1
        cellModel2.msg = "Sample Times"
        cellModel2.textPlaceholder = "1~100"
        cellModel2.textFieldType = .realNumberOnly
        cellModel2.maxLength = 3
        cellModel2.unit = "Times"
        cellModel2.textFieldValue = dataModel.sampleTimes
        section3List.append(cellModel2)
    }

    // MARK: - UI

    private func loadSubViews() {
        defaultTitle = "Selftest Interface"
        rightButton.setImage(MKAFSwiftResource.icon(name: "af_slotSaveIcon"), for: .normal)
        view.addSubview(tableView)
        tableView.snp.makeConstraints { make in
            make.left.right.equalTo(0)
            make.top.equalTo(view).offset(MKLayout.topBarHeight)
            make.bottom.equalTo(view).offset(-MKLayout.safeAreaBottom)
        }
    }
}

// MARK: - UITableViewDelegate
extension MKAFSwiftSelftestController: UITableViewDelegate {

    public func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.section == 0 {
            return 60
        }
        return 44
    }

    public func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        10
    }
}

// MARK: - UITableViewDataSource
extension MKAFSwiftSelftestController: UITableViewDataSource {

    public func numberOfSections(in tableView: UITableView) -> Int {
        headerList.count
    }

    public func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if section == 0 {
            return section0List.count
        }
        if section == 1 {
            return section1List.count
        }
        if section == 2 {
            return section2List.count
        }
        if section == 3 {
            return section3List.count
        }

        return 0
    }

    public func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 0 {
            let cell = MKAFSwiftSelftestCell.initCellWithTableView(tableView)
            cell.dataModel = section0List[indexPath.row]
            return cell
        }
        if indexPath.section == 1 {
            let cell = MKAFSwiftPCBAStatusCell.initCellWithTableView(tableView)
            cell.dataModel = section1List[indexPath.row]
            return cell
        }
        if indexPath.section == 2 {
            let cell = MKAFSwiftSelftestVoltageThresholdCell.initCellWithTableView(tableView)
            cell.dataModel = section2List[indexPath.row]
            cell.delegate = self
            return cell
        }
        let cell = MKSwiftTextFieldCell.initCellWithTableView(tableView)
        cell.dataModel = section3List[indexPath.row]
        cell.delegate = self
        return cell
    }
}

// MARK: - MKSwiftTextFieldCellDelegate
/// textField内容发送改变时的回调事件
/// - Parameters:
///   - index: 当前cell所在的index
///   - textValue: 当前textField的值
extension MKAFSwiftSelftestController: MKSwiftTextFieldCellDelegate {

    public func mkDeviceTextCellValueChanged(_ index: Int, textValue: String) {
        if index == 0 {
            //Low-Power Min. Sample Interval
            dataModel.sampleInterval = textValue
            let cellModel = section3List[0]
            cellModel.textFieldValue = textValue
            return
        }
        if index == 1 {
            //Low-Power Sample Times
            dataModel.sampleTimes = textValue
            let cellModel = section3List[1]
            cellModel.textFieldValue = textValue
            return
        }
    }
}

// MARK: - MKAFSwiftSelftestVoltageThresholdCellDelegate
extension MKAFSwiftSelftestController: MKAFSwiftSelftestVoltageThresholdCellDelegate {

    public func af_selftestVoltageThresholdCellThresholdChanged(_ index: Int, threshold: Int) {
        if index == 0 {
            //Low-Power Voltage Threshold
            dataModel.voltageThreshold = threshold
            let cellModel = section2List[0]
            cellModel.threshold = threshold
            return
        }
    }
}
