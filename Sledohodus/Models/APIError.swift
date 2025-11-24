//
//  APIError.swift
//  Sledohodus
//
//  Created by Maxim on 22. 11. 2025..
//

import Foundation

enum APIError: LocalizedError, Sendable {
    case wrongHash
    
    case networkError(message: String)
    
    case decodingError(message: String)
    
    case invalidStatusCode(Int)
    
    case unknown
    
    var errorDescription: String? {
        switch self {
        case .wrongHash:
            return "Session hash is invalid. Re-authentication required."
        case .networkError(let message):
            return "Network error: \(message)"
        case .decodingError(let message):
            return "Decoding error: \(message)"
        case .invalidStatusCode(let code):
            return "Invalid status code: \(code)"
        case .unknown:
            return "Unknown error occurred"
        }
    }
}
