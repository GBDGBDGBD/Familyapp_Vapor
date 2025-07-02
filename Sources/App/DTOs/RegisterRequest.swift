//
//  RegisterRequest.swift
//  Familyapp
//
//  Created by 苏婷婷 on 2025/4/27.
//

import Vapor

struct RegisterRequest: Content {
    let name: String
    let phoneNumber: String
    let password: String
}
