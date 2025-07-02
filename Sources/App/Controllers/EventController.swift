//
//  EventController.swift
//  Familyapp
//
//  Created by 苏婷婷 on 2025/4/23.
//

import Vapor
import SwiftUI


struct EventController: RouteCollection {
    func boot(routes: any RoutesBuilder) throws {
        let eventsRoute = routes.grouped("calendar", "events")
        eventsRoute.get(use: getAllEvents) // 获取所有事件
        eventsRoute.get(":familyID", use: getEventsForFamily) // 获取特定家庭的事件
        eventsRoute.post(use: createEvent) // 创建新的事件
        eventsRoute.delete(":id", use: deleteEvent) // 删除事件

    }

    // 获取所有事件
    func getAllEvents(req: Request) throws -> EventLoopFuture<[Event]> {
        return Event.query(on: req.db).all()
    }

    // 获取特定家庭的事件
    func getEventsForFamily(req: Request) throws -> EventLoopFuture<[Event]> {
        let familyID = try req.parameters.require("familyID", as: UUID.self)
        
        return Event.query(on: req.db)
            .filter(\.$familyID, .equal, familyID)
            .all()
    }

    // 创建事件
    func createEvent(req: Request) throws -> EventLoopFuture<Event> {
        print("Received request to create event") 
        let event = try req.content.decode(Event.self)
        
        // Add logging to check the received data
            print("Received event: \(event)")
        
        return event.save(on: req.db).map { event }
    }
    
    //删除事件
    func deleteEvent(req: Request) throws -> EventLoopFuture<HTTPStatus> {
        guard let id = req.parameters.get("id", as: UUID.self) else {
            throw Abort(.badRequest, reason: "Invalid event ID.")
        }

        return Event.find(id, on: req.db)
            .unwrap(or: Abort(.notFound, reason: "Event not found."))
            .flatMap { event in
                return event.delete(on: req.db)
            }
            .transform(to: .ok)
    }

}
