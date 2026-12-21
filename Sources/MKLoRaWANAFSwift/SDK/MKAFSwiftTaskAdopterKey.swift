//
//  MKAFSwiftTaskAdopterKey.swift
//  MKLoRaWANAFSwiftSDK
//
//  Created by aa on 2026/12/21.
//

import Foundation

/// 任务解析字典的 key（对应 OC `mk_af_totalNumKey` / `mk_af_totalIndexKey` / `mk_af_contentKey`）
public enum MKAFSwiftTaskAdopterKey {

    /// 分包数据总包数
    public static let totalNum = "mk_af_totalNumKey"

    /// 分包数据当前包序号
    public static let totalIndex = "mk_af_totalIndexKey"

    /// 分包数据内容
    public static let content = "mk_af_contentKey"
}
