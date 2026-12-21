//
//  MKAFSwiftGeneralController.swift
//  MKLoRaWANAFSwift
//
//  Created by aa on 2026/12/21.
//

import UIKit
import SnapKit

import MKBaseSwiftModule
import MKSwiftCustomUI
import MKLoRaSwiftCommonModule

public class MKAFSwiftGeneralController: MKSwiftBaseViewController {

    private lazy var tableView: MKSwiftBaseTableView = {
        let tableView = MKSwiftBaseTableView(frame: .zero, style: .plain)
        tableView.backgroundColor = MKColor.rgb(242, 242, 242)
        tableView.delegate = self
        tableView.dataSource = self
        return tableView
    }()

    private var section0List: [MKSwiftSettingTextCellModel] = []

    private var section1List: [MKSwiftSettingTextCellModel] = []

    private var section2List: [MKSwiftSettingTextCellModel] = []

    private var section3List: [MKSwiftSettingTextCellModel] = []

    private var section4List: [MKSwiftTextFieldCellModel] = []

    private var section5List: [MKSwiftTextSwitchCellModel] = []

    private var headerList: [MKSwiftTableSectionLineHeaderModel] = []

    private lazy var dataModel = MKAFSwiftGeneralSettingsModel()

    public override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        readDataFromDevice()
    }

    public override func viewDidLoad() {
        super.viewDidLoad()
        MKLoRaSwiftKeyboardManager.registerDodgeView(view, shiftHeight: 50)
        loadSubViews()
        loadSectionDatas()
    }

    // MARK: - super method

    public override func leftButtonMethod() {
        NotificationCenter.default.post(name: .mk_af_popToRootViewControllerNotification, object: nil)
    }

    public override func rightButtonMethod() {
        saveDataToDevice()
    }

    // MARK: - section mapping

    private func actualSection(forDisplaySection section: Int) -> Int {
        if MKAFSwiftConnectModel.shared.isV103Later {
            return section
        }
        // V1.0.3: 0→Bluetooth(1), 1→T&H(2), 2→Heartbeat(4), 3→Transfer(5)
        switch section {
        case 0: return 1
        case 1: return 2
        case 2: return 4
        case 3: return 5
        default: return -1
        }
    }

    // MARK: - interface

    private func readDataFromDevice() {
        MKSwiftHudManager.shared.showHUD(with: "Reading...", in: view, isPenetration: false)
        dataModel.readData(sucBlock: { [weak self] in
            guard let self = self else { return }
            MKSwiftHudManager.shared.hide()
            let cellModel1 = self.section4List[0]
            cellModel1.textFieldValue = self.dataModel.interval

            let cellModel2 = self.section5List[0]
            cellModel2.isOn = self.dataModel.transfer

            self.tableView.reloadData()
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
            let cellModel = self.section5List[0]
            cellModel.isOn = !self.dataModel.transfer
            self.dataModel.transfer = !self.dataModel.transfer
            self.tableView.reloadData()
            MKSwiftHudManager.shared.hide()
            self.view.showCentralToast((error as NSError).userInfo["errorInfo"] as? String ?? "")
        })
    }

    // MARK: - loadSections

    private func loadSectionDatas() {
        if MKAFSwiftConnectModel.shared.isV103Later {
            loadSection0Datas()
        }
        loadSection1Datas()
        loadSection2Datas()
        if MKAFSwiftConnectModel.shared.isV103Later {
            loadSection3Datas()
        }
        loadSection4Datas()
        loadSection5Datas()

        let sectionCount = MKAFSwiftConnectModel.shared.isV103Later ? 6 : 4
        for _ in 0 ..< sectionCount {
            headerList.append(MKSwiftTableSectionLineHeaderModel())
        }

        tableView.reloadData()
    }

    private func loadSection0Datas() {
        let cellModel = MKSwiftSettingTextCellModel()
        cellModel.leftMsg = "GPS Fix Function Settings"
        section0List.append(cellModel)
    }

    private func loadSection1Datas() {
        let cellModel = MKSwiftSettingTextCellModel()
        cellModel.leftMsg = "Bluetooth Broadcast Settings"
        section1List.append(cellModel)
    }

    private func loadSection2Datas() {
        let cellModel = MKSwiftSettingTextCellModel()
        cellModel.leftMsg = "T&H Settings"
        section2List.append(cellModel)
    }

    private func loadSection3Datas() {
        let cellModel = MKSwiftSettingTextCellModel()
        cellModel.leftMsg = "3-Axis Setting"
        section3List.append(cellModel)
    }

    private func loadSection4Datas() {
        let cellModel = MKSwiftTextFieldCellModel()
        cellModel.index = 0
        cellModel.msg = "Heartbeat Interval"
        cellModel.msgFont = MKFont.font(13)
        cellModel.textPlaceholder = "1 ~ 14400"
        cellModel.textFieldType = .realNumberOnly
        cellModel.maxLength = 5
        cellModel.unit = "Mins"
        section4List.append(cellModel)
    }

    private func loadSection5Datas() {
        let cellModel = MKSwiftTextSwitchCellModel()
        cellModel.index = 0
        cellModel.msg = "Continuity Transfer Function"
        cellModel.msgFont = MKFont.font(13)
        cellModel.noteMsg = "*When the device encounters network disconnection or power failure, whether continue to transfer the data that hadn't been uploaded before when it is connected to the network or powered up again"
        cellModel.noteMsgColor = MKColor.rgb(102, 102, 102)
        section5List.append(cellModel)
    }

    // MARK: - UI

    private func loadSubViews() {
        defaultTitle = "General Settings"
        rightButton.setImage(MKAFSwiftResource.icon(name: "af_slotSaveIcon"), for: .normal)
        view.addSubview(tableView)
        tableView.snp.makeConstraints { make in
            make.left.right.equalTo(0)
            make.top.equalTo(view).offset(MKLayout.topBarHeight)
            make.bottom.equalTo(view).offset(-(MKLayout.safeAreaBottom + 49))
        }
    }
}

