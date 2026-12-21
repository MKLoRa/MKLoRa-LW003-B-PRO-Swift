//
//  MKAFSwiftDefines.swift
//  MKLoRaWANAFSwiftSDK
//
//  Created by aa on 2026/12/18.
//

import Foundation

// MARK: - 通知名

public extension Notification.Name {

    /// 设备连接状态变化通知
    static let mk_af_peripheralConnectStateChangedNotification =
        Notification.Name("mk_af_peripheralConnectStateChangedNotification")

    /// 蓝牙中心状态变化通知
    static let mk_af_centralManagerStateChangedNotification =
        Notification.Name("mk_af_centralManagerStateChangedNotification")

    /// 设备断开连接的类型通知
    static let mk_af_deviceDisconnectTypeNotification =
        Notification.Name("mk_af_deviceDisconnectTypeNotification")
}

// MARK: - MKAFCentralManager

/// 设备连接状态（对应 OC `mk_af_centralConnectStatus`）
public enum MKAFSwiftCentralConnectStatus: Int, Sendable {
    /// 未知状态
    case unknow = 0
    /// 正在连接
    case connecting
    /// 连接成功
    case connected
    /// 连接失败
    case connectedFailed
    case disconnect
}

/// 蓝牙中心状态（对应 OC `mk_af_centralManagerStatus`）
public enum MKAFSwiftCentralManagerStatus: Int, Sendable {
    /// 不可用
    case unable = 0
    /// 可用状态
    case enable
}

/// GPS 定位策略（对应 OC `mk_af_gpsFixStrategy`）
public enum MKAFSwiftGPSFixStrategy: Int, Sendable {
    /// No Report
    case noReport = 0
    /// Periodic Report
    case periodic
    /// Timing Report
    case timing
    /// Motion Report
    case motion
    /// Report With Ble Payload
    case reportWithBlePayload
}

/// 重新上电后的默认工作模式（对应 OC `mk_af_repoweredDefaultMode`）
public enum MKAFSwiftRepoweredDefaultMode: Int, Sendable {
    /// Off mode
    case offMode = 0
    /// On mode
    case onMode
    /// Revert To Last Mode
    case revertToLastMode
}

/// 低电提示百分比（对应 OC `mk_af_lowPowerPrompt`）
public enum MKAFSwiftLowPowerPrompt: Int, Sendable {
    case tenPercent = 0
    case twentyPercent
    case thirtyPercent
    case fortyPercent
    case fiftyPercent
}

/// 运动检测状态（对应 OC `mk_af_detectionStatus`）
public enum MKAFSwiftDetectionStatus: Int, Sendable {
    case noMotionDetected = 0
    case motionDetected
    case all
}

/// 传感器灵敏度（对应 OC `mk_af_sensorSensitivity`）
public enum MKAFSwiftSensorSensitivity: Int, Sendable {
    case low = 0
    case medium
    case high
    case all
}

/// 门磁状态（对应 OC `mk_af_doorStatus`）
public enum MKAFSwiftDoorStatus: Int, Sendable {
    case close = 0
    case open
    case all
}

/// 延迟响应状态（对应 OC `mk_af_delayResponseStatus`）
public enum MKAFSwiftDelayResponseStatus: Int, Sendable {
    case low = 0
    case medium
    case high
    case all
}

/// LoRaWAN 频段（对应 OC `mk_af_loraWanRegion`）
public enum MKAFSwiftLoRaWANRegion: Int, Sendable {
    case as923 = 0
    case au915
    case eu868
    case kr920
    case in865
    case us915
    case ru864
    case as923_1
    case as923_2
    case as923_3
    case as923_4
}

/// LoRaWAN 入网方式（对应 OC `mk_af_loraWanModem`）
public enum MKAFSwiftLoRaWANModem: Int, Sendable {
    case abp = 0
    case otaa
}

/// LoRaWAN Class 类型（对应 OC `mk_af_loraWanClassType`）
public enum MKAFSwiftLoRaWANClassType: Int, Sendable {
    /// Class A.
    case classA = 0
    /// Class C.
    case classC
}

/// LoRaWAN 消息类型（对应 OC `mk_af_messageType`）
public enum MKAFSwiftMessageType: Int, Sendable {
    /// Unconfirmed.
    case unconfirmed = 0
    /// Confirmed.
    case confirmed
}

