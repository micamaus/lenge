import Foundation

protocol TrackerRepository {
    func load() throws -> TrackerState
    func save(_ state: TrackerState) throws
}

/// One small, versioned local document. Never replace unreadable data with an
/// empty tracker; the UI offers retry instead. No server or network dependency.
struct FileTrackerRepository: TrackerRepository {
    let fileURL: URL

    static func applicationSupport() -> FileTrackerRepository {
        let directory = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("Lenge", isDirectory: true)
        return FileTrackerRepository(fileURL: directory.appendingPathComponent("tracker-v1.json"))
    }

    func load() throws -> TrackerState {
        guard FileManager.default.fileExists(atPath: fileURL.path) else { return TrackerState() }
        let state = try JSONDecoder().decode(TrackerState.self, from: Data(contentsOf: fileURL))
        try state.validate()
        return state
    }

    func save(_ state: TrackerState) throws {
        try state.validate()
        let data = try JSONEncoder().encode(state)
        try FileManager.default.createDirectory(at: fileURL.deletingLastPathComponent(), withIntermediateDirectories: true)
        try data.write(to: fileURL, options: .atomic)
    }
}
