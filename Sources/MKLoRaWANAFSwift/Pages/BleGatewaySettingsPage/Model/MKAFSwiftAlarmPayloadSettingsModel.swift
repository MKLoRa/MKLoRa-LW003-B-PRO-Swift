//
//  MKAFSwiftAlarmPayloadSettingsModel.swift
//  MKLoRaWANAFSwift
//
//  Created by aa on 2026/12/21.
//

import UIKit

import MKBaseSwiftModule
import MKLoRaSwiftCommonModule

/// 报警负载设置页数据模型（对应 OC `MKAFAlarmPayloadSettingsModel`）
public class MKAFSwiftAlarmPayloadSettingsModel: NSObject, MKLoRaSwiftAlarmPayloadSettingsPageProtocol {

    public var isOn: Bool = false

    /// Duplicate Alarm Data Filter 0:No  1:MAC   2:MAC+Data Type 3:MAC+Raw Data
    public var filter: Int = 0

    public var period: String = ""

    private let readQueue = DispatchQueue(label: "GatewayQueue")

    private let semaphore = DispatchSemaphore(value: 0)

    // MARK: - interface

    public func readData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            if !self.readAlarmSwitch() {
                self.operationFailedBlock(with: "Read Alarm Switch Error", block: failedBlock)
                return
            }

            if !self.readDuplicateDataFilter() {
                self.operationFailedBlock(with: "Read Duplicate Data Filter Error", block: failedBlock)
                return
            }

            if !self.readAlarmDuplicateDataCycle() {
                self.operationFailedBlock(with: "Read Alarm Duplicate Data Cycle Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    public func configData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            if !self.validParams() {
                self.operationFailedBlock(with: "Opps！Save failed. Please check the input characters and try again.", block: failedBlock)
                return
            }

            if !self.configAlarmSwitch() {
                self.operationFailedBlock(with: "Config Alarm Switch Error", block: failedBlock)
                return
            }

            if !self.configDuplicateDataFilter() {
                self.operationFailedBlock(with: "Config Duplicate Data Filter Error", block: failedBlock)
                return
            }

            if !self.configAlarmDuplicateDataCycle() {
                self.operationFailedBlock(with: "Config Alarm Duplicate Data Cycle Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    // MARK: - interface

    private func readAlarmSwitch() -> Bool {
        var success = false
        MKAFSwiftInterface.af_readAlarmSwitchStatus(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.isOn = result?["isOn"] as? Bool ?? false
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configAlarmSwitch() -> Bool {
        var success = false
        MKAFSwiftInterface.af_configAlarmSwitchStatus(isOn, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readDuplicateDataFilter() -> Bool {
        var success = false
        MKAFSwiftInterface.af_readAlarmDuplicateDataFilter(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.filter = Int(MKValid.safeString(result?["filter"])) ?? 0
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configDuplicateDataFilter() -> Bool {
        var success = false
        MKAFSwiftInterface.af_configAlarmDuplicateDataFilter(MKAFSwiftDuplicateDataFilter(rawValue: filter) ?? MKAFSwiftDuplicateDataFilter.none,
                                                             sucBlock: {
                                                                 success = true
                                                                 self.semaphore.signal()
                                                             }, failedBlock: { _ in
                                                                 self.semaphore.signal()
                                                             })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readAlarmDuplicateDataCycle() -> Bool {
        var success = false
        MKAFSwiftInterface.af_readAlarmDuplicateDataCycle(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.period = MKValid.safeString(result?["cycle"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configAlarmDuplicateDataCycle() -> Bool {
        var success = false
        MKAFSwiftInterface.af_configAlarmDuplicateDataCycle(Int(period) ?? 0, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    // MARK: - private method

    private func validParams() -> Bool {
        if !MKValid.isStringValid(period) || (Int(period) ?? 0) < 1 || (Int(period) ?? 0) > 5 {
            return false
        }
        return true
    }

    private func operationFailedBlock(with msg: String, block: @escaping (NSError) -> Void) {
        DispatchQueue.main.async {
            let error = NSError(domain: "GatewaySettings",
                                code: -999,
                                userInfo: ["errorInfo": msg])
            block(error)
        }
    }

    // MARK: - MKLoRaSwiftAlarmPayloadSettingsPageProtocol

    public func alarmPayloadSettingsPageSaveIcon() -> UIImage? {
        MKAFSwiftResource.icon(name: "af_slotSaveIcon")
    }

    public func alarmPayloadSettingsPageNavTitleFont() -> UIFont? {
        MKFont.font(15)
    }
}
