//
//  LoginResponse.swift
//  Familyapp
//
//  Created by 苏婷婷 on 2025/5/21.
//

// Sources/App/DTOs/LoginResponse.swift
import Foundation
import Vapor

struct UserInfo: Content {
    let id: String
    let name: String
}

struct LoginResponse: Content {
    let user: UserInfo
    let token: String
}
