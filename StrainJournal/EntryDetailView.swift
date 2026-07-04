import SwiftUI
import SwiftData

struct EntryDetailView: View {
    @Bindable var entry: JournalEntry
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var showingDeleteConfirmation = false
    @State private var showingEditSheet = false

    var body: some View {
        ZStack {
            PsychedelicBackground()

            ScrollView {
                GroovyCard {
                    VStack(alignment: .leading, spacing: 20) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("When").font(.headline)
                            Text(entry.date.formatted(date: .abbreviated, time: .shortened))
                        }

                        VStack(alignment: .leading, spacing: 6) {
                            Text("What").font(.headline)
                            LabeledContent("Category", value: entry.category.rawValue)
                            if !entry.itemName.trimmingCharacters(in: .whitespaces).isEmpty {
                                LabeledContent("Strain / species", value: entry.itemName)
                            }
                            LabeledContent("Method", value: entry.method.rawValue)
                            if !entry.amountText.trimmingCharacters(in: .whitespaces).isEmpty {
                                LabeledContent("Amount", value: entry.amountText)
                            }
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text("How you felt").font(.headline)
                            LabeledContent("Mood before", value: "\(entry.moodBefore)/5")
                            LabeledContent("Mood after", value: "\(entry.moodAfter)/5")
                            if !entry.effectTags.isEmpty {
                                LazyVGrid(columns: [GridItem(.adaptive(minimum: 90))], alignment: .leading, spacing: 8) {
                                    ForEach(entry.effectTags, id: \.self) { tag in
                                        Text(tag)
                                            .font(.footnote)
                                            .padding(.horizontal, 10)
                                            .padding(.vertical, 6)
                                            .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 10))
                                    }
                                }
                            }
                        }

                        if !entry.notes.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                            VStack(alignment: .leading, spacing: 6) {
                                Text("Notes").font(.headline)
                                Text(entry.notes)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                        }

                        Button("Delete Entry", role: .destructive) {
                            showingDeleteConfirmation = true
                        }
                    }
                    .padding()
                }
                .padding()
            }
        }
        .navigationTitle(entry.itemName.isEmpty ? entry.category.rawValue : entry.itemName)
        .navigationBarTitleDisplayMode(.inline)
        .themedNavigationBar()
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("Edit") { showingEditSheet = true }
            }
        }
        .sheet(isPresented: $showingEditSheet) {
            EditEntryView(entry: entry)
        }
        .confirmationDialog(
            "Delete this entry?",
            isPresented: $showingDeleteConfirmation,
            titleVisibility: .visible
        ) {
            Button("Delete", role: .destructive) {
                modelContext.delete(entry)
                dismiss()
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("This can't be undone.")
        }
    }
}
