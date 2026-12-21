# LW003-B PRO iOS SDK & UI Guide (Swift)

* This package only supports devices based on LW003-B PRO.
* It is the Swift version of the Objective-C module `MKLoRaWAN-AF`, and contains **both the SDK layer and the UI layer**.

## Contents

| Folder | Description |
| --- | --- |
| `Sources/MKLoRaWANAFSwift/SDK` | SDK layer: scanning, connection, data reading and device configuration |
| `Sources/MKLoRaWANAFSwift/Common` | Shared objects: bundle resource, connect model, cloud service injection point, notification names |
| `Sources/MKLoRaWANAFSwift/Pages` | UI layer: scan page, tab bar page, BLE gateway settings, general/device settings pages |
| `Sources/MKLoRaWANAFSwift/Assets` | Image resources (`af_*`) |

## Design instructions

* We divide the communications between SDK and devices into two stages: Scanning stage, Connection stage.
* For ease of understanding, let's take a look at the related classes and the relationships between them.

`MKAFSwiftCentralManager`: global manager, check system's bluetooth status, listen status changes, the most important is scan and connect to devices;

`MKAFSwiftInterface`: when the device is successfully connected, the device data can be read through the interfaces in `MKAFSwiftInterface+Read.swift`;

`MKAFSwiftInterface` (Config): when the device is successfully connected, you can configure the device through the interfaces in `MKAFSwiftInterface+Config.swift`;

## Scanning Stage

In this stage, `MKAFSwiftCentralManager` will scan and analyze the advertisement data of LW003-B PRO devices.

Each scanned device is reported as a dictionary:

```swift
[
    "rssi": -55,                        // Int, RSSI
    "peripheral": CBPeripheral,         // the peripheral, use it to connect
    "deviceName": "LW003-B PRO",        // String, local name
    "deviceType": "00",                 // String, "00": LR1110, "10": L76
    "txPower": -55,                     // Int (dBm), may be "" if not advertised
    "voltage": "3.333",                 // String, V
    "triggerMode": "1",                 // String
    "lowPower": false,                  // Bool, low power status
    "needPassword": true,               // Bool, whether a password is required to connect
    "macAddress": "AA:BB:CC:DD:EE:FF",  // String
    "connectable": true                 // Bool
]
```

## Connection Stage

The device broadcast information includes whether a password is required when connecting.

1. Enter the password to connect, then call the following method to connect:
   `connectPeripheral(_:password:sucBlock:failedBlock:)`
2. You do not need to enter a password to connect, call the following method to connect:
   `connectPeripheral(_:sucBlock:failedBlock:)`

# Get Started

### Development environment:

* Xcode 16 or higher;
* iOS 18.0 or higher (the package declares `platforms: [.iOS(.v18)]`).

### Import to Project

Swift Package Manager

`MKLoRaWANAFSwift` is available through Swift Package Manager. Add the following line to your `Package.swift` dependencies:

```swift
.package(url: "https://github.com/MOKO-iOS-Base-Library/MKLoRaWANSwift-AD.git", branch: "main")
```

Or add it via Xcode: File → Add Package Dependencies... and enter the repository URL.

Then import the module:

```swift
import MKLoRaWANAFSwift
```

Add the bluetooth usage description to your `Info.plist`:

```xml
<key>NSBluetoothAlwaysUsageDescription</key>
<string>Bluetooth is required to communicate with the device.</string>
```

## Dependencies

| Package | Purpose |
| --- | --- |
| `MKSwiftBleModule` | BLE base central manager |
| `MKBaseSwiftModule` | Macros / helpers (font, color, layout, validation) |
| `MKSwiftCustomUI` | Base view controller, base table view, cells, alert, picker, HUD |
| `MKLoRaSwiftCommonModule` | Shared LoRa pages (LoRa, LoRa settings, BLE settings, device info, debugger, OTA, about) |
| `SnapKit` | Auto layout |
| `IQKeyboardManagerSwift` | Keyboard avoiding (replaces `MLInputDodger`) |

## Start Developing (SDK)

### Get the shared instance of the manager

```swift
let manager = MKAFSwiftCentralManager.shared
```

#### 1. Start scanning task to find devices around you

Set the scan delegate and implement the related delegate methods:

```swift
manager.delegate = self
```

```swift
extension ViewController: MKAFSwiftCentralManagerScanDelegate {

    func mk_af_receiveDevice(_ deviceModel: [String: Any]) {
        // deviceModel is described in "Scanning Stage"
    }

    func mk_af_startScan() {}

    func mk_af_stopScan() {}
}
```

