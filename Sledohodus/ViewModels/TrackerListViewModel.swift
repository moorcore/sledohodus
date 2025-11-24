//
//  TrackerListViewModel.swift
//  Sledohodus
//
//  Created by Maxim on 22. 11. 2025..
//

import Foundation
import SwiftUI

@MainActor
class TrackerListViewModel: ObservableObject {
    @Published var trackers: [Tracker] = []
    
    @Published var isLoading: Bool = false
    
    @Published var errorMessage: String?
    
    var hasError: Bool {
        errorMessage != nil
    }
    
    private let authService: AuthService
    
    private let trackerService: TrackerService
    
    private let sessionStorage: SessionStorage
    
    private var sessionHash: String?
        
    init(
        authService: AuthService = AuthService(),
        trackerService: TrackerService = TrackerService(),
        sessionStorage: SessionStorage = SessionStorage()
    ) {
        self.authService = authService
        self.trackerService = trackerService
        self.sessionStorage = sessionStorage
    }

    func loadTrackers() async {
        isLoading = true
        errorMessage = nil
        
        if let savedHash = sessionStorage.getHash() {
            sessionHash = savedHash
            await fetchTrackers(hash: savedHash)
        } else {
            await authenticateAndLoadTrackers()
        }
        
        isLoading = false
    }
    
    func refreshTrackers() async {
        if let hash = sessionHash ?? sessionStorage.getHash() {
            await fetchTrackers(hash: hash)
        } else {
            await authenticateAndLoadTrackers()
        }
    }

    private func authenticateAndLoadTrackers() async {
        let authResult = await withCheckedContinuation { (continuation: CheckedContinuation<Result<String, APIError>, Never>) in
            authService.authenticate { result in
                continuation.resume(returning: result)
            }
        }
        
        switch authResult {
        case .success(let hash):
            sessionStorage.saveHash(hash)
            sessionHash = hash
            
            await fetchTrackers(hash: hash)
            
        case .failure(let error):
            errorMessage = error.localizedDescription
            print("❌ [TrackerListViewModel] Authentication failed: \(error.localizedDescription)")
        }
    }
    
    private func fetchTrackers(hash: String) async {
        let result = await withCheckedContinuation { (continuation: CheckedContinuation<Result<[Tracker], APIError>, Never>) in
            trackerService.getTrackerList(hash: hash) { result in
                continuation.resume(returning: result)
            }
        }
        
        switch result {
        case .success(let trackers):
            self.trackers = trackers
            errorMessage = nil
            print("✅ [TrackerListViewModel] Loaded \(trackers.count) trackers")
            
        case .failure(let error):
            if case .wrongHash = error {
                print("⚠️ [TrackerListViewModel] Wrong hash detected, re-authenticating...")
                sessionStorage.deleteHash()
                sessionHash = nil
                await authenticateAndLoadTrackers()
            } else {
                errorMessage = error.localizedDescription
                print("❌ [TrackerListViewModel] Failed to load trackers: \(error.localizedDescription)")
            }
        }
    }
}
