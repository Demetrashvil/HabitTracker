//
//  README.md
//  HabitTracker
//
//  Created by Lika Demetrashvili on 12/19/26.
//

# HabitTracker

A native iOS habit-tracking app built with **SwiftUI**, **SwiftData**, and an interactive **WidgetKit** extension synced in real time via **App Groups** and **App Intents**.

## Features

- **Habit Management:** Create custom habits with a title, daily target, and SF Symbol icon (`AddHabitView`).
- **Quick Progress Tracking:** Increment daily progress with a single tap directly inside the app (`HabitListView`) or from the Home Screen widget.
- **Swipe to Delete:** Remove habits effortlessly with native list deletion.
- **Interactive Home Screen Widget:** Displays habit title and progress (`currentCount / targetCount`) with a `+1` button powered by `AppIntent` — no need to open the app.
- **Shared Persistence:** Seamless data sync between the main app and `HabitWidgetExtension` using a shared SwiftData `ModelContainer` configured with App Groups.

## Screenshots

| Habit List | Add Habit | Interactive Widget |
| :---: | :---: | :---: |
| ![List](screenshots/list.png) | ![Add Habit](screenshots/add.png) | ![Widget](screenshots/widget.png) |

## Tech Stack

- **UI:** SwiftUI (`NavigationStack`, `List`, `Form`, `LazyVGrid`, `.sheet`)
- **Data & Persistence:** SwiftData (`@Model`, `@Query`, `ModelContext`, `FetchDescriptor`)
- **Widgets & Interactivity:** WidgetKit (`AppIntentTimelineProvider`), App Intents (`IncrementHabitIntent`)
- **Data Sharing:** App Groups (`group.com.demetrashvil.habitwidget`) with a shared `ModelContainer`
- **Architecture:** MVVM

## Project Structure

```text
HabitTracker/
├── HabitTracker/
│   ├── App/
│   │   └── HabitTrackerApp.swift      # Entry point connected to SharedContainer
│   ├── Models/
│   │   ├── Habit.swift                # @Model class with progress & increment()
│   │   └── ModelContainer.swift       # SharedContainer using App Group identifier
│   └── Views/
│       ├── HabitListView.swift        # Main list, +1 button, swipe-to-delete
│       └── AddHabitView.swift         # Modal form for creating new habits
└── HabitWidget/
    ├── AppIntent.swift                # IncrementHabitIntent for widget taps
    └── HabitWidget.swift              # TimelineProvider & Widget Entry View
