import Fluent
import Vapor
import JWTKit


func routes(_ app: Application) throws {
    // 如果使用 Leaf 模板引擎
    app.get { req async throws in
        try await req.view.render("index", ["title": "Hello Vapor!"])
    }
    
    // 如果不使用 Leaf 模板引擎
    app.get { req async in
        "It works!"
    }
    
    // 示例路由
    app.get("hello") { req async -> String in
        "Hello, world!"
    }
    
    //    app.post("signup") { req -> EventLoopFuture<User> in
    //        let user = try req.content.decode(User.self)
    //        print("Received user: \(user)") // 打印接收到的用户数据
    //        return user.save(on: req.db).flatMapThrowing {
    //            user // 返回保存的用户数据
    //        }
    //    }
    
    // 获取所有 guide 数据
    app.get("guides") { req -> EventLoopFuture<[Guide]> in
        return Guide.query(on: req.db).all()
    }
    
    
    
    // 如果使用 Fluent，注册 TodoController
    try app.register(collection: TodoController())
    
    // ✅ 注册 AuthController
    try app.register(collection: AuthController())
    
    // ✅ 注册 EventController
    try app.register(collection: EventController())
    
    
    // ✅ 添加这个 POST 接口到你的 routes.swift 中
//    app.post("generateToken") { req async throws -> String in
//        let body = try req.content.decode(TokenRequest.self)
//        let userId = body.userId
//        
//        let streamSecret = "qjw7e6nsxk2m3zkmdt9hqt8vub8aw3ybrtm9djw9jf8bkqdx58pbs94nx3g6wnyw"  // 例如： "f1fa3x2xxxxxxyourSecret"
//        let signer = JWTSigner.hs256(key: Data(streamSecret.utf8))
//        let payload = StreamPayload(user_id: userId)
//        
//        let token = try signer.sign(payload)
//        return token
//    }

    app.post("generateToken") { req async throws -> Response in
        let body = try req.content.decode(TokenRequest.self)
        let userId = body.userId

        let streamSecret = "qjw7e6nsxk2m3zkmdt9hqt8vub8aw3ybrtm9djw9jf8bkqdx58pbs94nx3g6wnyw"
        let signer = JWTSigner.hs256(key: Data(streamSecret.utf8))
        let payload = StreamPayload(user_id: userId)
//        print("✅ 生成的 payload: \(payload)")
        let token = try signer.sign(payload)
        print("✅ 生成 token: \(token)")
        print("✅ user_id: \(payload.user_id)")

        let response = TokenResponse(token: token)
        return try await response.encodeResponse(for: req)
    }
    //添加好友, 其实是家庭成员
    app.post("addFriend") { req async throws -> HTTPStatus in
        let data = try req.content.decode(AddFriendRequest.self)

        // 查询当前用户
        guard let owner = try await User.query(on: req.db)
            .filter(\.$name == data.userId)
            .first() else {
            throw Abort(.notFound, reason: "User not found")
        }

        // 创建好友记录
        let friend = Friend(ownerID: try owner.requireID(), friendUserId: data.friendUserId)
        try await friend.save(on: req.db)

        return .ok
    }
    //获取当前家庭成员列表
    app.get("friends", ":userId") { req async throws -> [String] in
        guard let userId = req.parameters.get("userId") else {
            throw Abort(.badRequest)
        }

        guard let user = try await User.query(on: req.db)
            .filter(\.$name == userId)
            .with(\.$friends)
            .first() else {
            throw Abort(.notFound, reason: "User not found")
        }

        return user.friends.map { $0.friendUserId }
    }

    
    // 上传图片接口
    // 添加 JWTMiddleware 来保护 upload 路由
    app.group(JWTMiddleware()) { protected in
        protected.post("upload") { req async throws -> String in
            struct FileUpload: Content {
                var file: File
            }
            
            let upload = try req.content.decode(FileUpload.self)
            let file = upload.file
            
            // 检查上传文件是否为空
            guard file.data.readableBytes > 0 else {
                throw Abort(.badRequest, reason: "文件为空")
            }
            
//            // 获取上传文件的原始文件名
//            let filename = file.filename
//            let savePath = req.application.directory.publicDirectory + "uploads/" + filename
            
            let filename = file.filename
//                let uploadsFolder = req.application.directory.publicDirectory + "uploads/"
                
//                // ✅ 自动创建 uploads 文件夹（如果不存在）
//                try FileManager.default.createDirectory(
//                    atPath: uploadsFolder,
//                    withIntermediateDirectories: true,
//                    attributes: nil
//                )
                
                // 保存路径
//                let savePath = uploadsFolder + filename
            let publicDir = req.application.directory.publicDirectory
            let savePath = publicDir + "uploads/" + filename

            
            // 保存文件到 Public/uploads 目录
            try await req.fileio.writeFile(file.data, at: savePath)
            
            // 返回可公开访问的 URL
            let url = "/uploads/" + filename
            return url
        }
    }
}
