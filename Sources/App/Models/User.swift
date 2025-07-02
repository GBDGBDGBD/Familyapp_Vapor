//
//  User.swift
//  Familyapp
//
//  Created by 苏婷婷 on 2025/3/22.
//

import Fluent
import Vapor

final class User: Model, Content , @unchecked Sendable{
    static let schema = "users" // 数据库表名
    
    @ID(key: .id)
    var id: UUID?
    
    @Field(key: "name")
    var name: String
    
    @Field(key: "phoneNumber")
    var phoneNumber: String
    
    @Field(key: "password")
    var password: String
    
    @Children(for: \.$owner)
    var friends: [Friend]

    
    init() { }
    
    init(id: UUID? = nil, name: String, phoneNumber: String, password: String) {
        self.id = id
        self.name = name
        self.phoneNumber = phoneNumber
        self.password = password
    }
}
