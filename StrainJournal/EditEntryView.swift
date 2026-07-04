import SwiftUI
import SwiftData

struct EditEntryView: View {
    @Bindable var entry: JournalEntry
    @Environment(\.dismiss) private var dismiss

    @State private var date: Date
    @State private var category: SubstanceCategory
    @State private var itemName: String
    @State private var method: ConsumptionMethod
    @State private var amountText: String
    @State private var moodBefore: Int
    @State private var moodAfter: Int
    @State private var selectedTags: Set<String>
    @State private var notes: String

    init(entry: JournalEntry) {
        self.entry = entry
        _date = State(initialValue: entry.date)
        _category = State(initialValue: entry.category)
        _itemName = State(initialValue: entry.itemName)
        _method = State(initialValue: entry.method)
        _amountText = State(initialValue: entry.amountText)
        _moodBefore = State(initialValue: entry.moodBefore)
        _moodAfter = State(initialValue: entry.moodAfter)
        _selectedTags = State(initialValue: Set(entry.effectTags))
        _notes = State(initialValue: entry.notes)
    }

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
                        TextField("Strain / species", text: $itemName)
                        Picker("Method", selection: $method) {
                            ForEach(ConsumptionMethod.allCases) { m in
                                Text(m.rawValue).tag(m)
                            }
                        }
                        TextField("Amount", text: $amountText)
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
            .navigationTitle("Edit Entry")
            .navigationBarTitleDisplayMode(.inline)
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
        entry.date = date
        entry.category = category
        entry.itemName = itemName
        entry.method = method
        entry.amountText = amountText
        entry.moodBefore = moodBefore
        entry.moodAfter = moodAfter
        entry.effectTags = Array(selectedTags)
        entry.notes = notes
        dismiss()
    }
}
