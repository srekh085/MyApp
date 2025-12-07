//
//  NotificationManager.swift
//  MyApp
//
//  Created by AI Assistant on 2025-12-07.
//

import Foundation
import UserNotifications

class NotificationManager {
    static let shared = NotificationManager()

    private init() {}

    func requestPermissions() async -> Bool {
        do {
            let granted = try await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge])
            return granted
        } catch {
            print("Error requesting permissions: \(error)")
            return false
        }
    }

    func scheduleNotifications(for item: Item) async -> [String] {
        var ids: [String] = []
        let totalMinutes = item.durationHours * 60
        let count = (totalMinutes + item.intervalMinutes) / item.intervalMinutes // Ceiling division

        for i in 1..<count {
            let timeInterval = Double(i * item.intervalMinutes * 60)
            let trigger = UNTimeIntervalNotificationTrigger(timeInterval: timeInterval, repeats: false)
            let content = UNMutableNotificationContent()
            content.title = item.text
            content.sound = .default

            let id = UUID().uuidString
            let request = UNNotificationRequest(identifier: id, content: content, trigger: trigger)

            do {
                try await UNUserNotificationCenter.current().add(request)
                ids.append(id)
            } catch {
                print("Error scheduling notification: \(error)")
            }
        }
        return ids
    }

    func cancelNotifications(for item: Item) {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: item.notificationIds)
    }
}