/// 数据保留策略（对应 OC `mk_af_dataRetentionStrategy`）
public enum MKAFSwiftDataRetentionStrategy: Int, Sendable {
    /// Current Cycle Priority.
    case currentCyclePriority = 0
    /// Next Cycle Priority.
    case nextCyclePriority
}

/// 上报数据最大长度（对应 OC `mk_af_reportDataMaxLengthType`）
public enum MKAFSwiftReportDataMaxLengthType: Int, Sendable {
    /// Level 1(115 Bytes).
    case level1 = 0
    /// Level 2(242 Bytes).
    case level2
}

/// 扫描上报策略（对应 OC `mk_af_scanReportStrategy`）
public enum MKAFSwiftScanReportStrategy: Int, Sendable {
    /// No Scan & No Report
    case close = 0
    /// Timing Scan & Immediately Report
    case timingScanImmediatelyReport
    /// Periodic Scan & Immediately Report
    case periodicScanImmediatelyReport
    /// Scan Always On & Periodic Report
    case scanAlwaysOnPeriodicReport
    /// Periodic Scan & Periodic Report
    case periodicScanPeriodicReport
    /// Scan Always On & Timing Report
    case scanAlwaysOnTimingReport
    /// Timing Scan & Timing Report
    case timingScanTimingReport
    /// Periodic Scan & Timing Report
    case periodicScanTimingReport
}

/// 按其他条件过滤（对应 OC `mk_af_filterByOther`）
public enum MKAFSwiftFilterByOther: Int, Sendable {
    /// Filter by A condition.
    case a = 0
    /// Filter by A & B condition.
    case ab
    /// Filter by A | B condition.
    case aOrB
    /// Filter by A & B & C condition.
    case abc
    /// Filter by (A & B) | C condition.
    case abOrC
    /// Filter by A | B | C condition.
    case aOrBOrC
}

/// 蓝牙发射功率（对应 OC `mk_af_txPower`）
public enum MKAFSwiftTxPower: Int, Sendable {
    /// RadioTxPower:-40dBm
    case neg40dBm = 0
    /// -20dBm
    case neg20dBm
    /// -16dBm
    case neg16dBm
    /// -12dBm
    case neg12dBm
    /// -8dBm
    case neg8dBm
    /// -4dBm
    case neg4dBm
    /// 0dBm
    case zero0dBm
    /// 2dBm
    case two2dBm
    /// 3dBm
    case three3dBm
    /// 4dBm
    case four4dBm
    /// 5dBm
    case five5dBm
    /// 6dBm
    case six6dBm
    /// 7dBm
    case seven7dBm
    /// 8dBm
    case eight8dBm
}

/// 重复数据过滤（对应 OC `mk_af_duplicateDataFilter`）
public enum MKAFSwiftDuplicateDataFilter: Int, Sendable {
    /// None
    case none = 0
    /// MAC
    case mac
    /// MAC+Data Type
    case macAndDataType
    /// MAC+Raw Data
    case macAndRawData
}

/// PHY 模式（对应 OC `mk_af_PHYMode`）
public enum MKAFSwiftPHYMode: Int, Sendable {
    /// 1M PHY (BLE 4.x)
    case ble4 = 0
    /// 1M PHY (BLE 5)
    case ble5
    /// 1M PHY (BLE 4.x + BLE 5)
    case ble4AndBle5
    /// Coded PHY(BLE 5)
    case codedBle5
}

/// 过滤条件之间的关系（对应 OC `mk_af_filterRelationship`）
public enum MKAFSwiftFilterRelationship: Int, Sendable {
    case null = 0
    case mac
    case advName
    case rawData
    case advNameAndRawData
    case macAndAdvNameAndRawData
    case advNameOrRawData
}

/// 按 TLM 版本过滤（对应 OC `mk_af_filterByTLMVersion`）
public enum MKAFSwiftFilterByTLMVersion: Int, Sendable {
    /// Do not filter data.
    case null = 0
    /// Unencrypted TLM data.
    case version0
    /// Encrypted TLM data.
    case version1
}

/// NanoBeacon 广播类型（对应 OC `mk_af_nanoBeaconAdvType`）
public enum MKAFSwiftNanoBeaconAdvType: Int, Sendable {
    case all = 0
    case norma
    case trigger
}

/// NanoBeacon 触发状态（对应 OC `mk_af_nanoBeaconTriggerStatus`）
public enum MKAFSwiftNanoBeaconTriggerStatus: Int, Sendable {
    case all = 0
    case no
    case cutOff
    case button
    case btnAndCutOff
}

