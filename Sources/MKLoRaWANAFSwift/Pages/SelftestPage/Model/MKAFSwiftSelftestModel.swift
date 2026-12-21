//
//  MKAFSwiftSelftestModel.swift
//  MKLoRaWANAFSwift
//
//  Created by aa on 2026/12/21.
//

import Foundation

import MKBaseSwiftModule
import MKSwiftBleModule

public class MKAFSwiftSelftestModel: NSObject {

    public var thData: String = ""

    public var flash: String = ""

    public var pcbaStatus: String = ""

    /// 0-2.2v  20-3.2v
    public var voltageThreshold: Int = 0

    public var sampleInterval: String = ""

    public var sampleTimes: String = ""

    private let readQueue = DispatchQueue(label: "selftestQueue")

    private let semaphore = DispatchSemaphore(value: 0)

    // MARK: - interface

    public func readData(sucBlock: @escaping () -> Void, failedBlock: @escaping (Error) -> Void) {
        readQueue.async {
            if !self.readPCBAStatus() {
                self.operationFailedBlock(with: "Read PCBA Status Error", block: failedBlock)
                return
            }
            if !self.readSelftestStatus() {
                self.operationFailedBlock(with: "Read Self Test Status Error", block: failedBlock)
                return
            }
            if !self.readNonChargeVoltageThreshold() {
                self.operationFailedBlock(with: "Read Non-Charge Voltage Threshold Error", block: failedBlock)
                return
            }
            if !self.readNonChargeSampleInterval() {
                self.operationFailedBlock(with: "Read Non-Charge Sample Interval Error", block: failedBlock)
                return
            }
            if !self.readNonChargeSampleTimes() {
                self.operationFailedBlock(with: "Read Non-Charge Sample Times Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    public func configData(sucBlock: @escaping () -> Void, failedBlock: @escaping (Error) -> Void) {
        readQueue.async {
            if !self.validParams() {
                self.operationFailedBlock(with: "Opps！Save failed. Please check the input characters and try again.",
                                          block: failedBlock)
                return
            }

            if !self.configNonChargeVoltageThreshold() {
                self.operationFailedBlock(with: "Config Non-Charge Voltage Threshold Error", block: failedBlock)
                return
            }
            if !self.configNonChargeSampleInterval() {
                self.operationFailedBlock(with: "Config Non-Charge Sample Interval Error", block: failedBlock)
                return
            }
            if !self.configNonChargeSampleTimes() {
                self.operationFailedBlock(with: "Config Non-Charge Sample Times Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    // MARK: - interface

    private func readPCBAStatus() -> Bool {
        var success = false
        MKAFSwiftInterface.af_readPCBAStatus(sucBlock: { returnData in
            success = true
            self.pcbaStatus = MKValid.safeString(self.resultDic(returnData)["status"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readSelftestStatus() -> Bool {
        var success = false
        MKAFSwiftInterface.af_readSelftestStatus(sucBlock: { returnData in
            success = true
            let binary = MKSwiftBleSDKAdopter.binaryByhex(MKValid.safeString(self.resultDic(returnData)["status"]))
            self.flash = self.bit(binary, at: 7)
            self.thData = self.bit(binary, at: 6)
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readNonChargeVoltageThreshold() -> Bool {
        var success = false
        MKAFSwiftInterface.af_readLowPowerLoRaVoltageThreshold(sucBlock: { returnData in
            success = true
            self.voltageThreshold = self.integerValue(self.resultDic(returnData)["threshold"]) - 44
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configNonChargeVoltageThreshold() -> Bool {
        var success = false
        MKAFSwiftInterface.af_configLowPowerLoRaVoltageThreshold(voltageThreshold + 44, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readNonChargeSampleInterval() -> Bool {
        var success = false
        MKAFSwiftInterface.af_readLowPowerLoRaMinSampleInterval(sucBlock: { returnData in
            success = true
            self.sampleInterval = MKValid.safeString(self.resultDic(returnData)["interval"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configNonChargeSampleInterval() -> Bool {
        var success = false
        MKAFSwiftInterface.af_configLowPowerLoRaMinSampleInterval(Int(sampleInterval) ?? 0, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readNonChargeSampleTimes() -> Bool {
        var success = false
        MKAFSwiftInterface.af_readLowPowerLoRaSampleTimes(sucBlock: { returnData in
            success = true
            self.sampleTimes = MKValid.safeString(self.resultDic(returnData)["times"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configNonChargeSampleTimes() -> Bool {
        var success = false
        MKAFSwiftInterface.af_configLowPowerLoRaSampleTimes(Int(sampleTimes) ?? 0, sucBlock: {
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
        if voltageThreshold < 0 || voltageThreshold > 20 {
            return false
        }
        if !MKValid.isStringValid(sampleInterval) || (Int(sampleInterval) ?? 0) < 1 || (Int(sampleInterval) ?? 0) > 1440 {
            return false
        }
        if !MKValid.isStringValid(sampleTimes) || (Int(sampleTimes) ?? 0) < 1 || (Int(sampleTimes) ?? 0) > 100 {
            return false
        }

        return true
    }

    private func bit(_ binary: String, at location: Int) -> String {
        guard location >= 0, location < binary.count else {
            return ""
        }
        let index = binary.index(binary.startIndex, offsetBy: location)
        return String(binary[index])
    }

    private func resultDic(_ returnData: Any) -> [String: Any] {
        (returnData as? [String: Any])?["result"] as? [String: Any] ?? [:]
    }

    private func integerValue(_ value: Any?) -> Int {
        if let number = value as? NSNumber {
            return number.intValue
        }
        return Int(MKValid.safeString(value)) ?? 0
    }

    private func operationFailedBlock(with msg: String, block: @escaping (Error) -> Void) {
        DispatchQueue.main.async {
            let error = NSError(domain: "selftest",
                                code: -999,
                                userInfo: ["errorInfo": msg])
            block(error)
        }
    }
}
