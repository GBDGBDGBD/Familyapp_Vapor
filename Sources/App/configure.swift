import NIOSSL
import Fluent
import FluentPostgresDriver
import JWTKit
//{{/fluent}}{{#leaf}}import Leaf
import Vapor

// configures your application
public func configure(_ app: Application) async throws {
    
    app.routes.defaultMaxBodySize = "10mb" // 或更大，例如 "50mb"
    app.directory.publicDirectory = "/Users/sutingting/Downloads/Familyapp/Public/"

    
    // 🔐 注册 JWT 签名器（HS256 + 密钥）
        app.jwt.use(.hs256(key: "your-secret-key"))  // ✅ 这里的密钥你自己设，客户端也要用这个解码 token！
    
    // uncomment to serve files from /Public folder
     app.middleware.use(FileMiddleware(publicDirectory: app.directory.publicDirectory))

    // PostgreSQL
    app.databases.use(DatabaseConfigurationFactory.postgres(configuration: .init(
        hostname: "localhost",                // 主机地址
        port: 5432,                           // 端口号
        username: "bytedance",                // 替换为你的PostgreSQL用户名
        password: "1234",                  // 替换为你的PostgreSQL密码
        database: "familyapp",              // 替换为你的数据库名
        tls: .prefer(try .init(configuration: .clientDefault)))
    ), as: .psql)

    app.migrations.add(CreateTodo())
    app.migrations.add(CreateGuide())
    app.migrations.add(CreateUser())
    app.migrations.add(CreateEvent())
    app.migrations.add(CreateFriend())


//    app.views.use(.leaf)

    // register routes
    try routes(app)
}
