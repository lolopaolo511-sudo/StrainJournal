import Foundation

/// Small, non-sensitive summary written by the main app into the shared
/// App Group container so the widget extension can read it without
/// touching the SwiftData store directly.
struct JournalWidgetSnapshot: Codable {
    var totalEntries: Int
    var mostLoggedName: String?
    var mostLoggedCount: Int
    var lastEntryDate: Date?

    static let appGroupID = "group.com.yourname.strainjournal"
    private static let userDefaultsKey = "journalWidgetSnapshot"

    static func load() -> JournalWidgetSnapshot {
        guard let defaults = UserDefaults(suiteName: appGroupID),
              let data = defaults.data(forKey: userDefaultsKey),
              let snapshot = try? JSONDecoder().decode(JournalWidgetSnapshot.self, from: data) else {
            return JournalWidgetSnapshot(totalEntries: 0, mostLoggedName: nil, mostLoggedCount: 0, lastEntryDate: nil)
        }
        return snapshot
    }

    func save() {
        guard let defaults = UserDefaults(suiteName: Self.appGroupID),
              let data = try? JSONEncoder().encode(self) else { return }
        defaults.set(data, forKey: Self.userDefaultsKey)
    }
}
