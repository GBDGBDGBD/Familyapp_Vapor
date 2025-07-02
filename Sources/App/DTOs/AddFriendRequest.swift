//
//  AddFriendRequest.swift
//  Familyapp
//
//  Created by 苏婷婷 on 2025/5/18.
//

import Vapor

struct AddFriendRequest: Content {
    let userId: String       // 当前用户的 userId（例如 "user-1"）
    let friendUserId: String // 想添加的好友 ID（例如 "user-2"）
}
