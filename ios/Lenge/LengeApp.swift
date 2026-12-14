import SwiftUI

@main
struct LengeApp: App {
    @State private var store = TrackerStore(repository: FileTrackerRepository.applicationSupport())

    var body: some Scene {
        WindowGroup {
            ContentView(store: store)
                .tint(.lengeAccent)
                .environment(\.locale, Locale(identifier: "en"))
        }
    }
}
