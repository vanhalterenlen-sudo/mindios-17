import AppIntents
import Foundation

struct AddMindTaskIntent: AppIntent {
    static let title: LocalizedStringResource = "Aufgabe zu Mind hinzufügen"
    static let description = IntentDescription("Fügt einen Text als neue Aufgabe zu Mind hinzu.")
    static let openAppWhenRun = false

    @Parameter(title: "Aufgabe")
    var task: String

    @Parameter(title: "Kategorie")
    var category: String

    init() {
        self.task = ""
        self.category = "Persönlich"
    }

    @MainActor
    func perform() async throws -> some IntentResult {
        let store = MindStore()
        let categoryName = category.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "Persönlich" : category
        let target = store.categories.first(where: { $0.name.caseInsensitiveCompare(categoryName) == .orderedSame }) ?? store.categories.first
        if let target {
            store.addTask(title: task, categoryID: target.id)
        }
        return .result()
    }
}

struct StartMorningIntent: LiveActivityIntent {
    static let title: LocalizedStringResource = "Morgenroutine starten"

    @MainActor
    func perform() async throws -> some IntentResult {
        MorningActivity.sync(force: true)
        return .result()
    }
}

struct MindShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: AddMindTaskIntent(),
            phrases: [
                "Füge eine Aufgabe zu \(.applicationName) hinzu",
                "Neue Aufgabe in \(.applicationName)"
            ],
            shortTitle: "Aufgabe hinzufügen",
            systemImageName: "checkmark.circle"
        )
        AppShortcut(
            intent: StartMorningIntent(),
            phrases: ["Morgenroutine in \(.applicationName) starten"],
            shortTitle: "Morgenroutine starten",
            systemImageName: "sun.max"
        )
    }
}
