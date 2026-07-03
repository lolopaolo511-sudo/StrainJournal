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
            List {
                Picker("Category", selection: filterCategoryBinding) {
                    Text("All").tag(SubstanceCategory?.none)
                    ForEach(SubstanceCategory.allCases) { cat in
                        Text(cat.rawValue).tag(SubstanceCategory?.some(cat))
                    }
                }
                .pickerStyle(.segmented)
                .listRowSeparator(.hidden)

                ForEach(filteredItems) { item in
                    NavigationLink(value: item) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(item.name).font(.headline)
                            Text(item.subtype).font(.caption).foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .searchable(text: $searchText, prompt: "Search strains & species")
            .navigationTitle("Reference")
            .navigationDestination(for: ReferenceItem.self) { item in
                ReferenceDetailView(item: item)
            }
        }
    }
}

#Preview {
    ReferenceLibraryView()
}