Start / stop scanning:

```swift
manager.startScan()
manager.stopScan()
```

#### 2. Connect to device

```swift
/// Connect device function
/// - Parameters:
///   - peripheral: peripheral
///   - password: Device connection password, 8 characters long ascii code
public func connectPeripheral(_ peripheral: CBPeripheral?,
                              password: String,
                              sucBlock: @escaping (CBPeripheral) -> Void,
                              failedBlock: @escaping (Error) -> Void)

/// Connect device function (no password)
public func connectPeripheral(_ peripheral: CBPeripheral?,
                              sucBlock: @escaping (CBPeripheral) -> Void,
                              failedBlock: @escaping (Error) -> Void)
```

```swift
let peripheral = deviceModel["peripheral"] as? CBPeripheral
MKAFSwiftCentralManager.shared.connectPeripheral(peripheral,
                                                 password: "12345678",
                                                 sucBlock: { peripheral in
    // connected
}, failedBlock: { error in
    // (error as NSError).userInfo["errorInfo"]
})
```

Disconnect the device:

```swift
MKAFSwiftCentralManager.shared.disconnect()
```

#### 3. Get state

```swift
// .enable / .unable
let status = MKAFSwiftCentralManager.shared.centralStatus()

// .unknow / .connecting / .connected / .connectedFailed / .disconnect
let connectStatus = MKAFSwiftCentralManager.shared.connectStatus
```

Notifications:

* `mk_af_centralManagerStateChangedNotification` — the bluetooth status of the phone changes.
* `mk_af_peripheralConnectStateChangedNotification` — the device connection status changes.
* `mk_af_deviceDisconnectTypeNotification` — the disconnect reason, read `userInfo["type"]`:

```swift
@objc private func disconnectTypeNotification(_ note: Notification) {
    let type = note.userInfo?["type"] as? String
    /*
     After connecting the device, if no password is entered within one minute, it returns 0x01.
     The device has no data communication for three consecutive minutes, it returns 0x02,
     and the shutdown protocol is sent to make the device shut down and return 0x03.
     Reset the device, return 0x04. After successful password change, it returns 0x05.
     */
}
```

#### 4. Monitor the log of device operation

```swift
let success = MKAFSwiftCentralManager.shared.notifyLogData(true)
MKAFSwiftCentralManager.shared.logDelegate = self
```

```swift
extension ViewController: MKAFSwiftCentralManagerLogDelegate {

    func mk_af_receiveLog(_ deviceLog: String) {
        // deviceLog is an ASCII string.
    }
}
```

#### 5. Read data from the device

All read interfaces are declared in `MKAFSwiftInterface+Read.swift`. Every interface uses the same callback style:

```swift
MKAFSwiftInterface.af_readDeviceModel(sucBlock: { returnData in
    if let result = returnData as? [String: Any],
       let data = result["result"] as? [String: Any] {
        print(data)
    }
}, failedBlock: { error in
    // handle error
})
```

```swift
// Read the mac address: {"macAddress": "AA:BB:CC:DD:EE:FF"}
MKAFSwiftInterface.af_readMacAddress(sucBlock: { returnData in
}, failedBlock: { error in
})

// Read the scan report strategy
MKAFSwiftInterface.af_readScanReportStrategy(sucBlock: { returnData in
}, failedBlock: { error in
})
```

Read interfaces are grouped as follows (the full list and the returned dictionary of each interface are documented in `MKAFSwiftInterface+Read.swift`): Device Service Information / System / Battery / Ble Params / 模式相关参数 / Scan Filter / LoRaWAN / Other application / Scan Params / 蓝牙定位参数, 179 interfaces in total.

#### 6. Configure the device

All configuration interfaces are declared in `MKAFSwiftInterface+Config.swift`:

```swift
MKAFSwiftInterface.af_configDeviceName("LW003-B PRO", sucBlock: {
    // success
}, failedBlock: { error in
    // failure
})

MKAFSwiftInterface.af_configLorawanRegion(.eu868, sucBlock: {
}, failedBlock: { error in
})
```

## Start Developing (UI)

### Entry point

`MKAFSwiftModuleRouter` replaces the Objective-C `CTMediator` target:

```swift
// Scan page (the root page of the module)
let scanController = MKAFSwiftModuleRouter.scanController()

// About page
let aboutController = MKAFSwiftModuleRouter.aboutController()
```

Or create it directly:

```swift
let controller = MKAFSwiftScanController()
let navController = MKSwiftBaseNavigationController(rootViewController: controller)
window?.rootViewController = navController
```

### Page flow

