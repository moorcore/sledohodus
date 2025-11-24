//
//  TrackerListView.swift
//  Sledohodus
//
//  Created by Maxim on 22. 11. 2025..
//

import SwiftUI

struct TrackerListView: View {
    @StateObject private var viewModel = TrackerListViewModel()
    
    @State private var showErrorAlert = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                if viewModel.trackers.isEmpty && !viewModel.isLoading {
                    VStack(spacing: 16) {
                        Image(systemName: "location.slash")
                            .font(.system(size: 50))
                            .foregroundColor(.gray)
                        Text("No trackers found")
                            .font(.montserratHeadline)
                            .foregroundColor(.gray)
                        if let errorMessage = viewModel.errorMessage {
                            Text(errorMessage)
                                .font(.montserratCaption)
                                .foregroundColor(.red)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal)
                        }
                    }
                } else {
                    List {
                        ForEach(viewModel.trackers) { tracker in
                            NavigationLink(destination: TrackerDetailView(tracker: tracker)) {
                                TrackerRowView(tracker: tracker)
                            }
                        }
                    }
                    .refreshable {
                        await viewModel.refreshTrackers()
                    }
                }
                
                if viewModel.isLoading {
                    ProgressView()
                        .scaleEffect(1.5)
                }
            }
            .navigationTitle("GPS Trackers")
            .task {
                await viewModel.loadTrackers()
            }
            .onChange(of: viewModel.hasError) { hasError in
                showErrorAlert = hasError
            }
            .alert("Error", isPresented: $showErrorAlert) {
                Button("OK") {
                    viewModel.errorMessage = nil
                }
                Button("Retry") {
                    Task {
                        await viewModel.loadTrackers()
                    }
                }
            } message: {
                if let errorMessage = viewModel.errorMessage {
                    Text(errorMessage)
                }
            }
        }
    }
}

struct TrackerRowView: View {
    let tracker: Tracker
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(tracker.label)
                .font(.montserratHeadline)
                .foregroundColor(.primary)
            
            HStack(spacing: 16) {
                if let model = tracker.model {
                    Label(model, systemImage: "device.iphone")
                        .font(.montserratCaption)
                        .foregroundColor(.secondary)
                }
                
                if let deviceId = tracker.deviceId {
                    Label(deviceId, systemImage: "number")
                        .font(.montserratCaption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    TrackerListView()
}
