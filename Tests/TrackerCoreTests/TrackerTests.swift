import Foundation
import XCTest
@testable import TrackerCore

final class TrackerTests: XCTestCase {
    private let monday = TrackerDay(containing: ISO8601DateFormatter().date(from: "2026-01-05T12:00:00Z")!)

    private func now(_ day: TrackerDay) -> Date { day.start.addingTimeInterval(3600) }

    private func habit(_ completed: [Bool]) throws -> Habit {
        var state = TrackerState()
        let id = try state.addHabit(name: "Read", now: now(monday))
        for (index, done) in completed.enumerated() {
            let day = monday.adding(days: index)
            try state.setCompleted(done, habitID: id, on: day, now: now(day))
        }
        return state.habits[0]
    }

    func testHabitsHaveIndependentIdempotentChecks() throws {
        var state = TrackerState()
        let first = try state.addHabit(name: "Read", now: now(monday))
        _ = try state.addHabit(name: "Move", now: now(monday))
        try state.setCompleted(true, habitID: first, on: monday, now: now(monday))
        try state.setCompleted(true, habitID: first, on: monday, now: now(monday))
        XCTAssertEqual(state.habits[0].completedDays, [monday])
        XCTAssertTrue(state.habits[1].completedDays.isEmpty)
        XCTAssertEqual(state.habits[0].series(asOf: monday), 1)
        try state.setCompleted(false, habitID: first, on: monday, now: now(monday))
        XCTAssertEqual(state.habits[0].status(on: monday, today: monday), .inProgress)
        XCTAssertEqual(state.habits[0].series(asOf: monday), 0)
    }

    func testOnlyTodayCanBeChanged() throws {
        var state = TrackerState()
        let id = try state.addHabit(name: "Read", now: now(monday))
        for day in [monday.adding(days: -1), monday.adding(days: 1)] {
            XCTAssertThrowsError(try state.setCompleted(true, habitID: id, on: day, now: now(monday)))
            XCTAssertThrowsError(try state.setCompleted(false, habitID: id, on: day, now: now(monday)))
        }
        XCTAssertTrue(state.habits[0].completedDays.isEmpty)
    }

    func testOldCheckCannotBeUndoneAfterMidnight() throws {
        var state = TrackerState()
        let id = try state.addHabit(name: "Read", now: now(monday))
        try state.setCompleted(true, habitID: id, on: monday, now: now(monday))
        XCTAssertThrowsError(try state.setCompleted(false, habitID: id, on: monday, now: now(monday.adding(days: 1))))
        XCTAssertTrue(state.habits[0].completedDays.contains(monday))
    }

    func testNameValidationAndCreationDay() throws {
        var state = TrackerState()
        XCTAssertFalse(TrackerState.isValidName(" \n\t"))
        XCTAssertFalse(TrackerState.isValidName(String(repeating: "a", count: 81)))
        XCTAssertTrue(TrackerState.isValidName(String(repeating: "é", count: 80)))
        XCTAssertThrowsError(try state.addHabit(name: "  ", now: now(monday)))
        try state.addHabit(name: "  Read\n  for 30 minutes  ", now: now(monday))
        XCTAssertEqual(state.habits[0].name, "Read for 30 minutes")
        XCTAssertEqual(state.habits[0].createdOn, monday)
    }

    func testSingleMissKeepsSeriesWithoutAddingSuccess() throws {
        let value = try habit([true, false])
        XCTAssertEqual(value.series(asOf: monday.adding(days: 2)), 1)
        XCTAssertEqual(value.status(on: monday.adding(days: 1), today: monday.adding(days: 2)), .missed)
    }

    func testSeparatedMissesPreserveOnlyActualSuccesses() throws {
        XCTAssertEqual(try habit([true, false, true, false, true]).series(asOf: monday.adding(days: 5)), 3)
    }

