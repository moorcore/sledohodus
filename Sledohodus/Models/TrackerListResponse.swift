//
//  TrackerListResponse.swift
//  Sledohodus
//
//  Created by Maxim on 22. 11. 2025..
//

//  API endpoint: tracker/list
// https://www.navixy.com/docs/navixy-api/user-api/backend-api/resources/tracking/tracker#list

import Foundation

struct TrackerListResponse: Codable {
    let list: [Tracker]
    
    enum CodingKeys: String, CodingKey {
        case list
    }
}
