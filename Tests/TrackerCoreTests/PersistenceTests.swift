import Foundation
import XCTest
@testable import TrackerCore

final class PersistenceTests: XCTestCase {
    private func withRepository(_ test: (FileTrackerRepository) throws -> Void) throws {
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: directory) }
        try test(FileTrackerRepository(fileURL: directory.appendingPathComponent("Lenge/tracker-v1.json")))
    }

    func testMissingFileIsAnEmptyTracker() throws {
        try withRepository { repository in
            XCTAssertEqual(try repository.load(), TrackerState())
        }
    }

    func testChecksAndUndoSurviveFreshRepositoryInstances() throws {
        try withRepository { repository in
            let now = Date()
            let today = TrackerDay(containing: now)
            var state = TrackerState()
            let id = try state.addHabit(name: "Read", now: now)
            try state.setCompleted(true, habitID: id, on: today, now: now)
            try repository.save(state)
            let fresh = FileTrackerRepository(fileURL: repository.fileURL)
            XCTAssertEqual(try fresh.load(), state)
            var restored = try fresh.load()
            try restored.setCompleted(false, habitID: id, on: today, now: now)
            try fresh.save(restored)
            XCTAssertTrue(try repository.load().habits[0].completedDays.isEmpty)
            XCTAssertEqual(try repository.load().habits[0].id, id)
        }
    }

    func testRelaunchOnNextDayKeepsYesterdayWithoutCheckingToday() throws {
        try withRepository { repository in
            let now = ISO8601DateFormatter().date(from: "2026-03-29T12:00:00Z")!
            let today = TrackerDay(containing: now)
            var state = TrackerState()
            let id = try state.addHabit(name: "Read", now: now)
            try state.setCompleted(true, habitID: id, on: today, now: now)
            try repository.save(state)
            let restored = try FileTrackerRepository(fileURL: repository.fileURL).load()
            let tomorrow = today.adding(days: 1)
            XCTAssertEqual(restored.habits[0].status(on: today, today: tomorrow), .done)
            XCTAssertEqual(restored.habits[0].status(on: tomorrow, today: tomorrow), .inProgress)
            XCTAssertEqual(restored.habits[0].series(asOf: tomorrow), 1)
            XCTAssertEqual(restored.habits[0].completedDays, [today])
        }
    }

    func testUnreadableFileIsNotSilentlyReset() throws {
        try withRepository { repository in
            try repository.save(TrackerState())
            let corrupt = Data("not a tracker".utf8)
            try corrupt.write(to: repository.fileURL)
            XCTAssertThrowsError(try repository.load())
            XCTAssertEqual(try Data(contentsOf: repository.fileURL), corrupt)
        }
    }

    func testUnknownVersionIsNotOverwritten() throws {
        try withRepository { repository in
            try repository.save(TrackerState())
            let data = Data(#"{"version":99,"habits":[]}"#.utf8)
            try data.write(to: repository.fileURL)
            XCTAssertThrowsError(try repository.load())
            XCTAssertEqual(try Data(contentsOf: repository.fileURL), data)
        }
    }
}

private final class StubRepository: TrackerRepository {
    var state = TrackerState()
    var failLoad = false
    var failSave = false
    var saves = 0
    func load() throws -> TrackerState {
        if failLoad { throw TrackerError.invalidFile }
        return state
    }
    func save(_ state: TrackerState) throws {
        saves += 1
        if failSave { throw CocoaError(.fileWriteOutOfSpace) }
        self.state = state
    }
}

final class StoreTests: XCTestCase {
    func testFailedAddDoesNotPublishUnsavedHabit() async {
        await MainActor.run {
            let repository = StubRepository()
            let store = TrackerStore(repository: repository)
            repository.failSave = true
            XCTAssertFalse(store.addHabit(name: "Read"))
            XCTAssertTrue(store.state.habits.isEmpty)
            XCTAssertEqual(store.notice, .saveFailed)
            repository.failSave = false
            XCTAssertTrue(store.addHabit(name: "Read"))
            XCTAssertEqual(store.state.habits.count, 1)
        }
    }

    func testFailedCheckAndUndoLeavePreviousStateIntact() async throws {
        try await MainActor.run {
            let repository = StubRepository()
            let store = TrackerStore(repository: repository)
            XCTAssertTrue(store.addHabit(name: "Read"))
            let id = try XCTUnwrap(store.state.habits.first?.id)
            repository.failSave = true
            store.setCompleted(true, habitID: id, on: store.today)
            XCTAssertTrue(store.state.habits[0].completedDays.isEmpty)
            repository.failSave = false
            store.setCompleted(true, habitID: id, on: store.today)
            XCTAssertEqual(store.state.habits[0].completedDays.count, 1)
            repository.failSave = true
            store.setCompleted(false, habitID: id, on: store.today)
            XCTAssertEqual(store.state, repository.state)
            XCTAssertEqual(store.state.habits[0].completedDays.count, 1)
        }
    }

    func testLoadFailureBlocksWritesAndRetryRecovers() async {
        await MainActor.run {
            let repository = StubRepository()
            repository.failLoad = true
            let store = TrackerStore(repository: repository)
            XCTAssertTrue(store.loadFailed)
            XCTAssertFalse(store.addHabit(name: "Read"))
            XCTAssertEqual(repository.saves, 0)
            repository.failLoad = false
            store.reload()
            XCTAssertFalse(store.loadFailed)
            XCTAssertTrue(store.addHabit(name: "Read"))
        }
    }

    func testStaleScreenAtMidnightCannotChangeEitherDay() async throws {
        try await MainActor.run {
            let repository = StubRepository()
            var clock = ISO8601DateFormatter().date(from: "2026-01-05T22:59:59Z")!
            let store = TrackerStore(repository: repository, clock: { clock })
            XCTAssertTrue(store.addHabit(name: "Read"))
            let id = try XCTUnwrap(store.state.habits.first?.id)
            let oldDay = store.today
            clock = clock.addingTimeInterval(2)
            store.setCompleted(true, habitID: id, on: oldDay)
            XCTAssertEqual(store.notice, .dayChanged)
            XCTAssertTrue(store.state.habits[0].completedDays.isEmpty)
            XCTAssertEqual(store.today, oldDay.adding(days: 1))
            XCTAssertEqual(repository.saves, 1)
        }
    }

    func testRefreshForForegroundAndTimerAdvancesTheDay() async {
        await MainActor.run {
            let repository = StubRepository()
            var clock = ISO8601DateFormatter().date(from: "2026-01-05T12:00:00Z")!
            let store = TrackerStore(repository: repository, clock: { clock })
            let firstDay = store.today
            clock = clock.addingTimeInterval(24 * 3600)
            store.refreshDay()
            XCTAssertEqual(store.today, firstDay.adding(days: 1))
        }
    }
}
