//
//  AuthService.swift
//  Sledohodus
//
//  Created by Maxim on 22. 11. 2025..
//
//  API endpoint: user/auth
//  https://www.navixy.com/docs/navixy-api/user-api/backend-api/resources/commons/user/index#auth
//

import Foundation

class AuthService {
    private static let login = "demo-eu@navixy.com"
    private static let password = "123456"
    
    private let apiService: APIService
    
    init(apiService: APIService = APIService()) {
        self.apiService = apiService
    }

    func authenticate(completion: @escaping @Sendable (Result<String, APIError>) -> Void) {
        let parameters: [String: Any] = [
            "login": Self.login,
            "password": Self.password
        ]
        
        apiService.post(
            endpoint: "user/auth",
            parameters: parameters,
            completion: { (result: Result<AuthResponse, APIError>) in
                switch result {
                case .success(let authResponse):
                    completion(.success(authResponse.hash))
                case .failure(let error):
                    completion(.failure(error))
                }
            }
        )
    }
}
