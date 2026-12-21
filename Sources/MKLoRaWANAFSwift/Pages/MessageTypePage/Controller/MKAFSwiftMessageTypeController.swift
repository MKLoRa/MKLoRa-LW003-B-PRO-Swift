//
//  MKAFSwiftMessageTypeController.swift
//  MKLoRaWANAFSwift
//
//  Created by aa on 2026/12/21.
//

import UIKit
import SnapKit

import MKBaseSwiftModule
import MKSwiftCustomUI

public class MKAFSwiftMessageTypeController: MKSwiftBaseViewController {

    public var dataModel = MKAFSwiftMessageTypeModel()

    private lazy var tableView: MKSwiftBaseTableView = {
        let tableView = MKSwiftBaseTableView(frame: .zero, style: .plain)
        tableView.backgroundColor = MKColor.rgb(242, 242, 242)
        tableView.delegate = self
        tableView.dataSource = self
        return tableView
    }()

    private var section0List: [MKSwiftTextButtonCellModel] = []

    private var section1List: [MKSwiftTextButtonCellModel] = []

    private var section2List: [MKSwiftTextButtonCellModel] = []

    private var section3List: [MKSwiftTextButtonCellModel] = []

    private var section4List: [MKSwiftTextButtonCellModel] = []

    private var section5List: [MKSwiftTextButtonCellModel] = []

    private var headerList: [MKSwiftTableSectionLineHeaderModel] = []

    deinit {
        print("MKAFSwiftMessageTypeController 销毁")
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
        loadSection4Datas()
        loadSection5Datas()

        for _ in 0 ..< 6 {
            headerList.append(MKSwiftTableSectionLineHeaderModel())
        }

        tableView.reloadData()
    }

    private func loadSection0Datas() {
        let cellModel1 = MKSwiftTextButtonCellModel()
        cellModel1.index = 0
        cellModel1.msg = "Device Information Payload Type"
        cellModel1.dataList = ["Unconfirmed", "Confirmed"]
        cellModel1.dataListIndex = dataModel.deviceInfoPayload
        section0List.append(cellModel1)

        let cellModel2 = MKSwiftTextButtonCellModel()
        cellModel2.index = 1
        cellModel2.msg = "Max Retransmission Times"
        cellModel2.dataList = ["0", "1", "2", "3"]
        cellModel2.dataListIndex = dataModel.deviceInfoMaxRetransmission
        section0List.append(cellModel2)
    }

    private func loadSection1Datas() {
        let cellModel1 = MKSwiftTextButtonCellModel()
        cellModel1.index = 2
        cellModel1.msg = "Heartbeat Payload Type"
        cellModel1.dataList = ["Unconfirmed", "Confirmed"]
        cellModel1.dataListIndex = dataModel.heartbeatPayload
        section1List.append(cellModel1)

        let cellModel2 = MKSwiftTextButtonCellModel()
        cellModel2.index = 3
        cellModel2.msg = "Max Retransmission Times"
        cellModel2.dataList = ["0", "1", "2", "3"]
        cellModel2.dataListIndex = dataModel.heartbeatMaxRetransmission
        section1List.append(cellModel2)
    }

    private func loadSection2Datas() {
        let cellModel1 = MKSwiftTextButtonCellModel()
        cellModel1.index = 4
        cellModel1.msg = "Low-Power Payload Type"
        cellModel1.dataList = ["Unconfirmed", "Confirmed"]
        cellModel1.dataListIndex = dataModel.lowPowerPayload
        section2List.append(cellModel1)

        let cellModel2 = MKSwiftTextButtonCellModel()
        cellModel2.index = 5
        cellModel2.msg = "Max Retransmission Times"
        cellModel2.dataList = ["0", "1", "2", "3"]
        cellModel2.dataListIndex = dataModel.lowPowerMaxRetransmission
        section2List.append(cellModel2)
    }

