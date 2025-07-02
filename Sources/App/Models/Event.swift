//
//  Event.swift
//  Familyapp
//
//  Created by 苏婷婷 on 2025/4/23.
//
import Vapor
import Fluent
import Foundation

final class Event: Model, Content {
    static let schema = "events" // 对应数据库中的表名

    @ID(key: .id)
    var id: UUID?

    @Field(key: "title")
    var title: String

    @Field(key: "timestamp")
    var timestamp: Date

    @Field(key: "family_id")
    var familyID: UUID

    init() {}

    init(id: UUID? = nil, title: String, timestamp: Date, familyID: UUID) {
        self.id = id
        self.title = title
        self.timestamp = timestamp
        self.familyID = familyID
    }
}
