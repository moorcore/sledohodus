//
//  TrackerDetailsViewModel.swift
//  Sledohodus
//
//  Created by Maxim on 22. 11. 2025..
//

import Foundation
import SwiftUI

@MainActor
class TrackerDetailViewModel: ObservableObject {
    @Published var tracker: Tracker
    
    init(tracker: Tracker) {
        self.tracker = tracker
    }
    
    var formattedModel: String {
        tracker.model ?? "N/A"
    }
    
    var formattedDeviceId: String {
        tracker.deviceId ?? "N/A"
    }
    
    var formattedPhone: String {
        tracker.phone ?? "N/A"
    }
    
    var formattedDescription: String {
        tracker.description ?? "N/A"
    }
}
