//
//  MKAFSwiftInterface.swift
//  MKLoRaWANAFSwiftSDK
//
//  Created by aa on 2026/12/21.
//

import Foundation
@preconcurrency import CoreBluetooth

/// AF SDK 对外接口（对应 OC `MKAFInterface`）
///
/// OC `MKAFInterface.h/.m` 中只有读取/通用类接口，因此：
/// - 读接口（179 个，设备信息、系统参数、电池、蓝牙参数、模式参数、扫描过滤、
///   LoRaWAN、辅助功能、扫描参数、定位参数）：全部在 `MKAFSwiftInterface+Read.swift`
/// - 配置写入接口（对应 OC `MKAFInterface+MKAFConfig`）：`MKAFSwiftInterface+Config.swift`
///
/// 读接口调用方式：
/// `MKAFSwiftInterface.af_readXxx(sucBlock:failedBlock:)`
///
/// 写接口调用方式：
/// `MKAFSwiftInterface.af_configXxx(...sucBlock:failedBlock:)`
///
/// 成功回调返回 `[String: Any]`（`msg` / `code` / `result`），其中 `result` 为解析后的数据字典，
/// 具体字段见各方法注释（与 OC 头文件保持一致）。
public class MKAFSwiftInterface {

    private init() {}

    // MARK: - Connect

    /// Connect device function.（对应 OC `- connectPeripheral:password:sucBlock:failedBlock:`）
    /// - Parameters:
    ///   - peripheral: peripheral
    ///   - password: Device connection password,8 characters long ascii code
    ///   - sucBlock: Success callback
    ///   - failedBlock: Failure callback
    static func connect(_ peripheral: CBPeripheral?,
                        password: String,
                        sucBlock: @escaping (CBPeripheral) -> Void,
                        failedBlock: @escaping (Error) -> Void) {
        MKAFSwiftCentralManager.shared.connectPeripheral(peripheral,
                                                         password: password,
                                                         sucBlock: sucBlock,
                                                         failedBlock: failedBlock)
    }

    /// Connect device function.（对应 OC `- connectPeripheral:sucBlock:failedBlock:`）
    /// - Parameters:
    ///   - peripheral: peripheral
    ///   - sucBlock: Success callback
    ///   - failedBlock: Failure callback
    static func connect(_ peripheral: CBPeripheral?,
                        sucBlock: @escaping (CBPeripheral) -> Void,
                        failedBlock: @escaping (Error) -> Void) {
        MKAFSwiftCentralManager.shared.connectPeripheral(peripheral,
                                                         sucBlock: sucBlock,
                                                         failedBlock: failedBlock)
    }

    /// Disconnect device.（对应 OC `- disconnect`）
    static func disconnect() {
        MKAFSwiftCentralManager.shared.disconnect()
    }
}
