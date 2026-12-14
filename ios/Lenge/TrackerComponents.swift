import SwiftUI

extension Color {
    static let lengeInk = Color(red: 14 / 255, green: 14 / 255, blue: 16 / 255)
    static let lengeLime = Color(red: 182 / 255, green: 242 / 255, blue: 58 / 255)
    static let lengeBlue = Color(red: 47 / 255, green: 91 / 255, blue: 1)
    static let lengeAccent = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.60, green: 0.70, blue: 1, alpha: 1)
            : UIColor(red: 47 / 255, green: 91 / 255, blue: 1, alpha: 1)
    })
}

@MainActor
struct TrackerCanvas: View {
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        (colorScheme == .dark ? Color.lengeInk : Color(red: 250 / 255, green: 250 / 255, blue: 247 / 255))
            .ignoresSafeArea()
    }
}

extension View {
    func trackerCard() -> some View {
        padding(20)
            .background(Color(uiColor: .secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 24))
    }
}

extension TrackerDay {
    var dateStyle: Date.FormatStyle {
        Date.FormatStyle(date: .complete, time: .omitted, locale: Locale(identifier: "en"),
                         calendar: Self.calendar, timeZone: Self.calendar.timeZone)
    }
}

@MainActor
struct CompletionButton: View {
    let habit: Habit
    let day: TrackerDay
    let store: TrackerStore
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private var done: Bool { habit.completedDays.contains(day) }

    var body: some View {
        Button {
            withAnimation(reduceMotion ? nil : .easeInOut(duration: 0.18)) {
                store.setCompleted(!done, habitID: habit.id, on: day)
            }
        } label: {
            ZStack {
                Circle().fill(done ? Color.lengeLime : Color.clear)
                Circle().strokeBorder(done ? Color.lengeLime : Color.primary.opacity(0.6), lineWidth: 2)
                if done {
                    Image(systemName: "checkmark").font(.title3.bold()).foregroundStyle(Color.lengeInk)
                }
            }
            .frame(width: 44, height: 44)
            .padding(2)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(Text(habit.name))
        .accessibilityValue(done ? Text("Done today") : Text("In progress"))
        .accessibilityHint(done ? Text("Double-tap to undo today’s check.") : Text("Double-tap to mark today as done."))
        .accessibilityAddTraits(done ? .isSelected : [])
    }
}

@MainActor
struct LocalStorageNote: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Label("Saved on this iPhone only", systemImage: "internaldrive")
            Text("No account or sync yet. Deleting the app removes this local tracker.")
            Text("Day resets at midnight · Europe/Berlin")
        }
        .font(.footnote)
        .foregroundStyle(.secondary)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
