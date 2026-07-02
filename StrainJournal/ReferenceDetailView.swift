import SwiftUI

struct ReferenceDetailView: View {
    let item: ReferenceItem

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(item.subtype)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Text(item.summary)

                if !item.reportedEffects.isEmpty {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Commonly reported effects").font(.headline)
                        HStack {
                            ForEach(item.reportedEffects, id: \.self) { effect in
                                Text(effect)
                                    .font(.caption)
                                    .padding(.horizontal, 8).padding(.vertical, 4)
                                    .background(Color(.secondarySystemBackground), in: Capsule())
                            }
                        }
                    }
                }

                if let safety = item.safetyNote {
                    Label(safety, systemImage: "exclamationmark.triangle.fill")
                        .font(.footnote)
                        .padding()
                        .background(Color.red.opacity(0.1), in: RoundedRectangle(cornerRadius: 10))
                        .foregroundStyle(.red)
                }

                Label(item.legalNote, systemImage: "scalemass.fill")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
        .navigationTitle(item.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
