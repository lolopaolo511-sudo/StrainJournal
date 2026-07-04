import WidgetKit
import SwiftUI

struct JournalWidgetEntry: TimelineEntry {
    let date: Date
    let snapshot: JournalWidgetSnapshot
}

struct JournalWidgetProvider: TimelineProvider {
    func placeholder(in context: Context) -> JournalWidgetEntry {
        JournalWidgetEntry(
            date: .now,
            snapshot: JournalWidgetSnapshot(totalEntries: 12, mostLoggedName: "Blue Dream", mostLoggedCount: 4, lastEntryDate: .now)
        )
    }

    func getSnapshot(in context: Context, completion: @escaping (JournalWidgetEntry) -> Void) {
        completion(JournalWidgetEntry(date: .now, snapshot: JournalWidgetSnapshot.load()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<JournalWidgetEntry>) -> Void) {
        let entry = JournalWidgetEntry(date: .now, snapshot: JournalWidgetSnapshot.load())
        // The app reloads the widget's timeline explicitly whenever the
        // journal changes, so a single never-expiring entry is enough.
        completion(Timeline(entries: [entry], policy: .never))
    }
}

struct StrainJournalWidgetEntryView: View {
    var entry: JournalWidgetProvider.Entry

    var body: some View {
        Link(destination: URL(string: "strainjournal://add")!) {
            VStack(alignment: .leading, spacing: 6) {
                Label("Journal", systemImage: "book.closed.fill")
                    .font(.groovy(13))
                    .foregroundStyle(.white)

                Spacer(minLength: 4)

                Text("\(entry.snapshot.totalEntries)")
                    .font(.groovy(30))
                    .foregroundStyle(.white)
                Text(entry.snapshot.totalEntries == 1 ? "entry logged" : "entries logged")
                    .font(.caption2)
                    .foregroundStyle(.white.opacity(0.85))

                if let name = entry.snapshot.mostLoggedName {
                    Text("Most logged: \(name)")
                        .font(.caption2)
                        .foregroundStyle(.white.opacity(0.85))
                        .lineLimit(1)
                }

                Spacer(minLength: 4)

                Label("Log entry", systemImage: "plus.circle.fill")
                    .font(.groovy(12))
                    .foregroundStyle(.white)
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        }
        .containerBackground(for: .widget) {
            PsychedelicBackground()
        }
    }
}

struct StrainJournalWidget: Widget {
    let kind: String = "StrainJournalWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: JournalWidgetProvider()) { entry in
            StrainJournalWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Journal")
        .description("A quick look at your journal — tap to log a new entry.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}
