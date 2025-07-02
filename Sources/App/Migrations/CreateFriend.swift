//
//  CreateFriend.swift
//  Familyapp
//
//  Created by 苏婷婷 on 2025/5/18.
//

import Fluent

struct CreateFriend: Migration {
    func prepare(on database: any Database) -> EventLoopFuture<Void> {
        database.schema("friends")
            .id()
            .field("owner_id", .uuid, .required, .references("users", "id", onDelete: .cascade))
            .field("friend_user_id", .string, .required)
            .create()
    }

    func revert(on database: any Database) -> EventLoopFuture<Void> {
        database.schema("friends").delete()
    }
}
