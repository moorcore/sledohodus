//
//  APIService.swift
//  Sledohodus
//
//  Created by Maxim on 22. 11. 2025..
//

import Foundation

final class APIService {
    static let baseURL = "https://api.eu.navixy.com/v2/"
    
    private let session: URLSession
    
    init() {
        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = 30
        configuration.timeoutIntervalForResource = 60
        
        self.session = URLSession(configuration: configuration)
    }
    
    func get<T: Decodable & Sendable>(
        endpoint: String,
        hash: String?,
        completion: @escaping @Sendable (Result<T, APIError>) -> Void
    ) {
        guard let url = URL(string: Self.baseURL + endpoint) else {
            DispatchQueue.main.async {
                completion(.failure(.unknown))
            }
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        if let hash = hash {
            var components = URLComponents(url: url, resolvingAgainstBaseURL: false)
            components?.queryItems = [URLQueryItem(name: "hash", value: hash)]
            if let urlWithHash = components?.url {
                request.url = urlWithHash
            }
        }
        
        Self.logRequest(request)
        
        let capturedRequest = request
        
        session.dataTask(with: capturedRequest) { [capturedRequest] data, response, error in
            Self.logResponse(request: capturedRequest, data: data, response: response, error: error)
            
            if let error = error {
                DispatchQueue.main.async {
                    completion(.failure(.networkError(message: error.localizedDescription)))
                }
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse else {
                DispatchQueue.main.async {
                    completion(.failure(.unknown))
                }
                return
            }
            
            guard let data = data else {
                DispatchQueue.main.async {
                    completion(.failure(.unknown))
                }
                return
            }
            
            if let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
               let error = json["error"] as? [String: Any],
               let code = error["code"] as? Int,
               code == 2 { // Код 2 означает wrong hash в Navixy API
                DispatchQueue.main.async {
                    completion(.failure(.wrongHash))
                }
                return
            }
            
            guard (200...299).contains(httpResponse.statusCode) else {
                DispatchQueue.main.async {
                    // Дополнительная проверка на wrong hash по статус коду
                    if httpResponse.statusCode == 401 || httpResponse.statusCode == 403 {
                        completion(.failure(.wrongHash))
                    } else {
                        completion(.failure(.invalidStatusCode(httpResponse.statusCode)))
                    }
                }
                return
            }
            
            do {
                let decoder = JSONDecoder()
                decoder.keyDecodingStrategy = .convertFromSnakeCase
                let result = try decoder.decode(T.self, from: data)
                DispatchQueue.main.async {
                    completion(.success(result))
                }
            } catch {
                DispatchQueue.main.async {
                    completion(.failure(.decodingError(message: error.localizedDescription)))
                }
            }
        }.resume()
    }
    
    func post<T: Decodable & Sendable>(
        endpoint: String,
        parameters: [String: Any],
        completion: @escaping @Sendable (Result<T, APIError>) -> Void
    ) {
        guard let url = URL(string: Self.baseURL + endpoint) else {
            DispatchQueue.main.async {
                completion(.failure(.unknown))
            }
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        do {
            let jsonData = try JSONSerialization.data(withJSONObject: parameters)
            request.httpBody = jsonData
        } catch {
            DispatchQueue.main.async {
                completion(.failure(.decodingError(message: error.localizedDescription)))
            }
            return
        }
        
        Self.logRequest(request)
        
        let capturedRequest = request
        
        session.dataTask(with: capturedRequest) { [capturedRequest] data, response, error in
            Self.logResponse(request: capturedRequest, data: data, response: response, error: error)
            
            if let error = error {
                DispatchQueue.main.async {
                    completion(.failure(.networkError(message: error.localizedDescription)))
                }
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse else {
                DispatchQueue.main.async {
                    completion(.failure(.unknown))
                }
                return
            }
            
            guard (200...299).contains(httpResponse.statusCode) else {
                DispatchQueue.main.async {
                    completion(.failure(.invalidStatusCode(httpResponse.statusCode)))
                }
                return
            }
            
            guard let data = data else {
                DispatchQueue.main.async {
                    completion(.failure(.unknown))
                }
                return
            }
            
            do {
                let decoder = JSONDecoder()
                decoder.keyDecodingStrategy = .convertFromSnakeCase
                let result = try decoder.decode(T.self, from: data)
                DispatchQueue.main.async {
                    completion(.success(result))
                }
            } catch {
                DispatchQueue.main.async {
                    completion(.failure(.decodingError(message: error.localizedDescription)))
                }
            }
        }.resume()
    }

    private static func logRequest(_ request: URLRequest) {
        print("🌐 [API Request]")
        print("   Method: \(request.httpMethod ?? "UNKNOWN")")
        print("   URL: \(request.url?.absoluteString ?? "N/A")")
        
        if let headers = request.allHTTPHeaderFields, !headers.isEmpty {
            print("   Headers: \(headers)")
        }
        
        if let body = request.httpBody,
           let bodyString = String(data: body, encoding: .utf8) {
            print("   Body: \(bodyString)")
        }
    }
    
    private static func logResponse(
        request: URLRequest,
        data: Data?,
        response: URLResponse?,
        error: Error?
    ) {
        print("📥 [API Response]")
        print("   URL: \(request.url?.absoluteString ?? "N/A")")
        
        if let httpResponse = response as? HTTPURLResponse {
            print("   Status Code: \(httpResponse.statusCode)")
            if let headers = httpResponse.allHeaderFields as? [String: Any] {
                print("   Headers: \(headers)")
            }
        }
        
        if let error = error {
            print("   Error: \(error.localizedDescription)")
        }
        
        if let data = data,
           let jsonString = String(data: data, encoding: .utf8) {
            let preview = jsonString.count > 1000
                ? String(jsonString.prefix(1000)) + "..."
                : jsonString
            print("   Body: \(preview)")
        }
    }
}

