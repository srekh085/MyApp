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
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
