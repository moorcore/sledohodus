//
//  TrackerDetailView.swift
//  Sledohodus
//
//  Created by Maxim on 22. 11. 2025..
//

import SwiftUI

struct TrackerDetailView: View {
    @StateObject private var viewModel: TrackerDetailViewModel
    
    init(tracker: Tracker) {
        _viewModel = StateObject(wrappedValue: TrackerDetailViewModel(tracker: tracker))
    }
    
    var body: some View {
        List {
            Section("Tracker Information") {
                DetailRowView(
                    title: "Label",
                    value: viewModel.tracker.label,
                    icon: "tag"
                )
                
                DetailRowView(
                    title: "Model",
                    value: viewModel.formattedModel,
                    icon: "iphone.gen3"
                )
                
                DetailRowView(
                    title: "Device ID",
                    value: viewModel.formattedDeviceId,
                    icon: "number"
                )
            }
            
            Section("Additional Information") {
                DetailRowView(
                    title: "Source ID",
                    value: "\(viewModel.tracker.source.id)",
                    icon: "link"
                )
                
                DetailRowView(
                    title: "Tracker ID",
                    value: "\(viewModel.tracker.id)",
                    icon: "number.circle"
                )
                
                if viewModel.tracker.phone != nil {
                    DetailRowView(
                        title: "Phone",
                        value: viewModel.formattedPhone,
                        icon: "phone"
                    )
                }
                
                if viewModel.tracker.description != nil {
                    DetailRowView(
                        title: "Description",
                        value: viewModel.formattedDescription,
                        icon: "text.alignleft"
                    )
                }
            }
        }
        .navigationTitle("Tracker Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct DetailRowView: View {
    let title: String
    let value: String
    let icon: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 24)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.montserratCaption)
                    .foregroundColor(.secondary)
                
                Text(value)
                    .font(.montserratBody)
                    .foregroundColor(.primary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    NavigationView {
        TrackerDetailView(
            tracker: Tracker(
                id: 1,
                source: Source(id: 1, label: "Source 1"),
                label: "Test Tracker",
                model: "iPhone 12",
                deviceId: "DEV123",
                phone: "+1234567890",
                description: "Test description"
            )
        )
    }
}
