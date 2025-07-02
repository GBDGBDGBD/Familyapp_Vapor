//
//  Guide.swift
//  Familyapp
//
//  Created by 苏婷婷 on 2025/3/21.
//
import Fluent
import Vapor

final class Guide: Model, Content, @unchecked Sendable {
    static let schema = "guides"
    
    @ID(key: .id)
    var id: UUID?
    
    @Field(key: "guide_name")
    var guideName: String
    
    @Field(key: "guide_author")
    var guideAuthor: String
    
    @Field(key: "guide_date")
    var guideDate: String
    
    init() {}
    
    init(id: UUID? = nil, guideName: String, guideAuthor: String, guideDate: String) {
        self.id = id
        self.guideName = guideName
        self.guideAuthor = guideAuthor
        self.guideDate = guideDate
    }
}
