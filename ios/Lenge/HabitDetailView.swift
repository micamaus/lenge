import SwiftUI

@MainActor
struct HabitDetailView: View {
    let store: TrackerStore
    let habitID: UUID

    var body: some View {
        ZStack {
            TrackerCanvas()
            if let habit = store.state.habits.first(where: { $0.id == habitID }) {
                let today = store.today
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        Text(habit.name).font(.largeTitle.bold()).fixedSize(horizontal: false, vertical: true)
                        HStack(spacing: 12) {
                            CompletionButton(habit: habit, day: today, store: store)
                            Text(habit.completedDays.contains(today) ? LocalizedStringKey("Done today") : LocalizedStringKey("In progress")).font(.headline)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .trackerCard()

                        VStack(alignment: .leading, spacing: 12) {
                            Text(habit.series(asOf: today), format: .number)
                                .font(.system(.largeTitle, design: .default, weight: .bold))
                            Text("Series successes").font(.headline)
                            Text("One missed day keeps your series. Two in a row reset it. Only completed days add to the count; today stays open until midnight.")
                                .font(.subheadline).foregroundStyle(.secondary)
                            if habit.status(on: today.adding(days: -1), today: today) == .missed {
                                Text("It happens. Let’s keep going today.").font(.subheadline.weight(.semibold))
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .trackerCard()
                        HabitHeatmap(habit: habit, today: today)
                            .trackerCard()
                        LocalStorageNote()
                    }
                    .padding(20)
                }
            }
        }
        .navigationTitle("Your habit")
        .navigationBarTitleDisplayMode(.inline)
    }
}

@MainActor
private struct HabitHeatmap: View {
    let habit: Habit
    let today: TrackerDay

    var body: some View {
        let days = today.historyDays
        VStack(alignment: .leading, spacing: 16) {
            Text("Last 12 weeks").font(.headline)
            HStack(alignment: .top, spacing: 4) {
                ForEach(0..<12) { week in
                    VStack(spacing: 4) {
                        ForEach(0..<7) { weekday in
                            let day = days[week * 7 + weekday]
                            HistoryCell(status: habit.status(on: day, today: today))
                                .accessibilityElement(children: .ignore)
                                .accessibilityLabel(Text(day.start, format: day.dateStyle))
                                .accessibilityValue(Text(habit.status(on: day, today: today).label))
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity)
            ViewThatFits(in: .horizontal) {
                HStack(spacing: 12) { legend }
                VStack(alignment: .leading, spacing: 8) { legend }
            }
            Text("Weeks run Monday to Sunday, top to bottom. Includes this week. History is read-only.")
                .font(.footnote).foregroundStyle(.secondary)
        }
    }

    @ViewBuilder private var legend: some View {
        ForEach([DayStatus.done, .missed, .inProgress, .notDue], id: \.rawValue) { status in
            HStack(spacing: 4) {
                HistoryCell(status: status).accessibilityHidden(true)
                Text(status.label).font(.caption)
            }
        }
    }
}

private extension DayStatus {
    var label: LocalizedStringKey {
        switch self {
        case .done: "Done"
        case .missed: "Missed"
        case .inProgress: "In progress"
        case .notDue: "Not due"
        }
    }
}

@MainActor
private struct HistoryCell: View {
    let status: DayStatus

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 4)
                .fill(status == .done ? Color.lengeLime : Color(uiColor: .tertiarySystemFill))
            if status == .done || status == .missed {
                Image(systemName: status == .done ? "checkmark" : "minus")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundStyle(status == .done ? Color.lengeInk : Color.primary)
            } else {
                RoundedRectangle(cornerRadius: 4)
                    .strokeBorder(style: StrokeStyle(lineWidth: 1, dash: status == .inProgress ? [2, 1] : []))
                    .foregroundStyle(status == .inProgress ? Color.lengeAccent : Color.secondary)
            }
        }
        .frame(minWidth: 8, maxWidth: 18)
        .frame(height: 18)
    }
}