/// 充电优先级（对应 OC `mk_af_charingPriority`）
public enum MKAFSwiftCharingPriority: Int, Sendable {
    case dc = 0
    case solar
}

/// 最低电量等级（对应 OC `mk_af_minBatteryLevel`）
public enum MKAFSwiftMinBatteryLevel: Int, Sendable {
    case level5 = 0
    case level10
    case level20
    case level30
}

/// DC 端口供电类型（对应 OC `mk_af_dcPortPowerType`）
public enum MKAFSwiftDCPortPowerType: Int, Sendable {
    /// DC Cable
    case cable = 0
    /// External Solar Panel with DC Connector
    case external
}

// MARK: - 类型别名（保持 OC 前缀大写写法，便于与接口层一致）

public typealias MKAFSwiftChargingPriority = MKAFSwiftCharingPriority

public typealias MKAFSwiftGpsFixStrategy = MKAFSwiftGPSFixStrategy

public typealias MKAFSwiftBXPACCContentProtocol = MKAFSwiftBxpACCContentProtocol

public typealias MKAFSwiftBXPTHContentProtocol = MKAFSwiftBxpTHContentProtocol

public typealias MKAFSwiftBXPDeviceInfoContentProtocol = MKAFSwiftBxpDeviceInfoContentProtocol

public typealias MKAFSwiftBXPTagContentProtocol = MKAFSwiftBxpTagContentProtocol

public typealias MKAFSwiftBXPTofContentProtocol = MKAFSwiftBxpTofContentProtocol

public typealias MKAFSwiftBXPPirContentProtocol = MKAFSwiftBxpPirContentProtocol

public typealias MKAFSwiftBXPBeaconContentProtocol = MKAFSwiftBxpBeaconContentProtocol

public typealias MKAFSwiftBXPButtonContentProtocol = MKAFSwiftBxpButtonContentProtocol

// MARK: - 协议

/// 扫描时间点（对应 OC `mk_af_scanTimePointProtocol`）
public protocol MKAFSwiftScanTimePointProtocol: AnyObject {
    /// 0~23
    var hour: Int { get set }
    /// 0:00   1:10   2:20   3:30    4:40   5:50
    var minuteGear: Int { get set }
}

/// 定时模式上报时间点（对应 OC `mk_af_timingModeReportingTimePointProtocol`）
public protocol MKAFSwiftTimingModeReportingTimePointProtocol: AnyObject {
    /// 0~23
    var hour: Int { get set }
    /// 0-59
    var minuteGear: Int { get set }
}

/// 运动模式事件（对应 OC `mk_af_motionModeEventsProtocol`）
public protocol MKAFSwiftMotionModeEventsProtocol: AnyObject {
    var notifyEventOnStart: Bool { get set }
    var fixOnStart: Bool { get set }
    var notifyEventInTrip: Bool { get set }
    var fixInTrip: Bool { get set }
    var notifyEventOnEnd: Bool { get set }
    var fixOnEnd: Bool { get set }
}

/// BLE 过滤原始数据（对应 OC `mk_af_BLEFilterRawDataProtocol`）
public protocol MKAFSwiftBLEFilterRawDataProtocol: AnyObject {
    /// The currently filtered data type, refer to the definition of different Bluetooth data types by the
    /// International Bluetooth Organization, 1 byte of hexadecimal data
    var dataType: String { get set }
    /// Data location to start filtering.
    var minIndex: Int { get set }
    /// Data location to end filtering.
    var maxIndex: Int { get set }
    /// The currently filtered content. If minIndex==0,maxIndex must be 0.The data length should be
    /// maxIndex-minIndex, if maxIndex=0&&minIndex==0, the item length is not checked whether it meets the
    /// requirements.MAX length:29 Bytes
    var rawData: String { get set }
}

// MARK: - ***********************Content Protocol************************

/// 基础广播内容（对应 OC `mk_af_baseContentProtocol`）
public protocol MKAFSwiftBaseContentProtocol: AnyObject {
    /// YES:Report.     NO:Not Reported.
    var macAddress: Bool { get set }
    var rssi: Bool { get set }
    var timestamp: Bool { get set }
    var advertising: Bool { get set }
    var response: Bool { get set }
}

/// iBeacon 广播内容（对应 OC `mk_af_beaconContentProtocol`）
public protocol MKAFSwiftBeaconContentProtocol: MKAFSwiftBaseContentProtocol {
    var uuid: Bool { get set }
    var major: Bool { get set }
    var minor: Bool { get set }
    /// Measured RSSI@1M
    var measured: Bool { get set }
}

