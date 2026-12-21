//
//  MKAFSwiftUpdateModel.swift
//  MKLoRaWANAFSwift
//
//  Created by aa on 2026/12/21.
//

import Foundation
import CoreBluetooth

import MKLoRaSwiftCommonModule

/// 固件升级页面数据模型（对应 OC `MKAFUpdateModel`）
public class MKAFSwiftUpdateModel: NSObject, MKLoRaSwiftUpdatePageProtocol {

    // MARK: - MKLoRaSwiftUpdatePageProtocol

    public func mk_lora_update_useDFUWapper() -> Bool {
        false
    }

    public func mk_lora_update_peripheral() -> CBPeripheral? {
        MKAFSwiftCentralManager.shared.peripheral()
    }

    public func mk_lora_update_startDfuNotificationName() -> String? {
        "mk_af_startDfuProcessNotification"
    }

    public func mk_lora_update_centralManagerDealloc() {
        MKAFSwiftCentralManager.sharedDealloc()
    }

    public func mk_lora_update_cleanUpAfterUpdate() {
        MKAFSwiftCentralManager.sharedDealloc()
        NotificationCenter.default.post(name: .mk_af_centralDeallocNotification, object: nil)
    }
}
