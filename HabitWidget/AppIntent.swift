//
//  AppIntent.swift
//  HabitWidget
//
//  Created by Lika Demetrashvili on 12/16/26.
//

import WidgetKit
import AppIntents
import SwiftData

struct ConfigurationAppIntent: WidgetConfigurationIntent {
    static var title: LocalizedStringResource { "Configuration" }
    static var description: IntentDescription { "This is an example widget." }

    // An example configurable parameter.
    @Parameter(title: "Favorite Emoji", default: "😃")
    var favoriteEmoji: String
}

struct IncrementHabitIntent: AppIntent {
    static var title: LocalizedStringResource = "Increment Habit"
    
    func perform() async throws -> some IntentResult {
        let context = ModelContext(SharedContainer.shared)
        
        let descriptor = FetchDescriptor<Habit>()
        let habits = try context.fetch(descriptor)
        
        if let habit = habits.first {
            habit.increment()
            try context.save()
        }
        
        return .result()
    }
}
