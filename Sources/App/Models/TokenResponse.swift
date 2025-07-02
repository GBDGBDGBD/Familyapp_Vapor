//
//  TokenResponse.swift
//  Familyapp
//
//  Created by 苏婷婷 on 2025/5/18.
//
import Vapor
import JWTKit
import SwiftUI

struct TokenResponse: Content {
    let token: String
}
