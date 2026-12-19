//
//  HabitListView.swift
//  HabitTracker
//
//  Created by Lika Demetrashvili on 12/16/26.
//

import SwiftUI
import SwiftData

struct HabitListView: View {
    @Query private var habits: [Habit]
    @Environment(\.modelContext) private var modelContext
    @State private var showingAddSheet = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(habits) { habit in
                    HStack {
                        Image(systemName: habit.iconName)

                        Text("\(habit.title): \(habit.currentCount) / \(habit.targetCount)")

                        Spacer()

                        Button("+1") {
                            habit.increment()
                        }
                    }
                }
                .onDelete(perform: deleteHabits)
            }
            .navigationTitle("Habits")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                AddHabitView()
            }
        }
    }

    private func deleteHabits(at offsets: IndexSet) {
        for index in offsets {
            let habit = habits[index]
            modelContext.delete(habit)
        }
    }
}
