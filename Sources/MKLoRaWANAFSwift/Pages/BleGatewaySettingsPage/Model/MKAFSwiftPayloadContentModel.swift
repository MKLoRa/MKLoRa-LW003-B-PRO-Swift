//
//  MKAFSwiftPayloadContentModel.swift
//  MKLoRaWANAFSwift
//
//  Created by aa on 2026/12/21.
//

import UIKit

import MKLoRaSwiftCommonModule

/// 负载内容选择页数据模型（对应 OC `MKAFPayloadContentModel`）
public class MKAFSwiftPayloadContentModel: NSObject, MKLoRaSwiftPayloadContentPageProtocol {

    public func beaconContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftBeaconContentController()
        vc.pageProtocol = MKAFSwiftBeaconContentModel()
        return vc
    }

    public func uidContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftUIDContentController()
        vc.pageProtocol = MKAFSwiftUIDContentModel()
        return vc
    }

    public func urlContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftURLContentController()
        vc.pageProtocol = MKAFSwiftURLContentModel()
        return vc
    }

    public func tlmContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftTLMContentController()
        vc.pageProtocol = MKAFSwiftTLMContentModel()
        return vc
    }

    public func bxpBeaconContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftBXPBeaconContentController()
        vc.pageProtocol = MKAFSwiftBXPBeaconContentModel()
        return vc
    }

    public func bxpInfoContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftBXPInfoContentController()
        vc.pageProtocol = MKAFSwiftBXPInfoContentModel()
        return vc
    }

    public func bxpAccContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftBXPAccContentController()
        vc.pageProtocol = MKAFSwiftBXPAccContentModel()
        return vc
    }

    public func bxpTHContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftBXPTHContentController()
        vc.pageProtocol = MKAFSwiftBXPTHContentModel()
        return vc
    }

    public func bxpButtonContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftBXPButtonContentController()
        vc.pageProtocol = MKAFSwiftBXPButtonContentModel()
        return vc
    }

    public func bxpTagContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftBXPTagContentController()
        vc.pageProtocol = MKAFSwiftBXPTagContentModel()
        return vc
    }

    public func otherContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftOtherTypeContentController()
        vc.pageProtocol = MKAFSwiftOtherTypeContentModel()
        return vc
    }

    public func tofContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftTofContentController()
        vc.pageProtocol = MKAFSwiftBXPTofContentModel()
        return vc
    }

    public func pirContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftPirContentController()
        vc.pageProtocol = MKAFSwiftBXPPirContentModel()
        return vc
    }

    public func nanoBeaconContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftNanoBeaconContentController()
        vc.pageProtocol = MKAFSwiftNanoBeaconContentModel()
        return vc
    }

    public func payloadContentPageShowNanoBeacon() -> Bool {
        MKAFSwiftConnectModel.shared.isV103Later
    }
}