    private func loadSection3Datas() {
        let cellModel1 = MKSwiftTextButtonCellModel()
        cellModel1.index = 6
        cellModel1.msg = "Event Payload Type"
        cellModel1.dataList = ["Unconfirmed", "Confirmed"]
        cellModel1.dataListIndex = dataModel.eventPayload
        section3List.append(cellModel1)

        let cellModel2 = MKSwiftTextButtonCellModel()
        cellModel2.index = 7
        cellModel2.msg = "Max Retransmission Times"
        cellModel2.dataList = ["0", "1", "2", "3"]
        cellModel2.dataListIndex = dataModel.eventMaxRetransmission
        section3List.append(cellModel2)
    }

    private func loadSection4Datas() {
        let cellModel1 = MKSwiftTextButtonCellModel()
        cellModel1.index = 8
        cellModel1.msg = "Beacon Payload Type"
        cellModel1.dataList = ["Unconfirmed", "Confirmed"]
        cellModel1.dataListIndex = dataModel.beaconPayload
        section4List.append(cellModel1)

        let cellModel2 = MKSwiftTextButtonCellModel()
        cellModel2.index = 9
        cellModel2.msg = "Max Retransmission Times"
        cellModel2.dataList = ["0", "1", "2", "3"]
        cellModel2.dataListIndex = dataModel.beaconMaxRetransmission
        section4List.append(cellModel2)
    }

    private func loadSection5Datas() {
        let cellModel1 = MKSwiftTextButtonCellModel()
        cellModel1.index = 10
        cellModel1.msg = "Alarm Payload Type"
        cellModel1.dataList = ["Unconfirmed", "Confirmed"]
        cellModel1.dataListIndex = dataModel.alarmPayload
        section5List.append(cellModel1)

        let cellModel2 = MKSwiftTextButtonCellModel()
        cellModel2.index = 11
        cellModel2.msg = "Max Retransmission Times"
        cellModel2.dataList = ["0", "1", "2", "3"]
        cellModel2.dataListIndex = dataModel.alarmMaxRetransmission
        section5List.append(cellModel2)
    }

    // MARK: - UI

    private func loadSubViews() {
        defaultTitle = "Message Type Settings"
        setNavTitleFont(MKFont.font(15))
        rightButton.setImage(MKAFSwiftResource.icon(name: "af_slotSaveIcon"), for: .normal)
        view.addSubview(tableView)
        tableView.snp.makeConstraints { make in
            make.left.right.equalTo(0)
            make.top.equalTo(view).offset(MKLayout.topBarHeight)
            make.bottom.equalTo(view).offset(-MKLayout.safeAreaBottom)
        }
    }

    // MARK: - Private method

    private func listForSection(_ section: Int) -> [MKSwiftTextButtonCellModel] {
        if section == 0 {
            return section0List
        }
        if section == 1 {
            return section1List
        }
        if section == 2 {
            return section2List
        }
        if section == 3 {
            return section3List
        }
        if section == 4 {
            return section4List
        }
        if section == 5 {
            return section5List
        }
        return []
    }
}

// MARK: - UITableViewDelegate
extension MKAFSwiftMessageTypeController: UITableViewDelegate {

    public func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        50
    }

    public func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        10
    }

    public func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let header = MKSwiftTableSectionLineHeader.dequeueHeader(with: tableView)
        header.headerModel = headerList[section]
        return header
    }
}

// MARK: - UITableViewDataSource
extension MKAFSwiftMessageTypeController: UITableViewDataSource {

    public func numberOfSections(in tableView: UITableView) -> Int {
        headerList.count
    }

    public func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
        case 0:
            return (dataModel.deviceInfoPayload == 1) ? section0List.count : 1
        case 1:
            return (dataModel.heartbeatPayload == 1) ? section1List.count : 1
        case 2:
            return (dataModel.lowPowerPayload == 1) ? section2List.count : 1
        case 3:
            return (dataModel.eventPayload == 1) ? section3List.count : 1
        case 4:
            return (dataModel.beaconPayload == 1) ? section4List.count : 1
        case 5:
            return (dataModel.alarmPayload == 1) ? section5List.count : 1
        default:
            return 0
        }
    }

    public func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = MKSwiftTextButtonCell.initCellWithTableView(tableView)
        cell.dataModel = listForSection(indexPath.section)[indexPath.row]
        cell.delegate = self
        return cell
    }
}

