import SwiftUI

extension Notification.Name {
    static let openAddEntry = Notification.Name("openAddEntry")
}

struct ContentView: View {
    @AppStorage("hasSeenDisclaimer") private var hasSeenDisclaimer = false
    @AppStorage(AppTheme.storageKey) private var themeRaw = AppTheme.stone.rawValue
    @State private var showDisclaimer = false
    @State private var selectedTab = 0

    private var theme: AppTheme { AppTheme(rawValue: themeRaw) ?? .stone }

    var body: some View {
        TabView(selection: $selectedTab) {
            JournalListView()
                .tabItem { Label("Journal", systemImage: "book.closed.fill") }
                .tag(0)

            ReferenceLibraryView()
                .tabItem { Label("Reference", systemImage: "magnifyingglass") }
                .tag(1)

            StatsView()
                .tabItem { Label("Insights", systemImage: "chart.bar.fill") }
                .tag(2)

            SettingsView()
                .tabItem { Label("Settings", systemImage: "gearshape.fill") }
                .tag(3)
        }
        .tint(theme.accentColor)
        .fontDesign(theme.fontDesign)
        .onAppear {
            if !hasSeenDisclaimer { showDisclaimer = true }
        }
        .sheet(isPresented: $showDisclaimer) {
            DisclaimerView {
                hasSeenDisclaimer = true
                showDisclaimer = false
            }
        }
        .onOpenURL { url in
            guard url.host == "add" else { return }
            selectedTab = 0
            NotificationCenter.default.post(name: .openAddEntry, object: nil)
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: JournalEntry.self, inMemory: true)
}
