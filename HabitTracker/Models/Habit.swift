//
//  Habit.swift
//  HabitTracker
//
//  Created by Lika Demetrashvili on 12/16/26.
//

import Foundation
import SwiftData

@Model
final class Habit {
    var title: String
    var targetCount: Int
    var currentCount: Int = 0
    var iconName: String

    init(title: String, targetCount: Int, currentCount: Int, iconName: String) {
            self.title = title
            self.iconName = iconName
            self.targetCount = max(targetCount, 1)
            self.currentCount = min(max(currentCount, 0), self.targetCount)
    }

    var progress: Double {
        guard targetCount > 0 else { return 0 }

        return min(Double(currentCount) / Double(targetCount), 1.0)
    }

    func increment() {
        if currentCount < targetCount {
            currentCount += 1
        }
    }
}
