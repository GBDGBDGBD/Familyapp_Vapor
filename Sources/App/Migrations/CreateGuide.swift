//
//  CreateGuide.swift
//  Familyapp
//
//  Created by 苏婷婷 on 2025/3/21.
//

import Fluent
import Vapor

struct CreateGuide: Migration {
    func prepare(on database: any Database) -> EventLoopFuture<Void> {
        return database.schema("guides")
            .id()
            .field("guide_name", .string, .required)
            .field("guide_author", .string, .required)
            .field("guide_date", .string, .required)
            .create()
    }
    
    func revert(on database: any Database) -> EventLoopFuture<Void> {
        return database.schema("guides").delete()
    }
}
