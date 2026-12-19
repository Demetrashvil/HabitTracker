//
//  HabitWidget.swift
//  HabitWidget
//
//  Created by Lika Demetrashvili on 12/16/26.
//

import WidgetKit
import SwiftUI
import SwiftData
import AppIntents

struct Provider: AppIntentTimelineProvider {
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), configuration: ConfigurationAppIntent(), title: "Water", currentCount: 0, targetCount: 8)
    }

    func snapshot(for configuration: ConfigurationAppIntent, in context: Context) async -> SimpleEntry {
        let context = ModelContext(SharedContainer.shared)
        let habits = (try? context.fetch(FetchDescriptor<Habit>())) ?? []
        let habit = habits.first
        
        return SimpleEntry(date: Date(), configuration: configuration, title: habit?.title ?? "No habits", currentCount: habit?.currentCount ?? 0, targetCount: habit?.targetCount ?? 1)
    }
    
    func timeline(for configuration: ConfigurationAppIntent, in context: Context) async -> Timeline<SimpleEntry> {
        let context = ModelContext(SharedContainer.shared)
        let habits = (try? context.fetch(FetchDescriptor<Habit>())) ?? []
        let habit = habits.first
        
        var entries: [SimpleEntry] = []

        // Generate a timeline consisting of five entries an hour apart, starting from the current date.
        let currentDate = Date()
        for hourOffset in 0 ..< 5 {
            let entryDate = Calendar.current.date(byAdding: .hour, value: hourOffset, to: currentDate)!
            let entry = SimpleEntry(date: entryDate, configuration: configuration, title: habit?.title ?? "No habits", currentCount: habit?.currentCount ?? 0, targetCount: habit?.targetCount ?? 1)
            entries.append(entry)
        }

        return Timeline(entries: entries, policy: .atEnd)
    }

//    func relevances() async -> WidgetRelevances<ConfigurationAppIntent> {
//        // Generate a list containing the contexts this widget is relevant in.
//    }
}

struct SimpleEntry: TimelineEntry {
    let date: Date
    let configuration: ConfigurationAppIntent
    
    let title: String?
    let currentCount: Int?
    let targetCount: Int?
}

struct HabitWidgetEntryView : View {
    var entry: Provider.Entry

    var body: some View {
        VStack {
            Text(entry.title ?? "No habits")
            
            Text("\(entry.currentCount ?? 0) / \(entry.targetCount ?? 1)")
            
            Button(intent: IncrementHabitIntent()) {
                Text("+1")
            }
            .buttonStyle(.plain)
        }
    }
}

struct HabitWidget: Widget {
    let kind: String = "HabitWidget"

    var body: some WidgetConfiguration {
        AppIntentConfiguration(kind: kind, intent: ConfigurationAppIntent.self, provider: Provider()) { entry in
            HabitWidgetEntryView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
    }
}

extension ConfigurationAppIntent {
    fileprivate static var smiley: ConfigurationAppIntent {
        let intent = ConfigurationAppIntent()
        intent.favoriteEmoji = "😀"
        return intent
    }
    
    fileprivate static var starEyes: ConfigurationAppIntent {
        let intent = ConfigurationAppIntent()
        intent.favoriteEmoji = "🤩"
        return intent
    }
}

#Preview(as: .systemSmall) {
    HabitWidget()
} timeline: {
    SimpleEntry(date: .now, configuration: .smiley, title: "Water", currentCount: 2, targetCount: 8)
    SimpleEntry(date: .now, configuration: .starEyes, title: "Reading", currentCount: 8, targetCount: 8)
}
