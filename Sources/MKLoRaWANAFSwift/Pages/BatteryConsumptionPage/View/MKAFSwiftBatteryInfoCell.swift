//
//  MKAFSwiftBatteryInfoCell.swift
//  MKLoRaWANAFSwift
//
//  Created by aa on 2026/12/21.
//

import UIKit
import SnapKit

import MKBaseSwiftModule
import MKSwiftCustomUI

// MARK: - Model

public class MKAFSwiftBatteryInfoCellModel {

    public var msg: String = ""

    public var workTimes: String = ""

    public var advCount: String = ""

    public var scanTime: String = ""

    public var redIndicateTotalTime: String = ""

    public var greenIndicateTotalTime: String = ""

    public var blueIndicateTotalTime: String = ""

    public var axisSleepTimes: String = ""

    public var axisWakeupTimes: String = ""

    public var loraSendCount: String = ""

    public var loraPowerConsumption: String = ""

    public var batteryPower: String = ""

    public init() {}

    /// 对齐 OC `mk_modelSetWithJSON:`
    public func setValuesWithJSON(_ json: [String: Any]) {
        workTimes = MKValid.safeString(json["workTimes"])
        advCount = MKValid.safeString(json["advCount"])
        scanTime = MKValid.safeString(json["scanTime"])
        redIndicateTotalTime = MKValid.safeString(json["redIndicateTotalTime"])
        greenIndicateTotalTime = MKValid.safeString(json["greenIndicateTotalTime"])
        blueIndicateTotalTime = MKValid.safeString(json["blueIndicateTotalTime"])
        axisSleepTimes = MKValid.safeString(json["axisSleepTimes"])
        axisWakeupTimes = MKValid.safeString(json["axisWakeupTimes"])
        loraSendCount = MKValid.safeString(json["loraSendCount"])
        loraPowerConsumption = MKValid.safeString(json["loraPowerConsumption"])
        batteryPower = MKValid.safeString(json["batteryPower"])
    }
}

// MARK: - Cell

/// 电池电量消耗 Cell（对应 OC `MKAFBatteryInfoCell`）
public class MKAFSwiftBatteryInfoCell: MKSwiftBaseCell {

    public var dataModel: MKAFSwiftBatteryInfoCellModel? {
        didSet {
            updateContent()
        }
    }

    // MARK: - Class Methods

    public class func initCellWithTableView(_ tableView: UITableView) -> MKAFSwiftBatteryInfoCell {
        let identifier = "MKAFSwiftBatteryInfoCellIdenty"

        if let cell = tableView.dequeueReusableCell(withIdentifier: identifier) as? MKAFSwiftBatteryInfoCell {

            return cell

        }

        return MKAFSwiftBatteryInfoCell(style: .default, reuseIdentifier: identifier)
    }

    // MARK: - Initialization

    public override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.addSubview(msgLabel)
        contentView.addSubview(workTimeLabel)
        contentView.addSubview(advCountLabel)
        contentView.addSubview(scanTimeLabel)
        contentView.addSubview(redLightLabel)
        contentView.addSubview(greenLightLabel)
        contentView.addSubview(blueLightLabel)
        contentView.addSubview(axisSleepLabel)
        contentView.addSubview(axisWakeupLabel)
        contentView.addSubview(loraPowerLabel)
        contentView.addSubview(loraSendCountLabel)
        contentView.addSubview(batteryPowerLabel)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Layout

    public override func layoutSubviews() {
        super.layoutSubviews()

        msgLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalToSuperview().offset(10)
            make.height.equalTo(MKFont.font(15).lineHeight)
        }

        workTimeLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(self.msgLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        advCountLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(self.workTimeLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        scanTimeLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(self.advCountLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        redLightLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(self.scanTimeLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        greenLightLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(self.redLightLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        blueLightLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(self.greenLightLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        axisSleepLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(self.blueLightLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        axisWakeupLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(self.axisSleepLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        loraSendCountLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(self.axisWakeupLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        loraPowerLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(self.loraSendCountLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        batteryPowerLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(self.loraPowerLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }
    }

    // MARK: - Private method

    private func updateContent() {
        guard let dataModel = dataModel else { return }

        msgLabel.text = MKValid.safeString(dataModel.msg)
        workTimeLabel.text = MKValid.safeString(dataModel.workTimes) + " s"
        advCountLabel.text = MKValid.safeString(dataModel.advCount) + " times"
        scanTimeLabel.text = MKValid.safeString(dataModel.scanTime) + "s"
        redLightLabel.text = MKValid.safeString(dataModel.redIndicateTotalTime) + "s"
        greenLightLabel.text = MKValid.safeString(dataModel.greenIndicateTotalTime) + "s"
        blueLightLabel.text = MKValid.safeString(dataModel.blueIndicateTotalTime) + "s"
        axisSleepLabel.text = MKValid.safeString(dataModel.axisSleepTimes) + "s"
        axisWakeupLabel.text = MKValid.safeString(dataModel.axisWakeupTimes) + "s"
        loraPowerLabel.text = MKValid.safeString(dataModel.loraPowerConsumption) + " mAS"
        loraSendCountLabel.text = MKValid.safeString(dataModel.loraSendCount) + " times"
        batteryPowerLabel.text = String(format: "%.3f %@",
                                        Double(Int(dataModel.batteryPower) ?? 0) * 0.001,
                                        "mAH")

        setNeedsLayout()
    }

    // MARK: - UI Components

    private lazy var msgLabel: UILabel = {
        let label = UILabel()
        label.textColor = MKColor.defaultText
        label.textAlignment = .left
        label.font = MKFont.font(15)
        return label
    }()

    private lazy var workTimeLabel = fetchValueLabel()

    private lazy var advCountLabel = fetchValueLabel()

    private lazy var scanTimeLabel = fetchValueLabel()

    private lazy var redLightLabel = fetchValueLabel()

    private lazy var greenLightLabel = fetchValueLabel()

    private lazy var blueLightLabel = fetchValueLabel()

    private lazy var axisSleepLabel = fetchValueLabel()

    private lazy var axisWakeupLabel = fetchValueLabel()

    private lazy var loraSendCountLabel = fetchValueLabel()

    private lazy var loraPowerLabel = fetchValueLabel()

    private lazy var batteryPowerLabel = fetchValueLabel()

    private func fetchValueLabel() -> UILabel {
        let label = UILabel()
        label.textColor = MKColor.defaultText
        label.textAlignment = .left
        label.font = MKFont.font(13)
        return label
    }
}