```
MKAFSwiftScanController
        │  (password verification + connect)
        ▼
MKAFSwiftTabBarController
        ├── LORA    : MKLoRaSwiftController      + MKAFSwiftLoRaPageModel
        ├── SCANNER : MKAFSwiftBleGatewayController
        ├── GENERAL : MKAFSwiftGeneralController
        └── DEVICE  : MKAFSwiftDeviceSettingController
```

Pages implemented in this package:

| Page | Controller |
| --- | --- |
| Scan | `MKAFSwiftScanController` |
| Tab bar | `MKAFSwiftTabBarController` |
| BLE gateway settings | `MKAFSwiftBleGatewayController` |
| General settings | `MKAFSwiftGeneralController` |
| Device settings | `MKAFSwiftDeviceSettingController` |
| Device information | `MKAFSwiftDeviceInfoController` |
| Battery consumption | `MKAFSwiftBatteryConsumptionController` |
| Indicator settings | `MKAFSwiftIndicatorSettingController` / `MKAFSwiftIndicatorSettingControllerV103` |
| On/Off settings | `MKAFSwiftOnOffSettingsController` / `MKAFSwiftOnOffSettingsControllerV103` |
| Message type | `MKAFSwiftMessageTypeController` / `MKAFSwiftMessageTypeControllerV103` |
| Selftest | `MKAFSwiftSelftestController` / `MKAFSwiftSelftestControllerV103` |

Pages shared with other LoRa products come from `MKLoRaSwiftCommonModule`, for example
`MKLoRaSwiftController`, `MKLoRaSwiftFullSettingController`, `MKLoRaSwiftApplicationController`,
`MKLoRaSwiftBleSettingsController`, `MKLoRaSwiftDeviceInfoController`, `MKLoRaSwiftDebuggerController`
and `MKLoRaSwiftUpdateController`. Each of them accepts a `pageProtocol` object that is implemented by
this package (`MKAFSwiftLoRaPageModel`, `MKAFSwiftLoRaSettingModel`, `MKAFSwiftLoRaAppSettingModel`,
`MKAFSwiftBleSettingsModel`, `MKAFSwiftDeviceInfoModel`, `MKAFSwiftDebuggerModel`, `MKAFSwiftUpdateModel`).

### Cloud service (MOKO IoT DM)

The Objective-C module depends on `MKIoTDM_iOS` for login and for creating devices on the cloud.
The Swift package does not bundle that module; instead the capability is injected:

```swift
MKAFSwiftCloudService.shared.service = MyCloudService()
```

`MKAFSwiftCloudServiceProtocol` requires `account`, `isLoggedIn`, `showLogin(from:completion:)`,
`showLogout(from:completion:)` and `addLoRaDevice(params:sucBlock:failedBlock:)`.
When no implementation is injected, the LoRa settings page works in "not logged in" mode and
`Server Platform` related operations report an error.

### Keyboard handling

`MLInputDodger` is replaced by `IQKeyboardManagerSwift`. Pages that contain text fields call
`MKLoRaSwiftKeyboardManager.registerDodgeView(view)` in `viewDidLoad`, the same way as
`MKLoRaSwiftCommonModule`.

## Migration notes (Objective-C → Swift)

| Objective-C | Swift |
| --- | --- |
| `MKAFCentralManager` | `MKAFSwiftCentralManager` |
| `MKAFInterface` / `MKAFInterface+MKAFConfig` | `MKAFSwiftInterface` / `MKAFSwiftInterface+Config` |
| `MKAFXxxController` / `Model` / `Cell` | `MKAFSwiftXxxController` / `Model` / `Cell` |
| `protocol` property of a controller | `pageProtocol` |
| `LOADICON(@"MKLoRaWAN-AF", ..., @"af_xxxIcon.png")` | `MKAFSwiftResource.icon(name: "af_xxxIcon")` |
| `CTMediator` target `Target_LoRaWANAF_Module` | `MKAFSwiftModuleRouter` |
| `MKAFTabBarController.delegate` | `MKAFSwiftTabBarController.afDelegate` |
| `MKIoTDM_iOS` | `MKAFSwiftCloudService` injection point |
| `MLInputDodger` | `IQKeyboardManagerSwift` |
| Masonry | SnapKit |

## Changelog

### 1.0.0

* First Swift release, converted from the Objective-C module `MKLoRaWAN-AF`.
* SDK layer: 179 read interfaces and 169 configuration interfaces.
* UI layer: scan page, tab bar page (LORA / SCANNER / GENERAL / DEVICE) and all AF specific settings pages.
