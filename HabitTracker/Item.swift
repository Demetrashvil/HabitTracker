//
//  Item.swift
//  HabitTracker
//
//  Created by Lika Demetrashvili on 12/16/26.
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
