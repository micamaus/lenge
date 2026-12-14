import SwiftUI

@MainActor
struct AddHabitView: View {
    let store: TrackerStore
    @State private var name = ""
    @State private var saveFailed = false
    @FocusState private var nameFocused: Bool
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Habit name", text: $name, axis: .vertical)
                        .lineLimit(1...3)
                        .textInputAutocapitalization(.sentences)
                        .submitLabel(.done)
                        .focused($nameFocused)
                        .onSubmit(save)
                } header: {
                    Text("Something to show up for")
                } footer: {
                    Text("For example: Read for 30 minutes. Up to 80 characters.")
                }
                Section {
                    Label("Daily · one check per day", systemImage: "checkmark.circle")
                    Text("Starts today. You can check and undo today only. Past days stay read-only.")
                    Text("Day resets at midnight · Europe/Berlin")
                }
                if saveFailed {
                    Section {
                        Label("Couldn’t save this habit", systemImage: "exclamationmark.triangle")
                        Text("Nothing was added. Check available storage and try Save again.")
                    }
                }
                if TrackerState.normalizedName(name).count > 80 {
                    Text("Keep the name to 80 characters or fewer.").foregroundStyle(.red)
                }
            }
            .navigationTitle("Add habit")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save", action: save).fontWeight(.semibold)
                        .disabled(!TrackerState.isValidName(name))
                }
            }
            .onAppear { nameFocused = true }
        }
    }

    private func save() {
        guard TrackerState.isValidName(name) else { return }
        if store.addHabit(name: name) {
            dismiss()
        } else {
            // Present the error in the sheet, not an alert behind it.
            store.notice = nil
            saveFailed = true
        }
    }
}
