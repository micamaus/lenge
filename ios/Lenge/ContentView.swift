import SwiftUI
import Combine

@MainActor
struct ContentView: View {
    let store: TrackerStore
    @State private var showingAddHabit = false
    @Environment(\.scenePhase) private var scenePhase
    private let dayTimer = Timer.publish(every: 30, on: .main, in: .common).autoconnect()

    var body: some View {
        NavigationStack {
            ZStack {
                TrackerCanvas()
                if store.loadFailed {
                    ContentUnavailableView {
                        Label("Couldn’t open your tracker", systemImage: "exclamationmark.triangle")
                    } description: {
                        Text("Your saved file hasn’t been replaced. Try again to load your habits.")
                    } actions: {
                        Button("Try again") { store.reload() }
                            .buttonStyle(.borderedProminent)
                    }
                } else {
                    todayContent
                }
            }
            .navigationTitle("Today")
            .toolbar {
                if !store.loadFailed {
                    ToolbarItem(placement: .primaryAction) {
                        Button("Add habit", systemImage: "plus") { showingAddHabit = true }
                    }
                }
            }
            .navigationDestination(for: UUID.self) { habitID in
                HabitDetailView(store: store, habitID: habitID)
            }
            .sheet(isPresented: $showingAddHabit) { AddHabitView(store: store) }
            .alert("Couldn’t update your tracker", isPresented: Binding(
                get: { store.notice != nil },
                set: { if !$0 { store.notice = nil } }
            )) {
                Button("OK", role: .cancel) { store.notice = nil }
            } message: {
                switch store.notice {
                case .dayChanged:
                    Text("A new Berlin day has started. Nothing was changed. Check today’s habits and try again.")
                case .saveFailed:
                    Text("The change wasn’t saved. Your previous progress is unchanged. Check available storage and try again.")
                case .invalidChange, .none:
                    Text("Nothing was changed. Please try again.")
                }
            }
        }
        .onReceive(dayTimer) { _ in store.refreshDay() }
        .onReceive(NotificationCenter.default.publisher(for: UIApplication.significantTimeChangeNotification)) { _ in
            store.refreshDay()
        }
        .onChange(of: scenePhase) { _, phase in
            if phase == .active { store.refreshDay() }
        }
    }

    private var todayContent: some View {
        let day = store.today
        let habits = store.state.habits.filter { $0.createdOn <= day }
        let completed = habits.filter { $0.completedDays.contains(day) }.count
        return ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Text(day.start, format: day.dateStyle)
                    .font(.subheadline).foregroundStyle(.secondary)
                if habits.isEmpty {
                    ContentUnavailableView {
                        Label("Start small. Keep going.", systemImage: "sparkles")
                    } description: {
                        Text("Create a daily habit, then give yourself one honest check at a time.")
                    } actions: {
                        Button("Add your first habit") { showingAddHabit = true }
                            .buttonStyle(.borderedProminent).tint(.lengeBlue)
                    }
                } else {
                    VStack(alignment: .leading, spacing: 12) {
                        Text(completed, format: .number)
                            .font(.system(size: 64, weight: .bold, design: .default))
                            .monospacedDigit()
                            .accessibilityHidden(true)
                        Text("\(completed) of \(habits.count) completed")
                            .font(.headline)
                        ProgressView(value: Double(completed), total: Double(habits.count))
                            .tint(completed == habits.count ? .lengeLime : .lengeAccent)
                            .accessibilityLabel("Today’s progress")
                        Text(completed == habits.count ? LocalizedStringKey("All done. Make room for tomorrow.") : LocalizedStringKey("One day at a time."))
                            .font(.subheadline).foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .trackerCard()

                    LazyVStack(spacing: 12) {
                        ForEach(habits) { habit in
                            HStack(spacing: 12) {
                                CompletionButton(habit: habit, day: day, store: store)
                                NavigationLink(value: habit.id) {
                                    HStack {
                                        VStack(alignment: .leading, spacing: 6) {
                                            Text(habit.name).font(.headline).foregroundStyle(.primary)
                                            Text("Series · \(habit.series(asOf: day))")
                                                .font(.subheadline).foregroundStyle(.secondary)
                                        }
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        Image(systemName: "chevron.right").font(.footnote.bold()).foregroundStyle(.secondary)
                                    }
                                    .frame(minHeight: 48)
                                    .contentShape(Rectangle())
                                }
                                .buttonStyle(.plain)
                                .accessibilityHint("Opens this habit’s series and history.")
                            }
                            .trackerCard()
                        }
                    }
                }
                LocalStorageNote()
            }
            .padding(20)
        }
    }
}
