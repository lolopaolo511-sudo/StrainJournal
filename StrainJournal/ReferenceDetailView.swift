import SwiftUI

struct ReferenceDetailView: View {
    let item: ReferenceItem
    private let tagColumns = [GridItem(.adaptive(minimum: 90))]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text(item.subtype)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Text(item.summary)
                    .fixedSize(horizontal: false, vertical: true)

                if !item.reportedEffects.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Commonly reported effects").font(.headline)
                        LazyVGrid(columns: tagColumns, alignment: .leading, spacing: 8) {
                            ForEach(item.reportedEffects, id: \.self) { effect in
                                Text(effect)
                                    .font(.caption)
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.85)
                                    .padding(.horizontal, 8).padding(.vertical, 4)
                                    .background(Color(.secondarySystemBackground), in: Capsule())
                            }
                        }
                    }
                }

                if let safety = item.safetyNote {
                    Label {
                        Text(safety).fixedSize(horizontal: false, vertical: true)
                    } icon: {
                        Image(systemName: "exclamationmark.triangle.fill")
                    }
                    .font(.footnote)
                    .padding()
                    .background(Color.red.opacity(0.12), in: RoundedRectangle(cornerRadius: 10))
                    .foregroundStyle(.red)
                }

                Label {
                    Text(item.legalNote).fixedSize(horizontal: false, vertical: true)
                } icon: {
                    Image(systemName: "scalemass.fill")
                }
                .font(.footnote)
                .foregroundStyle(.secondary)
            }
            .padding()
        }
        .navigationTitle(item.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
