//
//  generateToken.swift
//  Familyapp
//
//  Created by 苏婷婷 on 2025/4/12.
//

import Vapor
import JWTKit

//struct TokenRequest: Content {
//    let userId: String
//}
//
//
//
//struct StreamPayload: JWTPayload {
//    var user_id: String
//    var exp: ExpirationClaim
//
//    init(user_id: String, expiration: TimeInterval = 3600) {
//        self.user_id = user_id
//        self.exp = ExpirationClaim(value: Date().addingTimeInterval(expiration))
//    }
//
//    func verify(using signer: JWTSigner) throws {
//        try self.exp.verifyNotExpired()
//    }
//}

struct TokenRequest: Content {
    let userId: String
}

//struct StreamPayload: JWTPayload {
//    var user_id: String
//    var exp: ExpirationClaim
//
//    init(user_id: String, expiration: TimeInterval = 3600) {
//        self.user_id = user_id
//        self.exp = ExpirationClaim(value: Date().addingTimeInterval(expiration))
//    }
//
//    func verify(using signer: JWTSigner) throws {
//        try self.exp.verifyNotExpired()
//    }
//}

struct StreamPayload: JWTPayload {
    var user_id: String
    var exp: ExpirationClaim

    init(user_id: String, expiration: TimeInterval = 3600) {
        self.user_id = user_id
        self.exp = ExpirationClaim(value: Date().addingTimeInterval(expiration))
    }

    func verify(using signer: JWTSigner) throws {
        try exp.verifyNotExpired()
    }
}

