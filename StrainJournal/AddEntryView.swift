import SwiftUI
import SwiftData

struct AddEntryView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var date = Date.now
    @State private var category: SubstanceCategory = .cannabis
    @State private var itemName = ""
    @State private var method: ConsumptionMethod = .other
    @State private var amountText = ""
    @State private var moodBefore = 3
    @State private var moodAfter = 3
    @State private var selectedTags: Set<String> = []
    @State private var notes = ""

    var body: some View {
        NavigationStack {
            ZStack {
                PsychedelicBackground()

                Form {
                    Section("When") {
                        DatePicker("Date & time", selection: $date)
                    }
                    Section("What") {
                        Picker("Category", selection: $category) {
                            ForEach(SubstanceCategory.allCases) { cat in
                                Text(cat.rawValue).tag(cat)
                            }
                        }
                        TextField("Strain / species (optional)", text: $itemName)
                        Picker("Method", selection: $method) {
                            ForEach(ConsumptionMethod.allCases) { m in
                                Text(m.rawValue).tag(m)
                            }
                        }
                        TextField("Amount — your own note, e.g. \"small bowl\"", text: $amountText)
                    }
                    Section("How you felt") {
                        Stepper("Mood before: \(moodBefore)/5", value: $moodBefore, in: 1...5)
                        Stepper("Mood after: \(moodAfter)/5", value: $moodAfter, in: 1...5)
                        TagFlowPicker(selectedTags: $selectedTags)
                    }
                    Section("Notes") {
                        TextEditor(text: $notes)
                            .frame(minHeight: 100)
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("New Entry")
            .themedNavigationBar()
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }
                }
            }
        }
    }

    private func save() {
        let entry = JournalEntry(
            date: date,
            category: category,
            itemName: itemName,
            method: method,
            amountText: amountText,
            moodBefore: moodBefore,
            moodAfter: moodAfter,
            effectTags: Array(selectedTags),
            notes: notes
        )
        modelContext.insert(entry)
        dismiss()
    }
}

struct TagFlowPicker: View {
    @Binding var selectedTags: Set<String>
    @AppStorage(AppTheme.storageKey) private var themeRaw = AppTheme.stone.rawValue
    let columns = [GridItem(.adaptive(minimum: 90))]

    private var theme: AppTheme { AppTheme(rawValue: themeRaw) ?? .stone }

    var body: some View {
        LazyVGrid(columns: columns, alignment: .leading, spacing: 8) {
            ForEach(allEffectTags, id: \.self) { tag in
                let isSelected = selectedTags.contains(tag)
                Button {
                    if isSelected { selectedTags.remove(tag) } else { selectedTags.insert(tag) }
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
