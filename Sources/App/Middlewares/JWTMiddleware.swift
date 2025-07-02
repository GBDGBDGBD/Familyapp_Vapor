//
//  JWTMiddleware.swift
//  Familyapp
//
//  Created by 苏婷婷 on 2025/4/30.
//

import Vapor
import JWTKit


// 定义存储的 Key
private struct UserIDKey: StorageKey {
    typealias Value = String
}

struct JWTMiddleware: AsyncMiddleware {
    func respond(to request: Request, chainingTo next: any AsyncResponder) async throws -> Response {
        // 从 Authorization header 中提取 Bearer Token
        guard let token = request.headers.bearerAuthorization?.token else {
            throw Abort(.unauthorized, reason: "缺少 Authorization Token")
        }

//        // 解码 Token
//        let payload = try request.jwt.verify(token, as: StreamPayload.self)
        
//        let streamSecret = "qjw7e6nsxk2m3zkmdt9hqt8vub8aw3ybrtm9djw9jf8bkqdx58pbs94nx3g6wnyw"
        let secret = "qjw7e6nsxk2m3zkmdt9hqt8vub8aw3ybrtm9djw9jf8bkqdx58pbs94nx3g6wnyw"
        let signer = JWTSigner.hs256(key: Data(secret.utf8))
        let payload = try signer.verify(token, as: StreamPayload.self)



        // 将 payload 存入 request.storage，后续可以访问
                request.storage[UserIDKey.self] = payload.user_id

        // 继续后续操作
        return try await next.respond(to: request)
    }
}