    func testTwoConsecutiveMissesResetThenRestartAtOne() throws {
        XCTAssertEqual(try habit([true, false, false]).series(asOf: monday.adding(days: 3)), 0)
        XCTAssertEqual(try habit([true, false, false, true]).series(asOf: monday.adding(days: 3)), 1)
        XCTAssertEqual(try habit([true, false, false, false, true]).series(asOf: monday.adding(days: 4)), 1)
    }

    func testOpenTodayIsNotSecondMiss() throws {
        let value = try habit([true, false, false])
        XCTAssertEqual(value.series(asOf: monday.adding(days: 2)), 1)
        XCTAssertEqual(value.series(asOf: monday.adding(days: 3)), 0)
    }

    func testUndoTodayRestoresSeriesFromClosedDays() throws {
        var state = TrackerState()
        let id = try state.addHabit(name: "Read", now: now(monday))
        try state.setCompleted(true, habitID: id, on: monday, now: now(monday))
        let today = monday.adding(days: 2)
        try state.setCompleted(true, habitID: id, on: today, now: now(today))
        XCTAssertEqual(state.habits[0].series(asOf: today), 2)
        try state.setCompleted(false, habitID: id, on: today, now: now(today))
        XCTAssertEqual(state.habits[0].series(asOf: today), 1)
        XCTAssertEqual(state.habits[0].status(on: today, today: today), .inProgress)
    }

    func testHistoryDistinguishesAllFourStates() throws {
        let value = try habit([true, false])
        let today = monday.adding(days: 2)
        XCTAssertEqual(value.status(on: monday.adding(days: -1), today: today), .notDue)
        XCTAssertEqual(value.status(on: monday, today: today), .done)
        XCTAssertEqual(value.status(on: monday.adding(days: 1), today: today), .missed)
        XCTAssertEqual(value.status(on: today, today: today), .inProgress)
        XCTAssertEqual(value.status(on: today.adding(days: 1), today: today), .notDue)
    }

    func testHeatmapHasTwelveMondaySundayWeeksIncludingFutureCells() {
        let wednesday = monday.adding(days: 2)
        let days = wednesday.historyDays
        XCTAssertEqual(days.count, 84)
        XCTAssertEqual(days.first, monday.adding(days: -77))
        XCTAssertEqual(days.last, monday.adding(days: 6))
        XCTAssertEqual(Set(days).count, 84)
        XCTAssertEqual(TrackerDay.calendar.component(.weekday, from: days[0].start), 2)
    }

    func testBerlinMidnightIsIndependentOfUTCDate() {
        let date = ISO8601DateFormatter().date(from: "2026-01-05T23:00:00Z")!
        XCTAssertEqual(TrackerDay(containing: date), monday.adding(days: 1))
        XCTAssertEqual(TrackerDay(containing: date.addingTimeInterval(-1)), monday)
    }

    func testSpringAndAutumnDaysUseCalendarNotTwentyFourHours() {
        let formatter = ISO8601DateFormatter()
        let spring = TrackerDay(containing: formatter.date(from: "2026-03-29T12:00:00Z")!)
        let autumn = TrackerDay(containing: formatter.date(from: "2026-10-25T12:00:00Z")!)
        XCTAssertEqual(spring.adding(days: 1).start.timeIntervalSince(spring.start), 23 * 3600)
        XCTAssertEqual(autumn.adding(days: 1).start.timeIntervalSince(autumn.start), 25 * 3600)
        XCTAssertEqual(Set(spring.historyDays).count, 84)
        XCTAssertEqual(Set(autumn.historyDays).count, 84)
    }

    func testYearAndLeapDayBoundaries() {
        let formatter = ISO8601DateFormatter()
        let newYear = TrackerDay(containing: formatter.date(from: "2026-01-01T12:00:00Z")!)
        XCTAssertEqual(TrackerDay.calendar.component(.year, from: newYear.adding(days: -1).start), 2025)
        let leapDay = TrackerDay(containing: formatter.date(from: "2024-02-29T12:00:00Z")!)
        XCTAssertEqual(TrackerDay.calendar.component(.day, from: leapDay.adding(days: 1).start), 1)
    }
}
