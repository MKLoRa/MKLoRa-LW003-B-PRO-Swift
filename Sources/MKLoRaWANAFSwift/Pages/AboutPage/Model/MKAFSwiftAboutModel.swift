//
//  MKAFSwiftAboutModel.swift
//  MKLoRaWANAFSwift
//
//  Created by aa on 2026/12/21.
//

import UIKit

import MKBaseSwiftModule
import MKLoRaSwiftCommonModule

/// About 页面数据模型（对应 OC `MKAFAboutModel`）
public class MKAFSwiftAboutModel: MKLoRaSwiftAboutPageProtocol {

    public var appName = ""

    public var appVersionLabel = ""

    public var firmwareLabel = ""

    public init() {
        appName = "LW003-B PRO"
        // 与 OC 一致：AF 的 App 版本号写死在模型里
        appVersionLabel = "APP Version:1.0.6"
        firmwareLabel = "FW Version:1.0"
    }

    public var aboutIcon: UIImage? {
        MKAFSwiftResource.icon(name: "af_aboutIcon")
    }

    public var bottomIcon: UIImage? {
        MKAFSwiftResource.icon(name: "af_aboutBottomIcon")
    }
}
