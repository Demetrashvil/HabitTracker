//
//  AddHabitView.swift.swift
//  HabitTracker
//
//  Created by Lika Demetrashvili on 12/19/26.
//

import SwiftUI
import SwiftData

struct AddHabitView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var title = ""
    @State private var targetCount = 8
    @State private var selectedIcon = "drop.fill"

    private let icons = [
        "drop.fill",
        "figure.run",
        "book.fill",
        "flame.fill",
        "bed.double.fill",
        "dumbbell.fill",
        "leaf.fill",
        "laptopcomputer"
    ]

    private var trimmedTitle: String {
        title.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Habit Details") {
                    TextField("Habit name (e.g., Water)", text: $title)
                    Stepper("Target: \(targetCount)", value: $targetCount, in: 1...30)
                }

                Section("Icon") {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 12) {
                        ForEach(icons, id: \.self) { icon in
                            Button {
                                selectedIcon = icon
                            } label: {
                                Image(systemName: icon)
                                    .font(.title2)
                                    .frame(maxWidth: .infinity, minHeight: 44)
                                    .background(selectedIcon == icon ? Color.accentColor.opacity(0.2) : Color.secondary.opacity(0.1))
                                    .foregroundStyle(selectedIcon == icon ? Color.accentColor : Color.primary)
                                    .clipShape(RoundedRectangle(cornerRadius: 10))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.vertical, 4)
                }
            }
            .navigationTitle("New Habit")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let newHabit = Habit(
                            title: trimmedTitle,
                            targetCount: targetCount,
                            currentCount: 0,
                            iconName: selectedIcon
                        )
                        modelContext.insert(newHabit)
                        dismiss()
                    }
                    .disabled(trimmedTitle.isEmpty)
                }
            }
        }
    }
}

#Preview {
    AddHabitView()
        .modelContainer(for: Habit.self, inMemory: true)
}
