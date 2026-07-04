import SwiftUI
import SwiftData
import WidgetKit

struct JournalListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \JournalEntry.date, order: .reverse) private var entries: [JournalEntry]
    @State private var showingAddEntry = false
    @State private var pendingDeleteEntry: JournalEntry?
    @State private var showingDeleteConfirmation = false

    var body: some View {
        NavigationStack {
            ZStack {
                PsychedelicBackground()

                Group {
                    if entries.isEmpty {
                        GroovyCard {
                            ContentUnavailableView(
                                "No entries yet",
                                systemImage: "book",
                                description: Text("Tap + to log your first entry.")
                            )
                            .padding()
                        }
                        .padding()
                    } else {
                        List {
                            ForEach(entries) { entry in
                                NavigationLink(value: entry) {
                                    EntryRow(entry: entry)
                                }
                                .listRowBackground(Color.clear)
                                .swipeActions(edge: .trailing) {
                                    Button(role: .destructive) {
                                        pendingDeleteEntry = entry
                                        showingDeleteConfirmation = true
                                    } label: {
                                        Label("Delete", systemImage: "trash")
                                    }
                                }
                            }
                        }
                        .scrollContentBackground(.hidden)
                    }
                }
            }
            .navigationTitle("Journal")
            .toolbarColorScheme(.dark, for: .navigationBar)
            .navigationDestination(for: JournalEntry.self) { entry in
                EntryDetailView(entry: entry)
            }
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showingAddEntry = true
                    } label: {
                        Image(systemName: "plus")
                    }
                    .accessibilityLabel("Add entry")
                }
            }
            .sheet(isPresented: $showingAddEntry) {
                AddEntryView()
            }
            .confirmationDialog(
                "Delete this entry?",
                isPresented: $showingDeleteConfirmation,
                titleVisibility: .visible
            ) {
                Button("Delete", role: .destructive) {
                    if let entry = pendingDeleteEntry {
                        modelContext.delete(entry)
                    }
                    pendingDeleteEntry = nil
                }
                Button("Cancel", role: .cancel) {
                    pendingDeleteEntry = nil
                }
            } message: {
                Text("This can't be undone.")
            }
        }
        .onReceive(NotificationCenter.default.publisher(for: .openAddEntry)) { _ in
            showingAddEntry = true
        }
        .onChange(of: entries) {
            updateWidgetSnapshot()
        }
        .onAppear {
            updateWidgetSnapshot()
        }
    }

    private func updateWidgetSnapshot() {
        let named = entries.filter { !$0.itemName.trimmingCharacters(in: .whitespaces).isEmpty }
        let mostLogged = Dictionary(grouping: named, by: { $0.itemName })
            .map { (name: $0.key, count: $0.value.count) }
            .max { $0.count < $1.count }

        JournalWidgetSnapshot(
            totalEntries: entries.count,
            mostLoggedName: mostLogged?.name,
            mostLoggedCount: mostLogged?.count ?? 0,
            lastEntryDate: entries.first?.date
        ).save()

        WidgetCenter.shared.reloadAllTimelines()
    }
}

struct EntryRow: View {
    let entry: JournalEntry

    var body: some View {
        GroovyCard(cornerRadius: 18) {
            VStack(alignment: .leading, spacing: 4) {
                HStack(alignment: .firstTextBaseline) {
                    Image(systemName: entry.category.symbolName)
                        .foregroundStyle(.secondary)
                        .dynamicTypeSize(.large)
                        .accessibilityHidden(true)
                    Text(entry.itemName.isEmpty ? entry.category.rawValue : entry.itemName)
                        .font(.headline)
                }
                HStack {
                    Text(entry.date.formatted(date: .abbreviated, time: .shortened))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Text(entry.method.rawValue)
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 10))
                }
            }
            .padding(12)
        }
        .padding(.vertical, 2)
        .listRowInsets(EdgeInsets(top: 4, leading: 16, bottom: 4, trailing: 16))
        .listRowSeparator(.hidden)
    }
}

#Preview {
    JournalListView()
        .modelContainer(for: JournalEntry.self, inMemory: true)
}
