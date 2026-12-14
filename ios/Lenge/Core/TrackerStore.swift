import Foundation
import Observation

@MainActor @Observable
final class TrackerStore {
    enum Notice: Equatable { case saveFailed, dayChanged, invalidChange }

    private(set) var state = TrackerState()
    private(set) var today: TrackerDay
    private(set) var loadFailed = false
    var notice: Notice?
    private let repository: any TrackerRepository
    private let clock: () -> Date

    init(repository: any TrackerRepository, clock: @escaping () -> Date = Date.init) {
        self.repository = repository
        self.clock = clock
        today = TrackerDay(containing: clock())
        reload()
    }

    func refreshDay() {
        today = TrackerDay(containing: clock())
    }

    func reload() {
        do {
            state = try repository.load()
            loadFailed = false
        } catch {
            loadFailed = true
        }
        refreshDay()
    }

    @discardableResult
    func addHabit(name: String) -> Bool {
        update { try $0.addHabit(name: name, now: $1) }
    }

    func setCompleted(_ completed: Bool, habitID: UUID, on displayedDay: TrackerDay) {
        update { try $0.setCompleted(completed, habitID: habitID, on: displayedDay, now: $1) }
    }

    @discardableResult
    private func update(_ change: (inout TrackerState, Date) throws -> Void) -> Bool {
        guard !loadFailed else { return false }
        let now = clock()
        today = TrackerDay(containing: now)
        var candidate = state
        do {
            try change(&candidate, now)
        } catch TrackerError.notToday {
            notice = .dayChanged
            return false
        } catch {
            notice = .invalidChange
            return false
        }
        do {
            try repository.save(candidate)
            state = candidate // Publish only after a successful durable write.
            return true
        } catch {
            notice = .saveFailed
            return false
        }
    }
}
