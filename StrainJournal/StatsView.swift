import SwiftUI
import SwiftData
import Charts

enum InsightsDateRange: String, CaseIterable, Identifiable {
    case sevenDays = "7d"
    case thirtyDays = "30d"
    case ninetyDays = "90d"
    case allTime = "All"

    var id: String { rawValue }

    var days: Int? {
        switch self {
        case .sevenDays: return 7
        case .thirtyDays: return 30
        case .ninetyDays: return 90
        case .allTime: return nil
        }
    }
}

struct StatsView: View {
    @Query private var entries: [JournalEntry]
    @State private var selectedRange: InsightsDateRange = .allTime

    private var filteredEntries: [JournalEntry] {
        guard let days = selectedRange.days,
              let cutoff = Calendar.current.date(byAdding: .day, value: -days, to: .now) else {
            return entries
        }
        return entries.filter { $0.date >= cutoff }
    }

    private var countsByCategory: [(category: String, count: Int)] {
        Dictionary(grouping: filteredEntries, by: { $0.category.rawValue })
            .map { (category: $0.key, count: $0.value.count) }
            .sorted { $0.count > $1.count }
    }

    private var moodTrend: [(date: Date, mood: Double)] {
        let grouped = Dictionary(grouping: filteredEntries) { Calendar.current.startOfDay(for: $0.date) }
        return grouped
            .map { (date: $0.key, mood: Double($0.value.map(\.moodAfter).reduce(0, +)) / Double($0.value.count)) }
            .sorted { $0.date < $1.date }
    }

    private var mostLoggedItem: (name: String, count: Int)? {
        let named = filteredEntries.filter { !$0.itemName.trimmingCharacters(in: .whitespaces).isEmpty }
        guard !named.isEmpty else { return nil }
        return Dictionary(grouping: named, by: { $0.itemName })
            .map { (name: $0.key, count: $0.value.count) }
            .max { $0.count < $1.count }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                PsychedelicBackground()

                List {
                    Picker("Date range", selection: $selectedRange) {
                        ForEach(InsightsDateRange.allCases) { range in
                            Text(range.rawValue).tag(range)
                        }
                    }
                    .pickerStyle(.segmented)
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)

                    if filteredEntries.isEmpty {
                        GroovyCard {
                            ContentUnavailableView(
                                "No data yet",
                                systemImage: "chart.bar",
                                description: Text("Log a few entries to see insights here.")
                            )
                            .padding()
                        }
                        .listRowBackground(Color.clear)
                        .listRowSeparator(.hidden)
                    } else {
                        Section("Entries by category") {
                            GroovyCard {
                                Chart(countsByCategory, id: \.category) { item in
                                    BarMark(x: .value("Category", item.category), y: .value("Count", item.count))
                                }
                                .frame(height: 180)
                                .padding(12)
                            }
                        }
                        .listRowBackground(Color.clear)
                        .listRowSeparator(.hidden)

                        Section("Mood trend (after)") {
                            GroovyCard {
                                Chart(moodTrend, id: \.date) { point in
                                    LineMark(x: .value("Date", point.date), y: .value("Mood", point.mood))
                                    PointMark(x: .value("Date", point.date), y: .value("Mood", point.mood))
                                }
                                .chartYScale(domain: 1...5)
                                .frame(height: 180)
                                .padding(12)
                            }
                        }
                        .listRowBackground(Color.clear)
                        .listRowSeparator(.hidden)

                        Section {
                            GroovyCard {
                                VStack(spacing: 8) {
                                    LabeledContent("Total entries", value: "\(filteredEntries.count)")
                                    if let mostLogged = mostLoggedItem {
                                        LabeledContent("Most logged", value: "\(mostLogged.name) (\(mostLogged.count)×)")
                                    }
                                }
                                .padding(12)
                            }
                        }
                        .listRowBackground(Color.clear)
                        .listRowSeparator(.hidden)
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Insights")
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }
}
