//
//  ModelContainer.swift
//  HabitTracker
//
//  Created by Lika Demetrashvili on 12/17/26.
//

import SwiftData

enum SharedContainer {
    static var shared: ModelContainer = {
        let schema = Schema([
            Habit.self
        ])
        
        let config = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: false,
            groupContainer: .identifier("group.com.demetrashvil.habitwidget")
        )
        
        do {
            return try ModelContainer(for: schema, configurations: [config])
        } catch {
            fatalError("Failed to create ModelContainer: \(error)")
        }
    }()
}
 