// MARK: - MKSwiftTextButtonCellDelegate
/// 右侧按钮点击触发的回调事件
/// - Parameters:
///   - index: 当前cell所在的index
///   - dataListIndex: 点击按钮选中的dataList里面的index
///   - value: dataList[dataListIndex]
extension MKAFSwiftMessageTypeController: MKSwiftTextButtonCellDelegate {

    public func MKSwiftTextButtonCellSelected(index: Int, dataListIndex: Int, value: String) {
        if index == 0 {
            // Device Information Payload Type
            dataModel.deviceInfoPayload = dataListIndex
            let cellModel = section0List[0]
            cellModel.dataListIndex = dataListIndex
            tableView.reloadSections(IndexSet(integer: 0), with: .none)
            return
        }
        if index == 1 {
            // Device Information/Max Retransmission Times
            dataModel.deviceInfoMaxRetransmission = dataListIndex
            let cellModel = section0List[1]
            cellModel.dataListIndex = dataListIndex
            return
        }
        if index == 2 {
            // Heartbeat Payload Type
            dataModel.heartbeatPayload = dataListIndex
            let cellModel = section1List[0]
            cellModel.dataListIndex = dataListIndex
            tableView.reloadSections(IndexSet(integer: 1), with: .none)
            return
        }
        if index == 3 {
            // Heartbeat/Max Retransmission Times
            dataModel.heartbeatMaxRetransmission = dataListIndex
            let cellModel = section1List[1]
            cellModel.dataListIndex = dataListIndex
            return
        }
        if index == 4 {
            // Low-Power Payload Type
            dataModel.lowPowerPayload = dataListIndex
            let cellModel = section2List[0]
            cellModel.dataListIndex = dataListIndex
            tableView.reloadSections(IndexSet(integer: 2), with: .none)
            return
        }
        if index == 5 {
            // Low-Power/Max Retransmission Times
            dataModel.lowPowerMaxRetransmission = dataListIndex
            let cellModel = section2List[1]
            cellModel.dataListIndex = dataListIndex
            return
        }
        if index == 6 {
            // Event Payload Type
            dataModel.eventPayload = dataListIndex
            let cellModel = section3List[0]
            cellModel.dataListIndex = dataListIndex
            tableView.reloadSections(IndexSet(integer: 3), with: .none)
            return
        }
        if index == 7 {
            // event/Max Retransmission Times
            dataModel.eventMaxRetransmission = dataListIndex
            let cellModel = section3List[1]
            cellModel.dataListIndex = dataListIndex
            return
        }
        if index == 8 {
            // Beacon Payload Type
            dataModel.beaconPayload = dataListIndex
            let cellModel = section4List[0]
            cellModel.dataListIndex = dataListIndex
            tableView.reloadSections(IndexSet(integer: 4), with: .none)
            return
        }
        if index == 9 {
            // beacon/Max Retransmission Times
            dataModel.beaconMaxRetransmission = dataListIndex
            let cellModel = section4List[1]
            cellModel.dataListIndex = dataListIndex
            return
        }
        if index == 10 {
            // Alarm Payload Type
            dataModel.alarmPayload = dataListIndex
            let cellModel = section5List[0]
            cellModel.dataListIndex = dataListIndex
            tableView.reloadSections(IndexSet(integer: 5), with: .none)
            return
        }
        if index == 11 {
            // Alarm/Max Retransmission Times
            dataModel.alarmMaxRetransmission = dataListIndex
            let cellModel = section5List[1]
            cellModel.dataListIndex = dataListIndex
            return
        }
    }
}
