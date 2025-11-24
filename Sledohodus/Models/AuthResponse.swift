//
//  AuthResponse.swift
//  Sledohodus
//
//  Created by Maxim on 22. 11. 2025..
//

//  API endpoint: user/auth
//  Docs: https://www.navixy.com/docs/navixy-api/user-api/backend-api/resources/commons/user/index#auth

import Foundation

struct AuthResponse: Codable {
    let hash: String
    
    let user: User?
    
    enum CodingKeys: String, CodingKey {
        case hash
        case user
    }
}

struct User: Codable {
    let id: Int?
    let login: String?
}

