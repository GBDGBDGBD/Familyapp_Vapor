//
//  Friend.swift
//  Familyapp
//
//  Created by 苏婷婷 on 2025/5/18.
//
import Fluent
import Vapor

final class Friend: Model, Content {
    static let schema = "friends"  // 数据库中表名为 friends

    @ID(key: .id)
    var id: UUID?

    @Parent(key: "owner_id")
    var owner: User

    @Field(key: "friend_user_id")
    var friendUserId: String

    init() {}

    init(id: UUID? = nil, ownerID: UUID, friendUserId: String) {
        self.id = id
        self.$owner.id = ownerID
        self.friendUserId = friendUserId
    }
}
