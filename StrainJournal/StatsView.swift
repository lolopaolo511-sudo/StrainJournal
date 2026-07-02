import SwiftUI
import SwiftData
import Charts

struct StatsView: View {
    @Query private var entries: [JournalEntry]

    private var countsByCategory: [(category: String, count: Int)] {
        Dictionary(grouping: entries, by: { $0.category.rawValue })
            .map { (category: $0.key, count: $0.value.count) }
            .sorted { $0.count > $1.count }
    }

    private var moodTrend: [(date: Date, mood: Double)] {
        let grouped = Dictionary(grouping: entries) { Calendar.current.startOfDay(for: $0.date) }
        return grouped
            .map { (date: $0.key, mood: Double($0.value.map(\.moodAfter).reduce(0, +)) / Double($0.value.count)) }
            .sorted { $0.date < $1.date }
    }

    var body: some View {
        NavigationStack {
            List {
                if entries.isEmpty {
                    ContentUnavailableView(
                        "No data yet",
                        systemImage: "chart.bar",
                        description: Text("Log a few entries to see insights here.")
                    )
                } else {
                    Section("Entries by category") {
                        Chart(countsByCategory, id: \.category) { item in
                            BarMark(x: .value("Category", item.category), y: .value("Count", item.count))
                        }
                        .frame(height: 180)
                    }
                    Section("Mood trend (after)") {
                        Chart(moodTrend, id: \.date) { point in
                            LineMark(x: .value("Date", point.date), y: .value("Mood", point.mood))
                            PointMark(x: .value("Date", point.date), y: .value("Mood", point.mood))
                        }
                        .chartYScale(domain: 1...5)
                        .frame(height: 180)
                    }
                    Section {
                        LabeledContent("Total entries", value: "\(entries.count)")
                    }
                }
            }
            .navigationTitle("Insights")
        }
    }
}
