//
//  CreateEvent.swift
//  Familyapp
//
//  Created by 苏婷婷 on 2025/4/23.
//

import Vapor
import Fluent

struct CreateEvent: Migration {
    func prepare(on database: any Database) -> EventLoopFuture<Void> {
        database.schema("events")
            .id()
            .field("title", .string, .required)
            .field("timestamp", .datetime, .required)
            .field("family_id", .uuid, .required)
            .create()
    }

    func revert(on database: any Database) -> EventLoopFuture<Void> {
        database.schema("events").delete()
    }
}

