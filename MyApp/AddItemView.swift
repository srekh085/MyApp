//
//  AddItemView.swift
//  MyApp
//
//  Created by AI Assistant on 2025-12-07.
//

import SwiftUI
import SwiftData

struct AddItemView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext

    @State private var text = ""
    @State private var durationHours = 1
    @State private var intervalMinutes = 1

    var body: some View {
        NavigationStack {
            Form {
                Section("Notification Text") {
                    TextField("Enter notification text", text: $text)
                }
                Section("Duration (Hours)") {
                    Picker("Hours", selection: $durationHours) {
                        ForEach(1...5, id: \.self) { hour in
                            Text("\(hour)").tag(hour)
                        }
                    }
                    .pickerStyle(.wheel)
                }
                Section("Interval (Minutes)") {
                    Picker("Minutes", selection: $intervalMinutes) {
                        ForEach(1...60, id: \.self) { minute in
                            Text("\(minute)").tag(minute)
                        }
                    }
                    .pickerStyle(.wheel)
                }
            }
            .navigationTitle("Add Item")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveItem()
                    }
                    .disabled(!isValid)
                }
            }
        }
    }

    private var isValid: Bool {
        !text.isEmpty && (1...5).contains(durationHours) && (1...60).contains(intervalMinutes)
    }

    private func saveItem() {
        let newItem = Item(text: text, durationHours: durationHours, intervalMinutes: intervalMinutes)
        modelContext.insert(newItem)
        dismiss()
    }
}

#Preview {
    AddItemView()
        .modelContainer(for: Item.self, inMemory: true)
}
