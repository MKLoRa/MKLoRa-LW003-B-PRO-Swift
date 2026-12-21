//
//  CBPeripheral+MKAFSwiftAdd.swift
//  MKLoRaWANAFSwiftSDK
//
//  Created by aa on 2026/12/18.
//

import Foundation
@preconcurrency import CoreBluetooth

// MARK: - 关联对象 key

private var mk_af_manufacturerKey: UInt8 = 0
private var mk_af_seriesNumberKey: UInt8 = 0
private var mk_af_deviceModelKey: UInt8 = 0
private var mk_af_hardwareKey: UInt8 = 0
private var mk_af_softwareKey: UInt8 = 0
private var mk_af_firmwareKey: UInt8 = 0

private var mk_af_passwordKey: UInt8 = 0
private var mk_af_disconnectTypeKey: UInt8 = 0
private var mk_af_customKey: UInt8 = 0
private var mk_af_storageDataKey: UInt8 = 0
private var mk_af_logKey: UInt8 = 0

private var mk_af_passwordNotifySuccessKey: UInt8 = 0
private var mk_af_disconnectTypeNotifySuccessKey: UInt8 = 0
private var mk_af_customNotifySuccessKey: UInt8 = 0

// MARK: - CBPeripheral + AF 特征管理

public extension CBPeripheral {

    // MARK: - 系统信息特征

    /// R
    var mk_af_manufacturer: CBCharacteristic? {
        objc_getAssociatedObject(self, &mk_af_manufacturerKey) as? CBCharacteristic
    }

    /// R
    var mk_af_deviceModel: CBCharacteristic? {
        objc_getAssociatedObject(self, &mk_af_deviceModelKey) as? CBCharacteristic
    }

    /// R
    var mk_af_seriesNumber: CBCharacteristic? {
        objc_getAssociatedObject(self, &mk_af_seriesNumberKey) as? CBCharacteristic
    }

    /// R
    var mk_af_hardware: CBCharacteristic? {
        objc_getAssociatedObject(self, &mk_af_hardwareKey) as? CBCharacteristic
    }

    /// R
    var mk_af_software: CBCharacteristic? {
        objc_getAssociatedObject(self, &mk_af_softwareKey) as? CBCharacteristic
    }

    /// R
    var mk_af_firmware: CBCharacteristic? {
        objc_getAssociatedObject(self, &mk_af_firmwareKey) as? CBCharacteristic
    }

    // MARK: - custom

    /// W/N
    var mk_af_password: CBCharacteristic? {
        objc_getAssociatedObject(self, &mk_af_passwordKey) as? CBCharacteristic
    }

    /// N
    var mk_af_disconnectType: CBCharacteristic? {
        objc_getAssociatedObject(self, &mk_af_disconnectTypeKey) as? CBCharacteristic
    }

    /// W/N
    var mk_af_custom: CBCharacteristic? {
        objc_getAssociatedObject(self, &mk_af_customKey) as? CBCharacteristic
    }

    /// N
    var mk_af_storageData: CBCharacteristic? {
        objc_getAssociatedObject(self, &mk_af_storageDataKey) as? CBCharacteristic
    }

    /// N
    var mk_af_log: CBCharacteristic? {
        objc_getAssociatedObject(self, &mk_af_logKey) as? CBCharacteristic
    }

    // MARK: - 特征更新

