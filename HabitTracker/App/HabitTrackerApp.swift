//
//  HabitTrackerApp.swift
//  HabitTracker
//
//  Created by Lika Demetrashvili on 12/16/26.
//

import SwiftUI
import SwiftData

@main
struct HabitTrackerApp: App {
    var body: some Scene {
        WindowGroup {
            HabitListView()
        }
        .modelContainer(SharedContainer.shared)
    }
}
