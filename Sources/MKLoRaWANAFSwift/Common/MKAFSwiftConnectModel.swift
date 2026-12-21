//
//  MKAFSwiftConnectModel.swift
//  MKLoRaWANAFSwift
//
//  Created by aa on 2026/12/18.
//

import Foundation
import CoreBluetooth

import MKBaseSwiftModule
import MKSwiftBleModule

/// 设备连接模型（对应 OC `MKAFConnectModel`）
public final class MKAFSwiftConnectModel {

    public static let shared = MKAFSwiftConnectModel()

    /// 设备连接的时候是否需要密码
    public private(set) var hasPassword = false

    /// 固件V1.0.3之后新增了部分功能
    public private(set) var isV103Later = false

    /// 设备类型 @"00":LW003-B PRO-A    @"10":LW003-B PRO-B @"20":LW003-B PRO-C
    public private(set) var deviceType = ""

    private let connectQueue = DispatchQueue(label: "com.moko.connectQueue")
    private let semaphore = DispatchSemaphore(value: 0)

    private init() {}

    // MARK: - Public method

    /// 连接设备
    /// - Parameters:
    ///   - peripheral: 设备
    ///   - password: 密码
    ///   - deviceType: @"00":LW003-B PRO-A    @"10":LW003-B PRO-B @"20":LW003-B PRO-C
    ///   - sucBlock: 成功回调
    ///   - failedBlock: 失败回调
    public func connectDevice(_ peripheral: CBPeripheral,
                              password: String,
                              deviceType: String,
                              sucBlock: @escaping () -> Void,
                              failedBlock: @escaping (NSError) -> Void) {
        connectQueue.async {
            var result: [String: Any] = [:]
            if MKValid.isStringValid(password) && password.count == 8 {
                // 有密码登录
                result = self.connectDevice(peripheral, password: password)
                self.hasPassword = true
            } else {
                // 免密登录
                result = self.connectDevice(peripheral)
                self.hasPassword = false
            }

            guard let success = result["success"] as? Bool, success else {
                self.operationFailedMsg(result["msg"] as? String, completeBlock: failedBlock)
                return
            }
            guard self.configDate() else {
                self.operationFailedMsg("Config Date Error", completeBlock: failedBlock)
                return
            }
            guard self.readFirmware() else {
                self.operationFailedMsg("Read Firmware Error", completeBlock: failedBlock)
                return
            }
            self.deviceType = deviceType
            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    // MARK: - Interface

    private func connectDevice(_ peripheral: CBPeripheral, password: String) -> [String: Any] {
        var connectResult: [String: Any] = [:]
        MKAFSwiftCentralManager.shared.connectPeripheral(peripheral, password: password, sucBlock: { _ in
            connectResult = ["success": true]
            self.semaphore.signal()
        }, failedBlock: { error in
            connectResult = [
                "success": false,
                "msg": MKValid.safeString((error as NSError).userInfo["errorInfo"])
            ]
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return connectResult
    }

    private func connectDevice(_ peripheral: CBPeripheral) -> [String: Any] {
        var connectResult: [String: Any] = [:]
        MKAFSwiftCentralManager.shared.connectPeripheral(peripheral, sucBlock: { _ in
            connectResult = ["success": true]
            self.semaphore.signal()
        }, failedBlock: { error in
            connectResult = [
                "success": false,
                "msg": MKValid.safeString((error as NSError).userInfo["errorInfo"])
            ]
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return connectResult
    }

    private func configDate() -> Bool {
        var success = false
        let recordTime = UInt(Date().timeIntervalSince1970)
        MKAFSwiftInterface.af_configDeviceTime(recordTime, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readFirmware() -> Bool {
        var success = false
        MKAFSwiftInterface.af_readFirmware(sucBlock: { returnData in
            success = true
            let dic = returnData as? [String: Any]
            let resultDic = dic?["result"] as? [String: Any]
            let firmware = (resultDic?["firmware"] as? String) ?? ""
            self.isV103Later = self.isFirmwareVersion(firmware, newerThan: "1.0.3")
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    // MARK: - Private method

    private func operationFailedMsg(_ msg: String?, completeBlock: @escaping (NSError) -> Void) {
        DispatchQueue.main.async {
            MKAFSwiftCentralManager.shared.disconnect()
            let error = NSError(domain: "connectDevice",
                                code: -999,
                                userInfo: ["errorInfo": MKValid.safeString(msg)])
            completeBlock(error)
        }
    }

    private func isFirmwareVersion(_ firmware: String, newerThan targetVersion: String) -> Bool {
        // 1. 去掉前缀 "V" 和空格，只保留数字和点
        var versionStr = firmware.replacingOccurrences(of: "V", with: "")
        versionStr = versionStr.trimmingCharacters(in: .whitespaces)

        let currentParts = versionStr.components(separatedBy: ".")
        let targetParts = targetVersion.components(separatedBy: ".")

        let maxCount = max(currentParts.count, targetParts.count)

        for i in 0..<maxCount {
            let current = (i < currentParts.count) ? (Int(currentParts[i]) ?? 0) : 0
            let target = (i < targetParts.count) ? (Int(targetParts[i]) ?? 0) : 0

            if current > target { return true }
            if current < target { return false }
        }
        return false // 相等，不算“之后”
    }
}