/// UID 广播内容（对应 OC `mk_af_uidContentProtocol`）
public protocol MKAFSwiftUIDContentProtocol: MKAFSwiftBaseContentProtocol {
    /// RSSI@0M
    var measured: Bool { get set }
    var namespaceID: Bool { get set }
    var instanceID: Bool { get set }
}

/// URL 广播内容（对应 OC `mk_af_urlContentProtocol`）
public protocol MKAFSwiftURLContentProtocol: MKAFSwiftBaseContentProtocol {
    /// RSSI@0M
    var measured: Bool { get set }
    var url: Bool { get set }
}

/// TLM 广播内容（对应 OC `mk_af_tlmContentProtocol`）
public protocol MKAFSwiftTLMContentProtocol: MKAFSwiftBaseContentProtocol {
    var version: Bool { get set }
    var battery: Bool { get set }
    var temperature: Bool { get set }
    /// 对应 OC `ADV_CNT`
    var advCnt: Bool { get set }
    /// 对应 OC `SEC_CNT`
    var secCnt: Bool { get set }
}

/// BXP Beacon 广播内容（对应 OC `mk_af_bxpBeaconContentProtocol`）
public protocol MKAFSwiftBxpBeaconContentProtocol: MKAFSwiftBeaconContentProtocol {
    var txPower: Bool { get set }
    var advInterval: Bool { get set }
}

/// BXP DeviceInfo 广播内容（对应 OC `mk_af_bxpDeviceInfoContentProtocol`）
public protocol MKAFSwiftBxpDeviceInfoContentProtocol: MKAFSwiftBaseContentProtocol {
    var txPower: Bool { get set }
    var rangingData: Bool { get set }
    var advInterval: Bool { get set }
    var battery: Bool { get set }
    var deviceProperty: Bool { get set }
    var switchStatus: Bool { get set }
    var firmwareVersion: Bool { get set }
    var deviceName: Bool { get set }
}

/// BXP ACC 广播内容（对应 OC `mk_af_bxpACCContentProtocol`）
public protocol MKAFSwiftBxpACCContentProtocol: MKAFSwiftBaseContentProtocol {
    var txPower: Bool { get set }
    var rangingData: Bool { get set }
    var advInterval: Bool { get set }
    var sampleRate: Bool { get set }
    var fullScale: Bool { get set }
    var motionThreshold: Bool { get set }
    var axisData: Bool { get set }
    var battery: Bool { get set }
}

/// BXP TH 广播内容（对应 OC `mk_af_bxpTHContentProtocol`）
public protocol MKAFSwiftBxpTHContentProtocol: MKAFSwiftBaseContentProtocol {
    var txPower: Bool { get set }
    var rangingData: Bool { get set }
    var advInterval: Bool { get set }
    var temperature: Bool { get set }
    var humidity: Bool { get set }
    var battery: Bool { get set }
}

/// BXP Button 广播内容（对应 OC `mk_af_bxpButtonContentProtocol`）
public protocol MKAFSwiftBxpButtonContentProtocol: MKAFSwiftBaseContentProtocol {
    var frameType: Bool { get set }
    var statusFlag: Bool { get set }
    var triggerCount: Bool { get set }
    var deviceID: Bool { get set }
    var firmwareType: Bool { get set }
    var deviceName: Bool { get set }
    var fullScale: Bool { get set }
    var motionThreshold: Bool { get set }
    var axisData: Bool { get set }
    var temperature: Bool { get set }
    var rangingData: Bool { get set }
    var battery: Bool { get set }
    var txPower: Bool { get set }
}

/// NanoBeacon 广播内容（对应 OC `mk_af_nanoBeaconProtocol`）
public protocol MKAFSwiftNanoBeaconProtocol: MKAFSwiftBaseContentProtocol {
    var mfgID: Bool { get set }
    var advType: Bool { get set }
    var voltage: Bool { get set }
    var temperature: Bool { get set }
    var secCnt: Bool { get set }
    var triggerStatus: Bool { get set }
}

/// BXP Tag 广播内容（对应 OC `mk_af_bxpTagContentProtocol`）
public protocol MKAFSwiftBxpTagContentProtocol: MKAFSwiftBaseContentProtocol {
    var sensorStatus: Bool { get set }
    var hallCount: Bool { get set }
    var motionCount: Bool { get set }
    var axisData: Bool { get set }
    var temperature: Bool { get set }
    var humidity: Bool { get set }
    var battery: Bool { get set }
    var tagID: Bool { get set }
    var deviceName: Bool { get set }
}

