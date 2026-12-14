import Foundation

enum DayStatus: String {
    case done, missed, inProgress, notDue
}

struct Habit: Identifiable, Codable, Equatable {
    let id: UUID
    let name: String
    let createdOn: TrackerDay
    fileprivate(set) var completedDays: Set<TrackerDay> = []

    func status(on day: TrackerDay, today: TrackerDay) -> DayStatus {
        guard day >= createdOn, day <= today else { return .notDue }
        if completedDays.contains(day) { return .done }
        return day == today ? .inProgress : .missed
    }

    /// Only actual successes count. Today is never a miss until the day ends.
    func series(asOf today: TrackerDay) -> Int {
        guard today >= createdOn else { return 0 }
        var successes = 0
        var consecutiveMisses = 0
        var day = createdOn
        while day <= today {
            switch status(on: day, today: today) {
            case .done:
                successes += 1
                consecutiveMisses = 0
            case .missed:
                consecutiveMisses += 1
                if consecutiveMisses >= 2 { successes = 0 }
            case .inProgress, .notDue:
                break
            }
            day = day.adding(days: 1)
        }
        return successes
    }
}

enum TrackerError: Error {
    case invalidName, habitNotFound, notToday, notDue, invalidFile
}

struct TrackerState: Codable, Equatable {
    private(set) var version = 1
    private(set) var habits: [Habit] = []

    static func normalizedName(_ name: String) -> String {
        name.split(whereSeparator: \.isWhitespace).joined(separator: " ")
    }

    static func isValidName(_ name: String) -> Bool {
        let normalized = normalizedName(name)
        return !normalized.isEmpty && normalized.count <= 80
    }

    @discardableResult
    mutating func addHabit(name: String, now: Date) throws -> UUID {
        guard Self.isValidName(name) else { throw TrackerError.invalidName }
        let habit = Habit(id: UUID(), name: Self.normalizedName(name), createdOn: TrackerDay(containing: now))
        habits.append(habit)
        return habit.id
    }

    mutating func setCompleted(_ completed: Bool, habitID: UUID, on day: TrackerDay, now: Date) throws {
        guard day == TrackerDay(containing: now) else { throw TrackerError.notToday }
        guard let index = habits.firstIndex(where: { $0.id == habitID }) else { throw TrackerError.habitNotFound }
        guard day >= habits[index].createdOn else { throw TrackerError.notDue }
        if completed {
            habits[index].completedDays.insert(day)
        } else {
            habits[index].completedDays.remove(day)
        }
    }

    func validate() throws {
        guard version == 1,
              Set(habits.map(\.id)).count == habits.count,
              habits.allSatisfy({ habit in
                  Self.isValidName(habit.name) && habit.completedDays.allSatisfy { $0 >= habit.createdOn }
              }) else { throw TrackerError.invalidFile }
    }
}
