import SwiftUI

struct ReferenceLibraryView: View {
    @State private var searchText = ""
    @AppStorage("referenceCategoryFilter") private var filterCategoryRaw = ""

    private var filterCategory: SubstanceCategory? {
        SubstanceCategory(rawValue: filterCategoryRaw)
    }

    private var filterCategoryBinding: Binding<SubstanceCategory?> {
        Binding(
            get: { filterCategory },
            set: { filterCategoryRaw = $0?.rawValue ?? "" }
        )
    }

    private var filteredItems: [ReferenceItem] {
        ReferenceLibrary.items.filter { item in
            let matchesCategory = filterCategory == nil || item.category == filterCategory
            let matchesSearch = searchText.isEmpty ||
                item.name.localizedCaseInsensitiveContains(searchText) ||
                item.subtype.localizedCaseInsensitiveContains(searchText)
            return matchesCategory && matchesSearch
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                PsychedelicBackground()

                List {
                    Picker("Category", selection: filterCategoryBinding) {
                        Text("All").tag(SubstanceCategory?.none)
                        ForEach(SubstanceCategory.allCases) { cat in
                            Text(cat.rawValue).tag(SubstanceCategory?.some(cat))
                        }
                    }
                    .pickerStyle(.segmented)
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)

                    ForEach(filteredItems) { item in
                        NavigationLink(value: item) {
                            GroovyCard(cornerRadius: 18) {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(item.name).font(.headline)
                                    Text(item.subtype).font(.caption).foregroundStyle(.secondary)
                                }
                                .padding(12)
                            }
                        }
                        .listRowBackground(Color.clear)
                        .listRowSeparator(.hidden)
                        .listRowInsets(EdgeInsets(top: 4, leading: 16, bottom: 4, trailing: 16))
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .searchable(text: $searchText, prompt: "Search strains & species")
            .navigationTitle("Reference")
            .toolbarColorScheme(.dark, for: .navigationBar)
            .navigationDestination(for: ReferenceItem.self) { item in
                ReferenceDetailView(item: item)
            }
        }
    }
}

#Preview {
    ReferenceLibraryView()
}
