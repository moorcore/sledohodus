//
//  Tracker.swift
//  Sledohodus
//
//  Created by Maxim on 22. 11. 2025..
//

// API: https://www.navixy.com/docs/navixy-api/user-api/backend-api/resources/tracking/tracker#tracker-object-structure

import Foundation

struct Tracker: Identifiable, Codable {
    let id: Int
    
    let source: Source
    
    let label: String
    
    let model: String?
    
    let deviceId: String?
    
    let phone: String?
    let description: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case source
        case label
        case model
        case deviceId = "device_id"
        case phone
        case description
    }
}

struct Source: Codable {
    let id: Int
    
    let label: String?
}
