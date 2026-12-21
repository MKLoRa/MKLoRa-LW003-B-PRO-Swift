//
//  MKAFSwiftModuleRouter.swift
//  MKLoRaWANAFSwift
//
//  Created by aa on 2026/12/21.
//

import UIKit

import MKLoRaSwiftCommonModule

/// 模块页面路由（替代 OC CTMediator 的 `Target_LoRaWANAF_Module`）
///
/// OC 通过 `Action_LoRaWANAF_Module_ScanController:` / `Action_LoRaWANAF_Module_AboutController:`
/// 对外提供页面，Swift 直接用静态方法返回控制器，宿主自行决定 push 还是 present。
@MainActor
public enum MKAFSwiftModuleRouter {

    /// 扫描页面
    public static func scanController() -> UIViewController {
        MKAFSwiftScanController()
    }

    /// 关于页面
    public static func aboutController() -> UIViewController {
        let vc = MKLoRaSwiftAboutController()
        vc.pageProtocol = MKAFSwiftAboutModel()
        return vc
    }
}
