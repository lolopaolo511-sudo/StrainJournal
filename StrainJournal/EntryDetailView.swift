import SwiftUI
import SwiftData

struct EntryDetailView: View {
    @Bindable var entry: JournalEntry
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var showingDeleteConfirmation = false

    var body: some View {
        ZStack {
            PsychedelicBackground()

            Form {
                Section("When") {
                    DatePicker("Date & time", selection: $entry.date)
                }
                Section("What") {
                    Picker("Category", selection: $entry.category) {
                        ForEach(SubstanceCategory.allCases) { cat in
                            Text(cat.rawValue).tag(cat)
                        }
                    }
                    TextField("Strain / species", text: $entry.itemName)
                    Picker("Method", selection: $entry.method) {
                        ForEach(ConsumptionMethod.allCases) { m in
                            Text(m.rawValue).tag(m)
                        }
                    }
                    TextField("Amount", text: $entry.amountText)
                }
                Section("How you felt") {
                    Stepper("Mood before: \(entry.moodBefore)/5", value: $entry.moodBefore, in: 1...5)
                    Stepper("Mood after: \(entry.moodAfter)/5", value: $entry.moodAfter, in: 1...5)
                    EffectTagsEditor(entry: entry)
                }
                Section("Notes") {
                    TextEditor(text: $entry.notes)
                        .frame(minHeight: 100)
                }
                Section {
                    Button("Delete Entry", role: .destructive) {
                        showingDeleteConfirmation = true
                    }
                }
            }
            .scrollContentBackground(.hidden)
        }
        .navigationTitle(entry.itemName.isEmpty ? entry.category.rawValue : entry.itemName)
        .navigationBarTitleDisplayMode(.inline)
        .themedNavigationBar()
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

struct EffectTagsEditor: View {
    @Bindable var entry: JournalEntry
    @AppStorage(AppTheme.storageKey) private var themeRaw = AppTheme.stone.rawValue
    let columns = [GridItem(.adaptive(minimum: 90))]

    private var theme: AppTheme { AppTheme(rawValue: themeRaw) ?? .stone }

    var body: some View {
        LazyVGrid(columns: columns, alignment: .leading, spacing: 8) {
            ForEach(allEffectTags, id: \.self) { tag in
                let isSelected = entry.effectTags.contains(tag)
                Button {
                    if let idx = entry.effectTags.firstIndex(of: tag) {
                        entry.effectTags.remove(at: idx)
                    } else {
                        entry.effectTags.append(tag)
                    }
                } label: {
                    Text(tag)
                        .font(.footnote)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(isSelected ? theme.accentColor : Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 10))
                        .foregroundStyle(isSelected ? .white : .primary)
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)
            }
        }
        .padding(.vertical, 4)
    }
}