    /// 发现服务后，更新对应服务下的特征
    func mk_af_updateCharacter(with service: CBService) {
        guard let characteristicList = service.characteristics else { return }
        if service.uuid == CBUUID(string: "180A") {
            // 设备信息
            for characteristic in characteristicList {
                switch characteristic.uuid {
                case CBUUID(string: "2A24"):
                    objc_setAssociatedObject(self, &mk_af_deviceModelKey, characteristic, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                case CBUUID(string: "2A25"):
                    objc_setAssociatedObject(self, &mk_af_seriesNumberKey, characteristic, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                case CBUUID(string: "2A26"):
                    objc_setAssociatedObject(self, &mk_af_firmwareKey, characteristic, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                case CBUUID(string: "2A27"):
                    objc_setAssociatedObject(self, &mk_af_hardwareKey, characteristic, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                case CBUUID(string: "2A28"):
                    objc_setAssociatedObject(self, &mk_af_softwareKey, characteristic, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                case CBUUID(string: "2A29"):
                    objc_setAssociatedObject(self, &mk_af_manufacturerKey, characteristic, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                default:
                    break
                }
            }
            return
        }
        if service.uuid == CBUUID(string: "AA00") {
            // 自定义
            for characteristic in characteristicList {
                switch characteristic.uuid {
                case CBUUID(string: "AA00"):
                    objc_setAssociatedObject(self, &mk_af_passwordKey, characteristic, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                    setNotifyValue(true, for: characteristic)
                case CBUUID(string: "AA01"):
                    objc_setAssociatedObject(self, &mk_af_disconnectTypeKey, characteristic, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                    setNotifyValue(true, for: characteristic)
                case CBUUID(string: "AA02"):
                    objc_setAssociatedObject(self, &mk_af_customKey, characteristic, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                    setNotifyValue(true, for: characteristic)
                case CBUUID(string: "AA04"):
                    objc_setAssociatedObject(self, &mk_af_logKey, characteristic, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                case CBUUID(string: "AA05"):
                    objc_setAssociatedObject(self, &mk_af_storageDataKey, characteristic, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                default:
                    break
                }
            }
            return
        }
    }

    /// 监听通知成功的回调
    func mk_af_updateCurrentNotifySuccess(_ characteristic: CBCharacteristic) {
        switch characteristic.uuid {
        case CBUUID(string: "AA00"):
            objc_setAssociatedObject(self, &mk_af_passwordNotifySuccessKey, true, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        case CBUUID(string: "AA01"):
            objc_setAssociatedObject(self, &mk_af_disconnectTypeNotifySuccessKey, true, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        case CBUUID(string: "AA02"):
            objc_setAssociatedObject(self, &mk_af_customNotifySuccessKey, true, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        default:
            break
        }
    }

    /// 是否已经可以正常通信
    func mk_af_connectSuccess() -> Bool {
        let customSuccess = (objc_getAssociatedObject(self, &mk_af_customNotifySuccessKey) as? Bool) ?? false
        let passwordSuccess = (objc_getAssociatedObject(self, &mk_af_passwordNotifySuccessKey) as? Bool) ?? false
        let disconnectTypeSuccess = (objc_getAssociatedObject(self, &mk_af_disconnectTypeNotifySuccessKey) as? Bool) ?? false
        guard customSuccess, passwordSuccess, disconnectTypeSuccess else {
            return false
        }
        guard mk_af_manufacturer != nil,
              mk_af_deviceModel != nil,
              mk_af_hardware != nil,
              mk_af_software != nil,
              mk_af_firmware != nil else {
            return false
        }
        guard mk_af_password != nil,
              mk_af_disconnectType != nil,
              mk_af_custom != nil,
              mk_af_log != nil,
              mk_af_storageData != nil else {
            return false
        }
        return true
    }

    /// 断开连接后清空缓存的特征
    func mk_af_setNil() {
        objc_setAssociatedObject(self, &mk_af_manufacturerKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        objc_setAssociatedObject(self, &mk_af_seriesNumberKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        objc_setAssociatedObject(self, &mk_af_deviceModelKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        objc_setAssociatedObject(self, &mk_af_hardwareKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        objc_setAssociatedObject(self, &mk_af_softwareKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        objc_setAssociatedObject(self, &mk_af_firmwareKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)

        objc_setAssociatedObject(self, &mk_af_passwordKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        objc_setAssociatedObject(self, &mk_af_disconnectTypeKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        objc_setAssociatedObject(self, &mk_af_customKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        objc_setAssociatedObject(self, &mk_af_storageDataKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        objc_setAssociatedObject(self, &mk_af_logKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)

        objc_setAssociatedObject(self, &mk_af_passwordNotifySuccessKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        objc_setAssociatedObject(self, &mk_af_disconnectTypeNotifySuccessKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        objc_setAssociatedObject(self, &mk_af_customNotifySuccessKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
    }
}
