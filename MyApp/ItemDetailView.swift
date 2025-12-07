//
//  ItemDetailView.swift
//  MyApp
//
//  Created by AI Assistant on 2025-12-07.
//

import SwiftUI

struct ItemDetailView: View {
    let item: Item

    var body: some View {
        Form {
            Section("Notification Text") {
                TextField("Text", text: Binding(get: { item.text }, set: { item.text = $0 }), axis: .vertical)
                    .disabled(item.isActive)
            }
            Section("Duration (Hours)") {
                Picker("Hours", selection: Binding(get: { item.durationHours }, set: { item.durationHours = $0 })) {
                    ForEach(1...5, id: \.self) { hour in
                        Text("\(hour)").tag(hour)
                    }
                }
                .pickerStyle(.menu)
                .disabled(item.isActive)
            }
            Section("Interval (Minutes)") {
                Picker("Minutes", selection: Binding(get: { item.intervalMinutes }, set: { item.intervalMinutes = $0 })) {
                    ForEach(1...60, id: \.self) { minute in
                        Text("\(minute)").tag(minute)
                    }
                }
                .pickerStyle(.menu)
                .disabled(item.isActive)
            }
            Section {
                if item.isActive {
                    Button("End") {
                        endNotifications()
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.red)
                } else {
                    Button("Start") {
                        startNotifications()
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.green)
                }
            }
        }
        .navigationTitle("Item Details")
    }

    private func startNotifications() {
        guard !item.text.isEmpty && (1...5).contains(item.durationHours) && (1...60).contains(item.intervalMinutes) else {
            return
        }
        Task {
            item.isActive = true
            item.startTime = Date()
            item.notificationIds = await NotificationManager.shared.scheduleNotifications(for: item)
        }
    }

    private func endNotifications() {
        item.isActive = false
        item.startTime = nil
        NotificationManager.shared.cancelNotifications(for: item)
        item.notificationIds = []
    }
}

#Preview {
    let item = Item(text: "Sample", durationHours: 2, intervalMinutes: 30)
    ItemDetailView(item: item)
}