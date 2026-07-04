import SwiftUI

enum AppTheme: String, CaseIterable, Identifiable, Codable {
    case hippie
    case stone
    case classic

    static let storageKey = "appTheme"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .hippie: return "Flowy Hippie"
        case .stone: return "Earthy Stone"
        case .classic: return "Classic"
        }
    }

    var tagline: String {
        switch self {
        case .hippie: return "Swirling color, lava-lamp motion"
        case .stone: return "Raw concrete, sand, and shadow"
        case .classic: return "Plain system look, no theming"
        }
    }

    var symbolName: String {
        switch self {
        case .hippie: return "sparkles"
        case .stone: return "mountain.2.fill"
        case .classic: return "circle.lefthalf.filled"
        }
    }

    var accentColor: Color {
        switch self {
        case .hippie: return PsychedelicPalette.purple
        case .stone: return StonePalette.charcoal
        case .classic: return .blue
        }
    }

    var fontDesign: Font.Design {
        switch self {
        case .hippie: return .rounded
        case .stone, .classic: return .default
        }
    }

    var titleColor: Color {
        switch self {
        case .hippie: return .white
        case .stone: return StonePalette.charcoal
        case .classic: return .primary
        }
    }

    var navBarColorScheme: ColorScheme? {
        switch self {
        case .hippie: return .dark
        case .stone: return .light
        case .classic: return nil
        }
    }
}

enum PsychedelicPalette {
    static let magenta = Color(red: 1.00, green: 0.24, blue: 0.67)
    static let orange = Color(red: 1.00, green: 0.55, blue: 0.27)
    static let amber = Color(red: 1.00, green: 0.82, blue: 0.25)
    static let teal = Color(red: 0.18, green: 0.90, blue: 0.65)
    static let purple = Color(red: 0.48, green: 0.18, blue: 0.97)
    static let indigo = Color(red: 0.29, green: 0.00, blue: 0.88)

    static let gradientColors: [Color] = [magenta, orange, amber, teal, purple, indigo, magenta]
}

enum StonePalette {
    static let bone = Color(red: 0.93, green: 0.91, blue: 0.87)
    static let sand = Color(red: 0.80, green: 0.75, blue: 0.66)
    static let concrete = Color(red: 0.64, green: 0.62, blue: 0.57)
    static let taupe = Color(red: 0.47, green: 0.44, blue: 0.38)
    static let charcoal = Color(red: 0.18, green: 0.17, blue: 0.15)
}

/// The app's backdrop. Reads the user's chosen theme from shared
/// UserDefaults so every screen stays in sync with the Settings picker.
struct PsychedelicBackground: View {
    @AppStorage(AppTheme.storageKey) private var themeRaw = AppTheme.stone.rawValue
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var animate = false

    private var theme: AppTheme { AppTheme(rawValue: themeRaw) ?? .stone }

    var body: some View {
        ZStack {
            switch theme {
            case .hippie:
                hippieLayer
            case .stone:
                stoneLayer
            case .classic:
                Color(.systemGroupedBackground)
            }
        }
        .onAppear { startAnimationIfNeeded() }
        .onChange(of: themeRaw) { startAnimationIfNeeded() }
        .ignoresSafeArea()
    }

    private var hippieLayer: some View {
        ZStack {
            AngularGradient(
                colors: PsychedelicPalette.gradientColors,
                center: .center,
                angle: .degrees(animate ? 360 : 0)
            )
            GeometryReader { proxy in
                let size = proxy.size
                Circle()
                    .fill(PsychedelicPalette.teal.opacity(0.55))
                    .frame(width: size.width * 0.7)
                    .blur(radius: 70)
                    .offset(x: animate ? size.width * 0.25 : -size.width * 0.15,
                            y: animate ? -size.height * 0.15 : size.height * 0.2)
                Circle()
                    .fill(PsychedelicPalette.magenta.opacity(0.5))
                    .frame(width: size.width * 0.6)
                    .blur(radius: 70)
                    .offset(x: animate ? -size.width * 0.2 : size.width * 0.3,
                            y: animate ? size.height * 0.3 : -size.height * 0.1)
            }
        }
    }

    private var stoneLayer: some View {
        ZStack {
            LinearGradient(
                colors: [StonePalette.bone, StonePalette.sand, StonePalette.concrete],
                startPoint: .top,
                endPoint: .bottom
            )
            GeometryReader { proxy in
                let size = proxy.size
                Rectangle()
                    .fill(StonePalette.taupe.opacity(0.22))
                    .frame(width: size.width * 1.4, height: size.height * 0.3)
                    .rotationEffect(.degrees(-6))
                    .offset(y: size.height * 0.22)
                Rectangle()
                    .fill(StonePalette.charcoal.opacity(0.10))
                    .frame(width: size.width * 0.55, height: size.height)
                    .offset(x: size.width * 0.3, y: size.height * 0.1)
            }
        }
    }

    private func startAnimationIfNeeded() {
        guard theme == .hippie, !reduceMotion else { return }
        withAnimation(.linear(duration: 26).repeatForever(autoreverses: true)) {
            animate = true
        }
    }
}

extension Font {
    static func groovy(_ size: CGFloat, weight: Font.Weight = .bold, design: Font.Design = .rounded) -> Font {
        .system(size: size, weight: weight, design: design)
    }
}

/// A themed surface for placing readable content over the backdrop —
/// frosted glass for the hippie theme, a matte hairline-bordered slab
/// for the stone theme.
struct GroovyCard<Content: View>: View {
    @AppStorage(AppTheme.storageKey) private var themeRaw = AppTheme.stone.rawValue
    var cornerRadius: CGFloat = 28
    @ViewBuilder var content: Content

    private var theme: AppTheme { AppTheme(rawValue: themeRaw) ?? .stone }

    var body: some View {
        switch theme {
        case .hippie:
            content
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
        case .stone:
            content
                .background(StonePalette.bone, in: RoundedRectangle(cornerRadius: min(cornerRadius, 8), style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: min(cornerRadius, 8), style: .continuous)
                        .strokeBorder(StonePalette.taupe.opacity(0.5), lineWidth: 1)
                )
        case .classic:
            content
                .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
        }
    }
}

extension View {
    /// Keeps the nav bar's title/back-button color legible against
    /// whichever themed background is currently active.
    func themedNavigationBar() -> some View {
        modifier(ThemedNavigationBarModifier())
    }
}

private struct ThemedNavigationBarModifier: ViewModifier {
    @AppStorage(AppTheme.storageKey) private var themeRaw = AppTheme.stone.rawValue

    func body(content: Content) -> some View {
        let theme = AppTheme(rawValue: themeRaw) ?? .stone
        content.toolbarColorScheme(theme.navBarColorScheme, for: .navigationBar)
    }
}