// MARK: - UITableViewDelegate
extension MKAFSwiftGeneralController: UITableViewDelegate {

    public func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let actualSection = actualSection(forDisplaySection: indexPath.section)
        if actualSection == 5 {
            let cellModel = section5List[indexPath.row]
            return cellModel.cellHeightWithContentWidth(view.frame.width)
        }
        return 44
    }

    public func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        10
    }

    public func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let header = MKSwiftTableSectionLineHeader.dequeueHeader(with: tableView)
        header.headerModel = headerList[section]
        return header
    }

    public func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let actualSection = actualSection(forDisplaySection: indexPath.section)
        if actualSection == 0 && indexPath.row == 0 {
            //GPS Fix Function Settings
            let vc = MKLoRaSwiftGpsFixSettingsController()
            vc.pageProtocol = MKAFSwiftGpsFixSettingsModel()
            navigationController?.pushViewController(vc, animated: true)
            return
        }
        if actualSection == 1 && indexPath.row == 0 {
            //Bluetooth Broadcast Settings
            let vc = MKLoRaSwiftBleSettingsController()
            let model = MKAFSwiftBleSettingsModel()
            model.settingsController = vc
            vc.pageProtocol = model
            navigationController?.pushViewController(vc, animated: true)
            return
        }
        if actualSection == 2 && indexPath.row == 0 {
            //T&H Settings
            let vc = MKLoRaSwiftTHSettingsController()
            vc.pageProtocol = MKAFSwiftTHSettingsModel()
            navigationController?.pushViewController(vc, animated: true)
            return
        }
        if actualSection == 3 && indexPath.row == 0 {
            //3-Axis Setting
            let vc = MKLoRaSwiftAxisSettingController()
            vc.pageProtocol = MKAFSwiftAxisSettingModel()
            navigationController?.pushViewController(vc, animated: true)
            return
        }
    }
}

// MARK: - UITableViewDataSource
extension MKAFSwiftGeneralController: UITableViewDataSource {

    public func numberOfSections(in tableView: UITableView) -> Int {
        MKAFSwiftConnectModel.shared.isV103Later ? 6 : 4
    }

    public func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let actualSection = actualSection(forDisplaySection: section)
        if actualSection == 0 {
            return section0List.count
        }
        if actualSection == 1 {
            return section1List.count
        }
        if actualSection == 2 {
            return section2List.count
        }
        if actualSection == 3 {
            return section3List.count
        }
        if actualSection == 4 {
            return section4List.count
        }
        if actualSection == 5 {
            return section5List.count
        }
        return 0
    }

    public func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let actualSection = actualSection(forDisplaySection: indexPath.section)
        if actualSection == 0 {
            let cell = MKSwiftSettingTextCell.initCellWithTableView(tableView)
            cell.dataModel = section0List[indexPath.row]
            return cell
        }
        if actualSection == 1 {
            let cell = MKSwiftSettingTextCell.initCellWithTableView(tableView)
            cell.dataModel = section1List[indexPath.row]
            return cell
        }
        if actualSection == 2 {
            let cell = MKSwiftSettingTextCell.initCellWithTableView(tableView)
            cell.dataModel = section2List[indexPath.row]
            return cell
        }
        if actualSection == 3 {
            let cell = MKSwiftSettingTextCell.initCellWithTableView(tableView)
            cell.dataModel = section3List[indexPath.row]
            return cell
        }
        if actualSection == 4 {
            let cell = MKSwiftTextFieldCell.initCellWithTableView(tableView)
            cell.dataModel = section4List[indexPath.row]
            cell.delegate = self
            return cell
        }
        let cell = MKSwiftTextSwitchCell.initCellWithTableView(tableView)
        cell.dataModel = section5List[indexPath.row]
        cell.delegate = self
        return cell
    }
}

// MARK: - MKSwiftTextFieldCellDelegate
/// textField内容发送改变时的回调事件
/// @param index 当前cell所在的index
/// @param value 当前textField的值
extension MKAFSwiftGeneralController: MKSwiftTextFieldCellDelegate {

    public func mkDeviceTextCellValueChanged(_ index: Int, textValue: String) {
        if index == 0 {
            //Heartbeat Interval
            dataModel.interval = textValue
            let cellModel = section4List[0]
            cellModel.textFieldValue = textValue
            return
        }
    }
}

// MARK: - MKSwiftTextSwitchCellDelegate
/// 开关状态发生改变了
/// @param isOn 当前开关状态
/// @param index 当前cell所在的index
extension MKAFSwiftGeneralController: MKSwiftTextSwitchCellDelegate {

    public func MKSwiftTextSwitchCellStatusChanged(isOn: Bool, index: Int) {
        if index == 0 {
            //Continuity Transfer Function
            dataModel.transfer = isOn
            let cellModel = section5List[0]
            cellModel.isOn = isOn
            return
        }
    }
}
