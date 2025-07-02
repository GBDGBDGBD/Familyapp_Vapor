//
//  JWTConfiguration.swift
//  Familyapp
//
//  Created by 苏婷婷 on 2025/4/12.
//

import Vapor
import JWTKit

private struct JWTSignersKey: StorageKey {
    typealias Value = JWTSigners
}

// 👇 这里告诉 Swift 编译器它是线程安全的
extension JWTSigners: @unchecked Sendable {}

extension Application {
    var jwt: JWTSigners {
        get {
            if let existing = self.storage[JWTSignersKey.self] {
                return existing
            } else {
                let signers = JWTSigners()
                self.storage[JWTSignersKey.self] = signers
                return signers
            }
        }
        set {
            self.storage[JWTSignersKey.self] = newValue
        }
    }
}

