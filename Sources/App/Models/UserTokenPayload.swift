//
//  Untitled.swift
//  Familyapp
//
//  Created by 苏婷婷 on 2025/4/12.
//

import JWTKit
import Foundation

struct UserTokenPayload: JWTPayload {
    var subject: SubjectClaim        // 用户唯一标识
    var expiration: ExpirationClaim  // 过期时间

    // 验证 token 是否过期
    func verify(using signer: JWTSigner) throws {
        try expiration.verifyNotExpired()
    }
}
