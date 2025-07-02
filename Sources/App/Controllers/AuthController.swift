//
//  AuthController.swift
//  Familyapp
//
//  Created by 苏婷婷 on 2025/4/12.
//

//import Vapor
//import JWTKit
//
//struct AuthController: RouteCollection {
//    func boot(routes: any RoutesBuilder) throws {
//        let auth = routes.grouped("auth")
//        auth.post("login", use: login)
//    }
//
//    // 登录接口：POST /auth/login
//    func login(req: Request) async throws -> TokenResponse {
//        struct LoginRequest: Content {
//            let phoneNumber: String
//            let password: String
//        }
//        let login = try req.content.decode(LoginRequest.self)
//        // 🔍 查找数据库中是否有这个手机号
//           guard let user = try await User.query(on: req.db)
//               .filter(\.$phoneNumber == login.phoneNumber)
//               .first()
//           else {
//               throw Abort(.unauthorized, reason: "Phone number not found")
//           }
//        
//        // 🧪 验证密码
//            guard user.password == login.password else {
//                throw Abort(.unauthorized, reason: "Incorrect password")
//            }
//        
//        // 🧾 创建 JWT Payload
//            let payload = UserTokenPayload(
//                subject: .init(value: user.id?.uuidString ?? ""),
//                expiration: .init(value: .init(timeIntervalSinceNow: 60 * 60 * 24)) // 24小时
//            )
//
//            // 🔐 获取签名器
//            let token = try req.jwt.sign(payload)
//
//            return TokenResponse(token: token)
//
////        // 🚨 这里你可以替换成真实数据库验证
////        guard login.username == "user-a", login.password == "password123" else {
////            throw Abort(.unauthorized, reason: "Invalid username or password")
////        }
//
////        // 🧾 创建 JWT Payload
////        let payload = UserTokenPayload(
////            subject: .init(value: login.username),
////            expiration: .init(value: .init(timeIntervalSinceNow: 60 * 60 * 24)) // 24小时
////        )
////
////        // 🔐 获取签名器
////        let token = try req.jwt.sign(payload)
////
////        return TokenResponse(token: token)
//    }
//
//    struct TokenResponse: Content {
//        let token: String
//    }
//}

import Vapor
import JWTKit

struct AuthController: RouteCollection {
    func boot(routes: any RoutesBuilder) throws {
        let auth = routes.grouped("auth") // 统一归到 /auth/ 下

                auth.post("login", use: login)    // POST /auth/login
                auth.post("register", use: register)  // POST /auth/register
    }
//用户注册
    func register(req: Request) async throws -> TokenResponse {
        print("Entered register method")//测试
        struct RegisterRequest: Content {
            let name: String
            let phoneNumber: String
            let password: String
        }

        let register = try req.content.decode(RegisterRequest.self)
        print("Received register request: \(register)")//测试
        // 🔍 检查手机号是否已经存在
        if let _ = try await User.query(on: req.db)
            .filter(\User.$phoneNumber , .equal, register.phoneNumber)
            .first() {
            throw Abort(.badRequest, reason: "Phone number already registered")
        }
        
        // 🛠️ 创建新用户
        let user = User(name: register.name, phoneNumber: register.phoneNumber, password: register.password)
        try await user.save(on: req.db)
        print("User created: \(user)")//测试
        
        // 🧾 创建 token
        let payload = UserTokenPayload(
            subject: .init(value: user.id?.uuidString ?? ""),
            expiration: .init(value: .init(timeIntervalSinceNow: 60 * 60 * 24))
        )
        let token = try req.jwt.sign(payload)
        print("Generated token after registration: \(token)")//测试
        
        return TokenResponse(token: token)
    }

//用户登录
//    func login(req: Request) async throws -> TokenResponse {
//        print("Entered login method") // 检查是否进入了这个方法
//        
//        struct LoginRequest: Content {
//            let phoneNumber: String
//            let password: String
//        }
//
//        // 解析请求体中的手机号码和密码
//        let login = try req.content.decode(LoginRequest.self)
//        
//        print("Received login request: \(login)")
//
//        // 查找用户
//        guard let user = try await User.query(on: req.db)
//            .filter(\User.$phoneNumber, .equal, login.phoneNumber)
//            .first() else {
//                throw Abort(.unauthorized, reason: "Phone number not found")
//        }
//
//        // 验证密码
//        if user.password != login.password {
//            throw Abort(.unauthorized, reason: "Incorrect password")
//        }
//
//        // 创建 JWT 令牌
////        let payload = UserTokenPayload(
////            subject: .init(value: user.id?.uuidString ?? ""),
////            expiration: .init(value: .init(timeIntervalSinceNow: 60 * 60 * 24)) // 24小时有效期
////        )
//        let payload = StreamPayload(
//            user_id: user.id?.uuidString ?? "",
//            expiration: 60 * 60 * 24
//        )
//        print("Payload: \(payload)")
//        
//        // 签名令牌
//        let token = try req.jwt.sign(payload)
//        // 确认返回了正确的 token
//        print("Generated token: \(token)")
//
//        return TokenResponse(token: token)
//    
//    }
    func login(req: Request) async throws -> LoginResponse {
        struct LoginRequest: Content {
            let phoneNumber: String
            let password: String
        }

        let login = try req.content.decode(LoginRequest.self)
        print("Received login request: \(login)")

        guard let user = try await User.query(on: req.db)
            .filter(\.$phoneNumber, .equal, login.phoneNumber)
            .first() else {
                throw Abort(.unauthorized, reason: "Phone number not found")
        }

        if user.password != login.password {
            throw Abort(.unauthorized, reason: "Incorrect password")
        }

        let payload = StreamPayload(
            user_id: user.id?.uuidString ?? "",
            expiration: 60 * 60 * 24
        )
        let token = try req.jwt.sign(payload)

        let userInfo = UserInfo(id: user.id!.uuidString, name: user.name)

        return LoginResponse(user: userInfo, token: token)
    }

    
    struct TokenResponse: Content {
        let token: String
    }
}
