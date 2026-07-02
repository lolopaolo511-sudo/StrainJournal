import SwiftUI

struct ContentView: View {
    @AppStorage("hasSeenDisclaimer") private var hasSeenDisclaimer = false
    @State private var showDisclaimer = false

    var body: some View {
        TabView {
            JournalListView()
                .tabItem { Label("Journal", systemImage: "book.closed.fill") }

            ReferenceLibraryView()
                .tabItem { Label("Reference", systemImage: "magnifyingglass") }

            StatsView()
                .tabItem { Label("Insights", systemImage: "chart.bar.fill") }
        }
        .onAppear {
            if !hasSeenDisclaimer { showDisclaimer = true }
        }
        .sheet(isPresented: $showDisclaimer) {
            DisclaimerView {
                hasSeenDisclaimer = true
                showDisclaimer = false
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: JournalEntry.self, inMemory: true)
}
