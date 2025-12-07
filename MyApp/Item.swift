//
//  Item.swift
//  MyApp
//
//  Created by Sirjan Singh Rekhi on 2025-12-07.
//

import Foundation
import SwiftData

@Model
final class Item {
    var text: String
    var durationHours: Int
    var intervalMinutes: Int
    var isActive: Bool
    var startTime: Date?
    var notificationIds: [String]

    init(text: String, durationHours: Int, intervalMinutes: Int) {
        self.text = text
        self.durationHours = durationHours
        self.intervalMinutes = intervalMinutes
        self.isActive = false
        self.startTime = nil
        self.notificationIds = []
    }
}
