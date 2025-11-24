//
//  TrackerService.swift
//  Sledohodus
//
//  Created by Maxim on 22. 11. 2025..
//
//  API endpoints: tracker/list, tracker/get_states

import Foundation

class TrackerService {
    private let apiService: APIService
    
    init(apiService: APIService = APIService()) {
        self.apiService = apiService
    }

    func getTrackerList(
        hash: String,
        completion: @escaping @Sendable (Result<[Tracker], APIError>) -> Void
    ) {
        apiService.get(
            endpoint: "tracker/list",
            hash: hash,
            completion: { (result: Result<TrackerListResponse, APIError>) in
                switch result {
                case .success(let response):
                    completion(.success(response.list))
                case .failure(let error):
                    completion(.failure(error))
                }
            }
        )
    }
}
