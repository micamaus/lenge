import Foundation

/// A calendar day in the pilot's fixed time zone, independent of device settings.
struct TrackerDay: Hashable, Comparable, Codable {
    let start: Date

    static var calendar: Calendar {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "Europe/Berlin")!
        calendar.firstWeekday = 2 // Monday
        calendar.minimumDaysInFirstWeek = 4
        return calendar
    }

    init(containing date: Date) {
        start = Self.calendar.startOfDay(for: date)
    }

    func adding(days: Int) -> TrackerDay {
        TrackerDay(containing: Self.calendar.date(byAdding: .day, value: days, to: start)!)
    }

    /// Twelve Monday–Sunday columns, including the unfinished current week.
    var historyDays: [TrackerDay] {
        let monday = Self.calendar.dateInterval(of: .weekOfYear, for: start)!.start
        let first = TrackerDay(containing: monday).adding(days: -77)
        return (0..<84).map { first.adding(days: $0) }
    }

    static func < (lhs: Self, rhs: Self) -> Bool { lhs.start < rhs.start }

    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        let date = try container.decode(Date.self)
        guard date == Self.calendar.startOfDay(for: date) else {
            throw DecodingError.dataCorruptedError(in: container, debugDescription: "Not a Berlin day boundary")
        }
        start = date
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(start)
    }
}
