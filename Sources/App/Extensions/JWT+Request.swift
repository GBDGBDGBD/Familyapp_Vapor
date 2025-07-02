//
//  JWT+Request.swift
//  Familyapp
//
//  Created by 苏婷婷 on 2025/4/12.
//

import Vapor
import JWTKit

extension Request {
    var jwt: JWTSigners {
        application.jwt
    }
}