/// BXP Tof 广播内容（对应 OC `mk_af_bxpTofContentProtocol`）
public protocol MKAFSwiftBxpTofContentProtocol: MKAFSwiftBaseContentProtocol {
    var mfg: Bool { get set }
    var beacon: Bool { get set }
    var battery: Bool { get set }
    var ranging: Bool { get set }
    var user: Bool { get set }
    var subType: Bool { get set }
    var deviceName: Bool { get set }
}

/// BXP PIR 广播内容（对应 OC `mk_af_bxpPirContentProtocol`）
public protocol MKAFSwiftBxpPirContentProtocol: MKAFSwiftBaseContentProtocol {
    var pirDelayResponse: Bool { get set }
    var doorStatus: Bool { get set }
    var sensorSensitivity: Bool { get set }
    var sensorDetection: Bool { get set }
    var battery: Bool { get set }
    var major: Bool { get set }
    var minor: Bool { get set }
    var rssi1m: Bool { get set }
    var deviceName: Bool { get set }
}

/// 其他类型数据块配置（对应 OC `mk_af_otherTypeBlockDataProtocol`）
public protocol MKAFSwiftOtherTypeBlockDataProtocol: AnyObject {
    /// The currently filtered data type, refer to the definition of different Bluetooth data types by the
    /// International Bluetooth Organization, 1 byte of hexadecimal data
    var dataType: String { get set }
    /// Data location to start filtering.1~29.
    var minIndex: Int { get set }
    /// Data location to end filtering.minIndex~29.
    var maxIndex: Int { get set }
}

/// 指示灯设置（对应 OC `mk_af_indicatorSettingsProtocol`）
public protocol MKAFSwiftIndicatorSettingsProtocol: AnyObject {
    /// V1.0.3 or later
    var supportGps: Bool { get set }
    var lowPower: Bool { get set }
    var charging: Bool { get set }
    var broadcast: Bool { get set }
    /// V1.0.3 or later supports this.
    var inFix: Bool { get set }
    /// V1.0.3 or later supports this.
    var fixSuccess: Bool { get set }
    /// V1.0.3 or later supports this.
    var fixFailed: Bool { get set }
}

// MARK: - 代理

/// 扫描代理（对应 OC `mk_af_centralManagerScanDelegate`）
public protocol MKAFSwiftCentralManagerScanDelegate: AnyObject {

    /// 扫描到新设备
    ///
    /// ```
    /// [
    ///   "rssi": -40,
    ///   "peripheral": CBPeripheral,
    ///   "deviceName": "设备名称",
    ///   "deviceType": "00",
    ///   "txPower": txPower,
    ///   "battery": "100",
    ///   "voltage": "3.333V",
    ///   "needPassword": true,
    ///   "temperature": "10.05",
    ///   "humidity": "-10.22",
    ///   "macAddress": "AA:BB:CC:DD:EE:FF",
    ///   "connectable": true
    /// ]
    /// ```
    func mk_af_receiveDevice(_ deviceModel: [String: Any])
}

public extension MKAFSwiftCentralManagerScanDelegate {

    /// 开始扫描
    func mk_af_startScan() {}

    /// 停止扫描
    func mk_af_stopScan() {}
}

/// 设备存储数据代理（对应 OC `mk_af_storageDataDelegate`）
public protocol MKAFSwiftStorageDataDelegate: AnyObject {
    func mk_af_receiveStorageData(_ content: String)
}

/// 日志代理（对应 OC `mk_af_centralManagerLogDelegate`）
public protocol MKAFSwiftCentralManagerLogDelegate: AnyObject {
    func mk_af_receiveLog(_ deviceLog: String)
}

// MARK: - 错误构造

public enum MKAFSwiftError {

    /// 中心管理器错误（domain: com.moko.AFCentralManager）
    public static func centralManager(_ message: String) -> NSError {
        NSError(domain: "com.moko.AFCentralManager",
                code: -999,
                userInfo: ["errorInfo": message])
    }

    /// 通信任务超时错误（domain: com.moko.operationError）
    public static func operation(_ message: String) -> NSError {
        NSError(domain: "com.moko.operationError",
                code: -999,
                userInfo: ["errorInfo": message])
    }
}
