//
//  MKAFSwiftOnOffSettingsModelV103.swift
//  MKLoRaWANAFSwift
//
//  Created by aa on 2026/12/21.
//

import Foundation

import MKBaseSwiftModule

public class MKAFSwiftOnOffSettingsModelV103: NSObject {

    public var offByButton: Bool = false

    public var shutDown: Bool = false

    public var autoPowerOn: Bool = false

    /// 0: DC Cable 1:External Solar Panel with DC Connector
    public var powerType: Int = 0

    /// 0: DC Priority 1: Self-Powered Solar Priority(LW003-B PRO-C)
    public var chargePriority: Int = 0

    /// 0: 5% 1: 10% 2: 20% 3: 30%(LW003-B PRO-C)
    public var minBatteryLevel: Int = 0

    private let readQueue = DispatchQueue(label: "BleSettingsQueue")

    private let semaphore = DispatchSemaphore(value: 0)

    // MARK: - interface

    public func readData(sucBlock: @escaping () -> Void, failedBlock: @escaping (Error) -> Void) {
        readQueue.async {
            if !self.readOFFByButton() {
                self.operationFailedBlock(with: "Read OFF By Button Error", block: failedBlock)
                return
            }
            if !self.readShutDownPayload() {
                self.operationFailedBlock(with: "Read Shut-Down Payload Error", block: failedBlock)
                return
            }
            if !self.readAutoPowerOn() {
                self.operationFailedBlock(with: "Read Auto Power-on Error", block: failedBlock)
                return
            }
            if !self.readPowerType() {
                self.operationFailedBlock(with: "Read Power Type Error", block: failedBlock)
                return
            }
            if MKAFSwiftConnectModel.shared.deviceType == "20" {
                // LW003-B PRO-C
                if !self.readChargePriority() {
                    self.operationFailedBlock(with: "Read Charge Priority Error", block: failedBlock)
                    return
                }
                if !self.readMinBatteryLevel() {
                    self.operationFailedBlock(with: "Read Min Battery Level Error", block: failedBlock)
                    return
                }
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    public func configData(sucBlock: @escaping () -> Void, failedBlock: @escaping (Error) -> Void) {
        readQueue.async {
            if !self.configOffByButton() {
                self.operationFailedBlock(with: "Config OFF By Button Error", block: failedBlock)
                return
            }
            if !self.configShutDownPayload() {
                self.operationFailedBlock(with: "Config Shut-Down Payload Error", block: failedBlock)
                return
            }
            if !self.configAutoPowerOn() {
                self.operationFailedBlock(with: "Config Auto Power-on Error", block: failedBlock)
                return
            }
            if !self.configPowerType() {
                self.operationFailedBlock(with: "Config Power Type Error", block: failedBlock)
                return
            }
            if MKAFSwiftConnectModel.shared.deviceType == "20" {
                // LW003-B PRO-C
                if !self.configChargePriority() {
                    self.operationFailedBlock(with: "Config Charge Priority Error", block: failedBlock)
                    return
                }
                if !self.configMinBatteryLevel() {
                    self.operationFailedBlock(with: "Config Min Battery Level Error", block: failedBlock)
                    return
                }
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    // MARK: - interface

    private func readOFFByButton() -> Bool {
        var success = false
        MKAFSwiftInterface.af_readTurnOffDeviceByButtonStatus(sucBlock: { returnData in
            success = true
            self.offByButton = self.boolValue(self.resultDic(returnData)["isOn"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configOffByButton() -> Bool {
        var success = false
        MKAFSwiftInterface.af_configTurnOffDeviceByButtonStatus(offByButton, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readShutDownPayload() -> Bool {
        var success = false
        MKAFSwiftInterface.af_readShutDownPayloadStatus(sucBlock: { returnData in
            success = true
            self.shutDown = self.boolValue(self.resultDic(returnData)["isOn"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configShutDownPayload() -> Bool {
        var success = false
        MKAFSwiftInterface.af_configShutDownPayloadStatus(shutDown, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readAutoPowerOn() -> Bool {
        var success = false
        MKAFSwiftInterface.af_readAutoPowerOnAfterCharging(sucBlock: { returnData in
            success = true
            self.autoPowerOn = self.boolValue(self.resultDic(returnData)["isOn"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configAutoPowerOn() -> Bool {
        var success = false
        MKAFSwiftInterface.af_configAutoPowerOnAfterCharging(autoPowerOn, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    // MARK: - 新增接口

    private func readPowerType() -> Bool {
        var success = false
        MKAFSwiftInterface.af_readDCPortPowerType(sucBlock: { returnData in
            success = true
            self.powerType = self.integerValue(self.resultDic(returnData)["type"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configPowerType() -> Bool {
        var success = false
        let type = MKAFSwiftDCPortPowerType(rawValue: powerType) ?? .cable
        MKAFSwiftInterface.af_configDCPortPowerType(type, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readChargePriority() -> Bool {
        var success = false
        MKAFSwiftInterface.af_readChargingPriority(sucBlock: { returnData in
            success = true
            self.chargePriority = self.integerValue(self.resultDic(returnData)["priority"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configChargePriority() -> Bool {
        var success = false
        let priority = MKAFSwiftChargingPriority(rawValue: chargePriority) ?? .dc
        MKAFSwiftInterface.af_configChargingPriority(priority, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readMinBatteryLevel() -> Bool {
        var success = false
        MKAFSwiftInterface.af_readMinBatteryLevel(sucBlock: { returnData in
            success = true
            self.minBatteryLevel = self.integerValue(self.resultDic(returnData)["level"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configMinBatteryLevel() -> Bool {
        var success = false
        let level = MKAFSwiftMinBatteryLevel(rawValue: minBatteryLevel) ?? .level5
        MKAFSwiftInterface.af_configMinBatteryLevel(level, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    // MARK: - private method

    private func operationFailedBlock(with msg: String, block: @escaping (Error) -> Void) {
        DispatchQueue.main.async {
            let error = NSError(domain: "BleSettingsParams",
                                code: -999,
                                userInfo: ["errorInfo": msg])
            block(error)
        }
    }

    private func resultDic(_ returnData: Any) -> [String: Any] {
        (returnData as? [String: Any])?["result"] as? [String: Any] ?? [:]
    }

    private func boolValue(_ value: Any?) -> Bool {
        if let boolValue = value as? Bool {
            return boolValue
        }
        if let number = value as? NSNumber {
            return number.boolValue
        }
        return MKValid.safeString(value) == "1"
    }

    private func integerValue(_ value: Any?) -> Int {
        if let number = value as? NSNumber {
            return number.intValue
        }
        return Int(MKValid.safeString(value)) ?? 0
    }
}
