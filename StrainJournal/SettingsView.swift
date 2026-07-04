import SwiftUI

struct SettingsView: View {
    @AppStorage(AppTheme.storageKey) private var themeRaw = AppTheme.stone.rawValue

    private var theme: AppTheme { AppTheme(rawValue: themeRaw) ?? .stone }

    var body: some View {
        NavigationStack {
            ZStack {
                PsychedelicBackground()

                List {
                    Section {
                        ForEach(AppTheme.allCases) { option in
                            Button {
                                themeRaw = option.rawValue
                            } label: {
                                GroovyCard(cornerRadius: 18) {
                                    HStack(spacing: 14) {
                                        Image(systemName: option.symbolName)
                                            .font(.title3)
                                            .frame(width: 28)
                                            .foregroundStyle(option.accentColor)
                                        VStack(alignment: .leading, spacing: 2) {
                                            Text(option.displayName)
                                                .font(.headline)
                                            Text(option.tagline)
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                        }
                                        Spacer()
                                        if option == theme {
                                            Image(systemName: "checkmark")
                                                .font(.body.weight(.semibold))
                                                .foregroundStyle(option.accentColor)
                                        }
                                    }
                                    .padding(12)
                                }
                            }
                            .buttonStyle(.plain)
                            .accessibilityAddTraits(option == theme ? [.isButton, .isSelected] : .isButton)
                            .listRowBackground(Color.clear)
                            .listRowSeparator(.hidden)
                            .listRowInsets(EdgeInsets(top: 4, leading: 16, bottom: 4, trailing: 16))
                        }
                    } header: {
                        Text("Appearance")
                    } footer: {
                        Text("Changes the background, cards, and accent color across the whole app.")
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Settings")
            .themedNavigationBar()
        }
    }
}

#Preview {
    SettingsView()
}
